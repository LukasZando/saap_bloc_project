import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sap_bloc_compare/common/auth_repository.dart';
import 'package:sap_bloc_compare/common/auth_state.dart';
import 'package:sap_bloc_compare/state_manager/abstract_provider.dart';

final authRepositoryProvider = Provider<AuthRepository>(
  (ref) => AuthRepository(),
);

final authProvider = NotifierProvider<AuthNotifier, AuthState>(
  AuthNotifier.new,
);

class AuthNotifier extends Notifier<AuthState> implements AuthStateProvider {
  late final AuthRepository repository;

  @override
  AuthState build() {
    repository = ref.read(authRepositoryProvider);
    return const AuthState();
  }

  void emailChanged(String v) {
    state = state.copyWith(isEmailValid: v.contains('@'), email: v);
  }

  void passwordChanged(String v) {
    state = state.copyWith(isPasswordValid: v.length >= 6, password: v);
  }

  Future<void> login() async {
    state = state.copyWith(status: AuthStatus.loading);
    try {
      final user = await repository.login(state.email, state.password);
      state = state.copyWith(status: AuthStatus.success, user: user);
    } catch (_) {
      state = state.copyWith(
        status: AuthStatus.failure,
        error: 'Invalid credentials',
      );
    }
  }

  @override
  void logout() {
    state = const AuthState();
  }
}
