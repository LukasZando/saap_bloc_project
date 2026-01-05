import 'package:redux_thunk/redux_thunk.dart';
import 'package:sap_bloc_compare/common/auth_repository.dart';
import 'package:redux/redux.dart';
import 'package:sap_bloc_compare/common/auth_state.dart';
import 'package:sap_bloc_compare/state_manager/redux/redux_actions.dart';

Store<AuthState> createReduxStore(AuthRepository repository) {
  return Store<AuthState>(
    authReducer,
    initialState: const AuthState(),
    middleware: [thunkMiddleware],
  );
}

AuthState authReducer(AuthState state, dynamic action) {
  if (action is EmailChanged) {
    return AuthState(
      status: state.status,
      user: state.user,
      email: action.email,
      password: state.password,
      isEmailValid: action.email.contains('@'),
      isPasswordValid: state.isPasswordValid,
    );
  }

  if (action is PasswordChanged) {
    return AuthState(
      status: state.status,
      user: state.user,
      email: state.email,
      password: action.password,
      isEmailValid: state.isEmailValid,
      isPasswordValid: action.password.length >= 6,
    );
  }

  if (action is LoginRequest) {
    return AuthState(
      status: AuthStatus.loading,
      email: state.email,
      password: state.password,
      isEmailValid: state.isEmailValid,
      isPasswordValid: state.isPasswordValid,
    );
  }

  if (action is LoginSuccess) {
    return AuthState(
      status: AuthStatus.success,
      user: action.user,
      email: '',
      password: '',
      isEmailValid: true,
      isPasswordValid: true,
    );
  }

  if (action is LoginFailure) {
    return AuthState(
      status: AuthStatus.failure,
      error: "Login failed",
      email: state.email,
      password: state.password,
      isEmailValid: state.isEmailValid,
      isPasswordValid: state.isPasswordValid,
    );
  }

  if (action is LogoutRequested) {
    return const AuthState();
  }

  return state;
}
