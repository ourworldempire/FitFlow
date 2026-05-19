import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class GhostKeyframeService {
  GhostKeyframeService._();

  static const _prefix = 'ghost_kf_';

  // Saves normalized (0..1) landmark positions keyed by PoseLandmarkType.index.
  static Future<void> save(
    SharedPreferences prefs,
    String exerciseId,
    Map<int, List<double>> keyframe,
  ) async {
    final encoded = jsonEncode(
        keyframe.map((k, v) => MapEntry(k.toString(), v)));
    await prefs.setString('$_prefix$exerciseId', encoded);
  }

  static Map<int, List<double>>? load(
    SharedPreferences prefs,
    String exerciseId,
  ) {
    final raw = prefs.getString('$_prefix$exerciseId');
    if (raw == null) { return null; }
    final map = jsonDecode(raw) as Map<String, dynamic>;
    return map.map(
      (k, v) => MapEntry(int.parse(k), List<double>.from(v as List)),
    );
  }
}
