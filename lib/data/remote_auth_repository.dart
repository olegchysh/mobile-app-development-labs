import 'package:my_project/data/api_client.dart';
import 'package:my_project/data/local_cache.dart';
import 'package:my_project/data/token_storage.dart';
import 'package:my_project/domain/auth_repository.dart';
import 'package:my_project/domain/user.dart';

class RemoteAuthRepository implements AuthRepository {
  RemoteAuthRepository(this._api, this._cache, this._tokenStorage);

  final ApiClient _api;
  final LocalCache _cache;
  final TokenStorage _tokenStorage;

  @override
  Future<User> register(User user, String password) {
    return _authorize('/register', {...user.toJson(), 'password': password});
  }

  @override
  Future<User> login(String email, String password) {
    return _authorize('/login', {'email': email, 'password': password});
  }

  Future<User> _authorize(String path, Map<String, dynamic> body) async {
    final data = await _api.post(path, body) as Map<String, dynamic>;
    final user = User.fromJson(data['user'] as Map<String, dynamic>);
    await _tokenStorage.save(data['token'] as String);
    await _cache.saveUser(user);
    return user;
  }

  @override
  Future<User?> getCurrentUser() async {
    final token = await _tokenStorage.read();
    return token == null ? null : _cache.getUser();
  }

  @override
  Future<void> logout() async {
    await _tokenStorage.clear();
    await _cache.clear();
  }
}
