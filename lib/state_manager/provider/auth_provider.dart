import 'package:flutter/material.dart';
import 'package:sap_bloc_compare/common/auth_repository.dart';
import 'package:sap_bloc_compare/common/auth_state.dart';
import 'package:sap_bloc_compare/state_manager/abstract_provider.dart';

class AuthProvider extends ChangeNotifier implements AuthStateProvider {
  final AuthRepository repository;

  AuthState _state = const AuthState();

  AuthProvider(this.repository);

  @override
  AuthState get state => _state;

  void setEmail(String v) {
    _state = _state.copyWith(isEmailValid: v.contains('@'), email: v);
    notifyListeners();
  }

  void setPassword(String v) {
    _state = _state.copyWith(isPasswordValid: v.length >= 6, password: v);
    notifyListeners();
  }

  Future<void> login() async {
    _state = _state.copyWith(status: AuthStatus.loading);
    notifyListeners();

    try {
      final user = await repository.login(state.email, state.password);
      _state = _state.copyWith(status: AuthStatus.success, user: user);
    } catch (_) {
      _state = _state.copyWith(status: AuthStatus.failure);
    }
    notifyListeners();
  }

  @override
  void logout() {
    _state = const AuthState();
    notifyListeners();
  }
}
