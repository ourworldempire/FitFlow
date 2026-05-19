import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';

// FirestoreUserService — syncs UserModel to Firestore.
// No-ops silently when Firebase is not yet configured.
// Region: asia-south1 (Mumbai) for DPDP/data localisation compliance.
class FirestoreUserService {
  static final FirestoreUserService _instance = FirestoreUserService._();
  factory FirestoreUserService() => _instance;
  FirestoreUserService._();

  bool get _available => Firebase.apps.isNotEmpty;

  FirebaseFirestore get _db {
    final db = FirebaseFirestore.instance;
    db.settings = const Settings(persistenceEnabled: true);
    return db;
  }

  CollectionReference<Map<String, dynamic>> get _users =>
      _db.collection('users');

  // ── Write ───────────────────────────────────────────────────────────────────

  Future<void> upsertUser({
    required String uid,
    required String name,
    required String email,
    required String fitnessLevel,
    required List<String> goals,
  }) async {
    if (!_available) return;
    await _users.doc(uid).set({
      'uid': uid,
      'name': name,
      'email': email,
      'fitnessLevel': fitnessLevel,
      'goals': goals,
      'updatedAt': FieldValue.serverTimestamp(),
    }, SetOptions(merge: true));
  }

  Future<void> updateField(String uid, String field, dynamic value) async {
    if (!_available) return;
    await _users.doc(uid).update({field: value});
  }

  // ── Read ────────────────────────────────────────────────────────────────────

  Future<Map<String, dynamic>?> getUser(String uid) async {
    if (!_available) return null;
    final doc = await _users.doc(uid).get();
    return doc.exists ? doc.data() : null;
  }

  // ── Delete ──────────────────────────────────────────────────────────────────

  Future<void> deleteUser(String uid) async {
    if (!_available) return;
    await _users.doc(uid).delete();
  }

  // ── Sync workout session count ──────────────────────────────────────────────

  Future<void> incrementSessionCount(String uid) async {
    if (!_available) return;
    await _users.doc(uid).update({
      'totalSessions': FieldValue.increment(1),
      'lastSessionAt': FieldValue.serverTimestamp(),
    });
  }
}
