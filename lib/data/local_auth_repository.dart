import 'dart:convert';

import 'package:crypto/crypto.dart';
import 'package:my_project/domain/app_exception.dart';
import 'package:my_project/domain/auth_repository.dart';
import 'package:my_project/domain/user.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LocalAuthRepository implements AuthRepository {
  static const _currentUserKey = 'current_user';

  @override
  Future<User> register(User user, String password) async {
    final prefs = await SharedPreferences.getInstance();
    final key = _userKey(user.email);
    if (prefs.containsKey(key)) {
      throw const AppException('Така пошта вже зареєстрована');
    }

    final data = {...user.toJson(), 'password': _hash(user.email, password)};
    await prefs.setString(key, jsonEncode(data));
    await prefs.setString(_currentUserKey, user.email);
    return user;
  }

  @override
  Future<User> login(String email, String password) async {
    final prefs = await SharedPreferences.getInstance();
    final data = _readUser(prefs, email);
    if (data == null || data['password'] != _hash(email, password)) {
      throw const AppException('Неправильна пошта або пароль');
    }

    await prefs.setString(_currentUserKey, email);
    return User.fromJson(data);
  }

  @override
  Future<User?> getCurrentUser() async {
    final prefs = await SharedPreferences.getInstance();
    final email = prefs.getString(_currentUserKey);
    if (email == null) {
      return null;
    }
    final data = _readUser(prefs, email);
    return data == null ? null : User.fromJson(data);
  }

  @override
  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_currentUserKey);
  }

  Map<String, dynamic>? _readUser(SharedPreferences prefs, String email) {
    final text = prefs.getString(_userKey(email));
    return text == null ? null : jsonDecode(text) as Map<String, dynamic>;
  }

  String _userKey(String email) => 'user_$email';

  String _hash(String email, String password) {
    return sha256.convert(utf8.encode('$email:$password')).toString();
  }
}
