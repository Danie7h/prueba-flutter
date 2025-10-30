import 'package:register_user/user/models/user.dart';

abstract class UserBaseRepository {
  Future<void> initDb();
  Future<String> saveLocal(User user);
  Future<List<User>> getAll();
  Future<User?> getById(String id);
}
