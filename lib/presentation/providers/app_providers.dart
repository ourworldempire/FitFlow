import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:isar/isar.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../data/datasources/local/isar_service.dart';
import '../../data/models/micro_challenge_model.dart';
import '../../data/models/mood_log_model.dart';
import '../../data/models/nutrition_log_model.dart';
import '../../data/models/workout_session_model.dart';
import '../../data/repositories/micro_challenge_repository.dart';
import '../../data/repositories/mood_repository.dart';
import '../../data/repositories/nutrition_repository.dart';
import '../../data/repositories/session_repository.dart';
import '../../data/repositories/user_repository.dart';

// ── Infrastructure ────────────────────────────────────────────────────────────

final isarProvider = Provider<Isar>((_) => IsarService.instance);

// Overridden in ProviderScope with a real instance before runApp
final sharedPrefsProvider = Provider<SharedPreferences>(
    (_) => throw UnimplementedError('sharedPrefsProvider not overridden'));

// ── Repositories ──────────────────────────────────────────────────────────────

final sessionRepositoryProvider = Provider<SessionRepository>(
    (ref) => SessionRepository(ref.read(isarProvider)));

final userRepositoryProvider = Provider<UserRepository>(
    (ref) => UserRepository(ref.read(isarProvider)));

final nutritionRepositoryProvider = Provider<NutritionRepository>(
    (ref) => NutritionRepository(ref.read(isarProvider)));

final moodRepositoryProvider = Provider<MoodRepository>(
    (ref) => MoodRepository(ref.read(isarProvider)));

final microChallengeRepositoryProvider = Provider<MicroChallengeRepository>(
    (ref) => MicroChallengeRepository(ref.read(isarProvider)));

// ── Session data ──────────────────────────────────────────────────────────────

final recentSessionsProvider = StreamProvider<List<WorkoutSessionModel>>(
    (ref) => ref.read(sessionRepositoryProvider).watchRecent(limit: 20));

final currentStreakProvider = FutureProvider<int>(
    (ref) => ref.read(sessionRepositoryProvider).currentStreak());

final weeklySessionCountProvider = FutureProvider<int>(
    (ref) => ref.read(sessionRepositoryProvider).countThisWeek());

final jointHeatmapProvider = FutureProvider<Map<String, double>>(
    (ref) => ref.read(sessionRepositoryProvider).getJointHeatmap());

// ── Nutrition data ────────────────────────────────────────────────────────────

final todayNutritionProvider =
    StateNotifierProvider<NutritionNotifier, NutritionLogModel?>(
        (ref) => NutritionNotifier(ref.read(nutritionRepositoryProvider)));

class NutritionNotifier extends StateNotifier<NutritionLogModel?> {
  final NutritionRepository _repo;
  NutritionNotifier(this._repo) : super(null) {
    _load();
  }

  Future<void> _load() async {
    state = await _repo.getToday();
  }

  Future<void> addMeal(MealEntryModel meal) async {
    final log = await _repo.getTodayOrCreate();
    await _repo.addMeal(log, meal);
    state = await _repo.getToday();
  }

  Future<void> logWater(int ml) async {
    final log = await _repo.getTodayOrCreate();
    await _repo.logWater(log, ml);
    state = await _repo.getToday();
  }
}

// ── Mood data ─────────────────────────────────────────────────────────────────

final todayMoodProvider =
    StateNotifierProvider<MoodNotifier, MoodLogModel?>(
        (ref) => MoodNotifier(ref.read(moodRepositoryProvider)));

class MoodNotifier extends StateNotifier<MoodLogModel?> {
  final MoodRepository _repo;
  MoodNotifier(this._repo) : super(null) {
    _load();
  }

  Future<void> _load() async {
    state = await _repo.getToday();
  }

  Future<void> log(int score, {String? note}) async {
    await _repo.logMood(score, note: note);
    state = await _repo.getToday();
  }
}

// ── Micro-challenge data ──────────────────────────────────────────────────────

final todayChallengeProvider =
    StateNotifierProvider<ChallengeNotifier, MicroChallengeModel?>(
        (ref) => ChallengeNotifier(ref.read(microChallengeRepositoryProvider)));

class ChallengeNotifier extends StateNotifier<MicroChallengeModel?> {
  final MicroChallengeRepository _repo;
  ChallengeNotifier(this._repo) : super(null) {
    _load();
  }

  Future<void> _load() async {
    state = await _repo.getToday();
  }

  Future<void> complete(double score) async {
    if (state == null) { return; }
    await _repo.markComplete(state!, score);
    state = await _repo.getToday();
  }

  Future<void> setChallenge(MicroChallengeModel challenge) async {
    await _repo.save(challenge);
    state = challenge;
  }
}

// ── Favorites (SharedPreferences) ────────────────────────────────────────────

final favoritesProvider =
    StateNotifierProvider<FavoritesNotifier, Set<String>>(
        (ref) => FavoritesNotifier(ref.read(sharedPrefsProvider)));

class FavoritesNotifier extends StateNotifier<Set<String>> {
  static const _key = 'favorites';
  final SharedPreferences _prefs;

  FavoritesNotifier(this._prefs)
      : super(Set<String>.from(_prefs.getStringList(_key) ?? []));

  Future<void> toggle(String exerciseId) async {
    final next = Set<String>.from(state);
    if (next.contains(exerciseId)) {
      next.remove(exerciseId);
    } else {
      next.add(exerciseId);
    }
    await _prefs.setStringList(_key, next.toList());
    state = next;
  }

  bool isFavorite(String id) => state.contains(id);
}

// ── Theme mode ────────────────────────────────────────────────────────────────

final themeModeProvider =
    StateNotifierProvider<ThemeModeNotifier, ThemeMode>(
        (ref) => ThemeModeNotifier(ref.read(sharedPrefsProvider)));

class ThemeModeNotifier extends StateNotifier<ThemeMode> {
  static const _key = 'theme_mode';
  final SharedPreferences _prefs;

  ThemeModeNotifier(this._prefs)
      : super(_prefs.getString(_key) == 'light'
            ? ThemeMode.light
            : ThemeMode.dark);

  Future<void> toggle() async {
    final next =
        state == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark;
    await _prefs.setString(
        _key, next == ThemeMode.dark ? 'dark' : 'light');
    state = next;
  }
}

// ── Sleep (SharedPreferences) ─────────────────────────────────────────────────

final sleepProvider =
    StateNotifierProvider<SleepNotifier, double?>(
        (ref) => SleepNotifier(ref.read(sharedPrefsProvider)));

class SleepNotifier extends StateNotifier<double?> {
  static const _key = 'sleep_hours';
  final SharedPreferences _prefs;

  SleepNotifier(this._prefs)
      : super(_prefs.containsKey(_key)
            ? _prefs.getDouble(_key)
            : null);

  Future<void> log(double hours) async {
    await _prefs.setDouble(_key, hours);
    state = hours;
  }
}

// ── User profile ──────────────────────────────────────────────────────────────

final userProfileProvider = FutureProvider(
    (ref) => ref.read(userRepositoryProvider).getOrCreate());
