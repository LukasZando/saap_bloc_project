import 'package:sap_bloc_compare/common/user.dart';

class LoginRequest {}

class LoginSuccess {
  final User user;

  LoginSuccess(this.user);
}

class EmailChanged {
  final String email;

  EmailChanged(this.email);
}

class PasswordChanged {
  final String password;

  PasswordChanged(this.password);
}

class LoginFailure {}

class LogoutRequested {}
