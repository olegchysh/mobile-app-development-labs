import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:my_project/domain/app_exception.dart';
import 'package:my_project/domain/auth_repository.dart';
import 'package:my_project/domain/network_service.dart';
import 'package:my_project/domain/user.dart';
import 'package:my_project/logic/auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  AuthCubit(this._repository, this._network) : super(const AuthState());

  final AuthRepository _repository;
  final NetworkService _network;

  Future<void> restoreSession() async {
    emit(AuthState(user: await _repository.getCurrentUser()));
  }

  Future<void> login(String email, String password) {
    return _submit(() => _repository.login(email, password));
  }

  Future<void> register(User user, String password) {
    return _submit(() => _repository.register(user, password));
  }

  Future<void> logout() async {
    await _repository.logout();
    emit(const AuthState());
  }

  Future<void> _submit(Future<User> Function() action) async {
    if (!await _network.isOnline()) {
      emit(const AuthState(error: 'Немає інтернету'));
      return;
    }

    emit(const AuthState(isLoading: true));
    try {
      emit(AuthState(user: await action()));
    } on AppException catch (error) {
      emit(AuthState(error: error.message));
    }
  }
}
