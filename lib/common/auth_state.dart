import 'package:sap_bloc_compare/common/user.dart';

enum AuthStatus { initial, loading, success, failure, logout }

class AuthState {
  final AuthStatus status;
  final User? user;
  final String? error;
  final bool isEmailValid;
  final bool isPasswordValid;
  final String email;
  final String password;

  const AuthState({
    this.status = AuthStatus.initial,
    this.user,
    this.error,
    this.email = '',
    this.password = '',
    this.isEmailValid = true,
    this.isPasswordValid = true,
  });

  AuthState copyWith({
    AuthStatus? status,
    User? user,
    String? error,
    bool? isEmailValid,
    bool? isPasswordValid,
    String? email,
    String? password,
  }) {
    return AuthState(
      status: status ?? this.status,
      user: user ?? this.user,
      error: error,
      isEmailValid: isEmailValid ?? this.isEmailValid,
      isPasswordValid: isPasswordValid ?? this.isPasswordValid,
      email: email ?? this.email,
      password: password ?? this.password,
    );
  }
}
