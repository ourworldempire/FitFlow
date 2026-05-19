import 'package:isar/isar.dart';
import '../models/user_model.dart';

class UserRepository {
  final Isar _db;
  UserRepository(this._db);

  Future<UserModel?> getCurrent() =>
      _db.userModels.where().findFirst();

  Future<void> save(UserModel user) =>
      _db.writeTxn(() => _db.userModels.put(user));

  Future<UserModel> getOrCreate() async {
    final existing = await getCurrent();
    if (existing != null) { return existing; }
    final user = UserModel()
      ..uid = 'local'
      ..name = 'Alex'
      ..email = ''
      ..fitnessLevel = 'beginner'
      ..goals = []
      ..createdAt = DateTime.now();
    await save(user);
    return user;
  }
}
