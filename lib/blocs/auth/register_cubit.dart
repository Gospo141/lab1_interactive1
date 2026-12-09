import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:smart_home/domain/app_exception.dart';
import 'package:smart_home/domain/repositories/auth_repository.dart';

class RegisterState {
  final bool loading;
  final bool success;
  final String? error;

  const RegisterState({this.loading = false, this.success = false, this.error});
}

class RegisterCubit extends Cubit<RegisterState> {
  final AuthRepository _repo;

  RegisterCubit(this._repo) : super(const RegisterState());

  Future<void> register(String name, String email, String password) async {
    emit(const RegisterState(loading: true));
    try {
      await _repo.register(name, email, password);
      emit(const RegisterState(success: true));
    } on AppException catch (e) {
      emit(RegisterState(error: e.message));
    }
  }
}
