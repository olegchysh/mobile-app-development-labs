import 'package:my_project/domain/user.dart';

abstract class AuthRepository {
  Future<User> register(User user, String password);

  Future<User> login(String email, String password);

  Future<User?> getCurrentUser();

  Future<void> logout();
}
