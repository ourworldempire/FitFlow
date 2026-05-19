import 'package:isar/isar.dart';
import '../models/nutrition_log_model.dart';

class NutritionRepository {
  final Isar _db;
  NutritionRepository(this._db);

  Future<NutritionLogModel?> getToday() async {
    final today = DateTime.now();
    final all = await _db.nutritionLogModels.where().findAll();
    final matches = all.where((n) =>
        n.date.year == today.year &&
        n.date.month == today.month &&
        n.date.day == today.day);
    return matches.isEmpty ? null : matches.first;
  }

  Future<NutritionLogModel> getTodayOrCreate() async {
    final existing = await getToday();
    if (existing != null) { return existing; }
    final today = DateTime.now();
    final log = NutritionLogModel()
      ..uid = 'local'
      ..userId = 'local'
      ..date = DateTime(today.year, today.month, today.day)
      ..meals = []
      ..totalCalories = 0
      ..macros = MacroSplitModel()
      ..waterMl = 0;
    await _db.writeTxn(() => _db.nutritionLogModels.put(log));
    return log;
  }

  Future<void> addMeal(NutritionLogModel log, MealEntryModel meal) async {
    log.meals.add(meal);
    log.totalCalories = log.meals.fold(0, (sum, m) => sum + m.calories);
    log.macros.protein =
        log.meals.fold(0.0, (sum, m) => sum + m.macros.protein);
    log.macros.carbs =
        log.meals.fold(0.0, (sum, m) => sum + m.macros.carbs);
    log.macros.fat =
        log.meals.fold(0.0, (sum, m) => sum + m.macros.fat);
    await _db.writeTxn(() => _db.nutritionLogModels.put(log));
  }

  Future<void> logWater(NutritionLogModel log, int addMl) async {
    log.waterMl += addMl;
    await _db.writeTxn(() => _db.nutritionLogModels.put(log));
  }

  Future<void> save(NutritionLogModel log) =>
      _db.writeTxn(() => _db.nutritionLogModels.put(log));
}
