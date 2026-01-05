import 'dart:async';

import 'package:sap_bloc_compare/common/user.dart';

class AuthRepository {
  Future<User> login(String email, String password) async {
    await Future.delayed(const Duration(seconds: 1));

    if (email == 'test@test.com' && password == 'password') {
      return User(
        id: '1',
        email: email,
      );
    }

    throw AuthException('invalid_credentials');
  }
}

class AuthException implements Exception {
  final String code;
  AuthException(this.code);
}
