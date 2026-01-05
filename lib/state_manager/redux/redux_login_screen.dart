import 'package:flutter/material.dart';
import 'package:flutter_redux/flutter_redux.dart';
import 'package:sap_bloc_compare/common/auth_repository.dart';
import 'package:sap_bloc_compare/common/auth_state.dart';
import 'package:sap_bloc_compare/screens/login_form.dart';
import 'package:sap_bloc_compare/screens/overview_screen.dart';
import 'package:sap_bloc_compare/screens/start_screen.dart';
import 'package:sap_bloc_compare/state_manager/redux/redux_middleware.dart';

import 'redux_actions.dart';

class ReduxLoginScreen extends StatelessWidget {
  const ReduxLoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return StoreConnector<AuthState, AuthState>(
      converter: (store) => store.state,

      onDidChange: (previous, current) {
        if (current.status == AuthStatus.success) {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(
              builder: (_) => OverviewScreen(
                email: current.user?.email,
                onLogout: () {
                  StoreProvider.of<AuthState>(context).dispatch(logoutThunk());
                  WidgetsBinding.instance.addPostFrameCallback((_) {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (_) => const StartScreen()),
                    );
                  });
                },
              ),
            ),
          );
        }
      },

      builder: (context, state) {
        return Scaffold(
          appBar: AppBar(title: const Text('Redux Login')),
          body: LoginForm(
            loading: state.status == AuthStatus.loading,
            isEmailValid: state.isEmailValid,
            isPasswordValid: state.isPasswordValid,
            error: state.error,
            onEmailChanged: (v) =>
                StoreProvider.of<AuthState>(context).dispatch(EmailChanged(v)),
            onPasswordChanged: (v) => StoreProvider.of<AuthState>(
              context,
            ).dispatch(PasswordChanged(v)),
            onSubmit: () => StoreProvider.of<AuthState>(
              context,
            ).dispatch(loginRequestThunk(AuthRepository())),
          ),
        );
      },
    );
  }
}
