import 'package:redux/redux.dart';
import 'package:sap_bloc_compare/common/auth_repository.dart';
import 'package:sap_bloc_compare/common/auth_state.dart';
import 'package:sap_bloc_compare/state_manager/redux/redux_actions.dart';
import 'package:redux_thunk/redux_thunk.dart';

ThunkAction<AuthState> loginRequestThunk(AuthRepository repository) {
  return (Store<AuthState> store) async {
    store.dispatch(LoginRequest());

    try {
      final user = await repository.login(
        store.state.email,
        store.state.password,
      );
      store.dispatch(LoginSuccess(user));
    } catch (e) {
      store.dispatch(LoginFailure());
    }
  };
}

ThunkAction<AuthState> logoutThunk() {
  return (Store<AuthState> store) {
    store.dispatch(LogoutRequested());
  };
}
