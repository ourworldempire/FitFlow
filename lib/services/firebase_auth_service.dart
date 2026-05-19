import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:google_sign_in/google_sign_in.dart';

// FirebaseAuthService — complete implementation.
// Requires Firebase to be initialised (Firebase.initializeApp called in main.dart).
// All methods return null / throw AuthException when Firebase is not configured.
class FirebaseAuthService {
  static final FirebaseAuthService _instance = FirebaseAuthService._();
  factory FirebaseAuthService() => _instance;
  FirebaseAuthService._();

  FirebaseAuth get _auth => FirebaseAuth.instance;
  final GoogleSignIn _googleSignIn = GoogleSignIn();

  // ── Auth state ──────────────────────────────────────────────────────────────

  bool get isFirebaseAvailable => Firebase.apps.isNotEmpty;
  User? get currentUser => isFirebaseAvailable ? _auth.currentUser : null;
  Stream<User?> get authStateChanges =>
      isFirebaseAvailable ? _auth.authStateChanges() : const Stream.empty();

  // ── Email / Password ────────────────────────────────────────────────────────

  Future<UserCredential?> signUpWithEmail(
      String email, String password) async {
    if (!isFirebaseAvailable) return null;
    return _auth.createUserWithEmailAndPassword(
        email: email, password: password);
  }

  Future<UserCredential?> signInWithEmail(
      String email, String password) async {
    if (!isFirebaseAvailable) return null;
    return _auth.signInWithEmailAndPassword(email: email, password: password);
  }

  Future<void> sendPasswordResetEmail(String email) async {
    if (!isFirebaseAvailable) return;
    await _auth.sendPasswordResetEmail(email: email);
  }

  // ── Google Sign-In ──────────────────────────────────────────────────────────

  Future<UserCredential?> signInWithGoogle() async {
    if (!isFirebaseAvailable) return null;
    final googleUser = await _googleSignIn.signIn();
    if (googleUser == null) return null;
    final googleAuth = await googleUser.authentication;
    final credential = GoogleAuthProvider.credential(
      accessToken: googleAuth.accessToken,
      idToken: googleAuth.idToken,
    );
    return _auth.signInWithCredential(credential);
  }

  // ── Sign Out ────────────────────────────────────────────────────────────────

  Future<void> signOut() async {
    if (!isFirebaseAvailable) return;
    await Future.wait([
      _auth.signOut(),
      _googleSignIn.signOut(),
    ]);
  }

  // ── Account Deletion ────────────────────────────────────────────────────────
  // Call this AFTER clearing local Isar + SharedPreferences data.

  Future<void> deleteAccount() async {
    if (!isFirebaseAvailable) return;
    final user = _auth.currentUser;
    if (user == null) return;
    await user.delete();
  }

  // ── Display name ────────────────────────────────────────────────────────────

  Future<void> updateDisplayName(String name) async {
    if (!isFirebaseAvailable) return;
    await _auth.currentUser?.updateDisplayName(name);
  }

  // ── Error message helper ────────────────────────────────────────────────────

  static String friendlyError(FirebaseAuthException e) {
    switch (e.code) {
      case 'user-not-found':
        return 'No account found with this email.';
      case 'wrong-password':
        return 'Incorrect password.';
      case 'email-already-in-use':
        return 'An account already exists with this email.';
      case 'weak-password':
        return 'Password must be at least 6 characters.';
      case 'invalid-email':
        return 'Please enter a valid email address.';
      case 'too-many-requests':
        return 'Too many attempts. Please try again later.';
      case 'requires-recent-login':
        return 'Please sign out and sign in again before deleting your account.';
      default:
        return e.message ?? 'An error occurred. Please try again.';
    }
  }
}
