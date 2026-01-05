import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sap_bloc_compare/common/auth_repository.dart';
import 'package:sap_bloc_compare/common/auth_state.dart';
import 'package:sap_bloc_compare/state_manager/abstract_provider.dart';

class AuthCubit extends Cubit<AuthState> implements AuthStateProvider {
  final AuthRepository repository;

  AuthCubit(this.repository) : super(const AuthState());

  void emailChanged(String value) {
    emit(state.copyWith(isEmailValid: value.contains('@'), email: value));
  }

  void passwordChanged(String value) {
    emit(state.copyWith(isPasswordValid: value.length >= 6, password: value));
  }

  Future<void> login() async {
    if (!state.isEmailValid || !state.isPasswordValid) return;
    emit(state.copyWith(status: AuthStatus.loading));
    try {
      final user = await repository.login(state.email, state.password);
      emit(state.copyWith(status: AuthStatus.success, user: user));
    } catch (_) {
      emit(state.copyWith(status: AuthStatus.failure));
    }
  }

  @override
  void logout() {
    emit(const AuthState());
  }
}
