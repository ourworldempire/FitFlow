import 'package:isar/isar.dart';

part 'user_model.g.dart';

@collection
class UserModel {
  Id id = Isar.autoIncrement;

  @Index(unique: true)
  late String uid;
  late String name;
  late String email;
  String photoUrl = '';
  String fitnessLevel = 'beginner';
  List<String> goals = [];
  late DateTime createdAt;
}
