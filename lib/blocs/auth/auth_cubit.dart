import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:smart_home/blocs/auth/auth_state.dart';
import 'package:smart_home/domain/app_exception.dart';
import 'package:smart_home/domain/repositories/auth_repository.dart';
import 'package:smart_home/services/network_service.dart';

class AuthCubit extends Cubit<AuthState> {
  final AuthRepository _repo;
  final NetworkService _network;

  AuthCubit(this._repo, this._network) : super(const AuthState());

  Future<void> checkSession() async {
    final user = await _repo.currentUser();
    if (user == null) {
      emit(const AuthState(status: AuthStatus.unauthenticated));
    } else {
      emit(AuthState(status: AuthStatus.authenticated, user: user));
    }
  }

  Future<void> login(String email, String password) async {
    emit(const AuthState(status: AuthStatus.unauthenticated, loading: true));

    if (!await _network.isOnline()) {
      emit(
        const AuthState(
          status: AuthStatus.unauthenticated,
          error: 'Немає інтернету. Вхід неможливий',
        ),
      );
      return;
    }

    try {
      final user = await _repo.login(email, password);
      emit(AuthState(status: AuthStatus.authenticated, user: user));
    } on AppException catch (e) {
      emit(AuthState(status: AuthStatus.unauthenticated, error: e.message));
    }
  }

  Future<void> logout() async {
    await _repo.logout();
    emit(const AuthState(status: AuthStatus.unauthenticated));
  }
}
