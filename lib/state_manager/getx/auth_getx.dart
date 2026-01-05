import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:sap_bloc_compare/common/auth_repository.dart';
import 'package:sap_bloc_compare/common/auth_state.dart';
import 'package:sap_bloc_compare/state_manager/abstract_provider.dart';

class AuthController extends GetxController implements AuthStateProvider {
  final AuthRepository repository;

  AuthController(this.repository);

  final _state = AuthState().obs;

  @override
  AuthState get state => _state.value;

  void setEmail(String v) {
    _state.value = state.copyWith(isEmailValid: v.contains('@'), email: v);
  }

  void setPassword(String v) {
    _state.value = state.copyWith(isPasswordValid: v.length >= 6, password: v);
  }

  Future<void> login() async {
    _state.value = state.copyWith(status: AuthStatus.loading);
    try {
      final user = await repository.login(state.email, state.password);
      _state.value = state.copyWith(status: AuthStatus.success, user: user);
    } catch (_) {
      _state.value = state.copyWith(
        status: AuthStatus.failure,
        error: 'Invalid credentials',
      );
    }
  }

  @override
  void logout() {
    _state.value = const AuthState();
  }
}
