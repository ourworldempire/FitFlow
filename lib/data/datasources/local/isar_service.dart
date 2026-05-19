import 'package:isar/isar.dart';
import 'package:path_provider/path_provider.dart';
import '../../models/user_model.dart';
import '../../models/workout_session_model.dart';
import '../../models/nutrition_log_model.dart';
import '../../models/mood_log_model.dart';
import '../../models/micro_challenge_model.dart';

class IsarService {
  IsarService._();
  static late final Isar instance;

  static Future<void> init() async {
    final dir = await getApplicationDocumentsDirectory();
    instance = await Isar.open(
      [
        UserModelSchema,
        WorkoutSessionModelSchema,
        NutritionLogModelSchema,
        MoodLogModelSchema,
        MicroChallengeModelSchema,
      ],
      directory: dir.path,
      name: 'fitflow',
    );
  }
}
