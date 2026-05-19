import 'package:isar/isar.dart';

part 'nutrition_log_model.g.dart';

@embedded
class MacroSplitModel {
  double protein = 0;
  double carbs = 0;
  double fat = 0;
}

@embedded
class MealEntryModel {
  late String name;
  double calories = 0;
  MacroSplitModel macros = MacroSplitModel();
  late DateTime time;
}

@collection
class NutritionLogModel {
  Id id = Isar.autoIncrement;

  late String uid;
  late String userId;
  late DateTime date;
  List<MealEntryModel> meals = [];
  double totalCalories = 0;
  MacroSplitModel macros = MacroSplitModel();
  int waterMl = 0;
}
