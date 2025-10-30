import 'package:register_user/user/repositories/user/app.dart'
    if (dart.library.html) 'package:register_user/user/repositories/user/web.dart'
    as repository;
import 'package:register_user/user/models/user.dart';
import 'package:register_user/user/repositories/user/base.dart';

class UserService {
  late UserBaseRepository userRepository;

  UserService({UserBaseRepository? userRepository}) {
    this.userRepository = userRepository ?? repository.UserRepository();
  }

  Future<String> save(User user) => userRepository.saveLocal(user);

  Future<List<User>> getAll() => userRepository.getAll();

  Future<User?> getById(String id) => userRepository.getById(id);
}
