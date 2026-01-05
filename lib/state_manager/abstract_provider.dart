import 'package:sap_bloc_compare/common/auth_state.dart';

abstract class AuthStateProvider {
  AuthState get state;
  void logout();
}
