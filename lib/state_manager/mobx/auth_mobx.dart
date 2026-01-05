import 'package:mobx/mobx.dart';
import 'package:sap_bloc_compare/common/auth_repository.dart';
import 'package:sap_bloc_compare/common/auth_state.dart';
import 'package:sap_bloc_compare/state_manager/abstract_provider.dart';

part 'auth_mobx.g.dart';

class MobXStore = MobXStoreBase with _$MobXStore;

abstract class MobXStoreBase with Store implements AuthStateProvider {
  final AuthRepository repository;

  MobXStoreBase(this.repository);

  @override
  @observable
  AuthState state = const AuthState();

  @action
  void setEmail(String v) {
    state = state.copyWith(isEmailValid: v.contains('@'), email: v);
  }

  @action
  void setPassword(String v) {
    state = state.copyWith(isPasswordValid: v.length >= 6, password: v);
  }

  @action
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
  @action
  void logout() {
    state = const AuthState();
  }
}
