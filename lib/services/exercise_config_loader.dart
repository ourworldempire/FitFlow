import 'dart:convert';
import 'package:flutter/services.dart';
import '../domain/entities/exercise.dart';

class ExerciseConfigLoader {
  ExerciseConfigLoader._();

  static List<Exercise>? _cache;

  static Future<List<Exercise>> loadAll() async {
    if (_cache != null) return _cache!;

    final manifestJson = await rootBundle.loadString('AssetManifest.json');
    final manifest = json.decode(manifestJson) as Map<String, dynamic>;

    final paths = manifest.keys
        .where((k) =>
            k.startsWith('assets/exercise_configs/') && k.endsWith('.json'))
        .toList();

    final exercises = <Exercise>[];
    for (final path in paths) {
      final raw = await rootBundle.loadString(path);
      exercises.add(Exercise.fromJson(json.decode(raw) as Map<String, dynamic>));
    }

    _cache = exercises;
    return exercises;
  }

  static void clearCache() => _cache = null;
}
