import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:sap_bloc_compare/common/auth_state.dart';
import 'package:sap_bloc_compare/screens/login_form.dart';
import 'package:sap_bloc_compare/screens/overview_screen.dart';
import 'package:sap_bloc_compare/screens/start_screen.dart';
import 'package:sap_bloc_compare/state_manager/mobx/auth_mobx.dart';
import 'package:provider/provider.dart';

class MobxLoginScreen extends StatelessWidget {
  const MobxLoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final store = context.read<MobXStore>();

    return Observer(
      builder: (_) {
        final state = store.state;

        if (state.status == AuthStatus.success) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (_) => OverviewScreen(
                  email: state.user?.email,
                  onLogout: () {
                    store.logout();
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
          });
        }

        return Scaffold(
          appBar: AppBar(title: const Text('MobX Login')),
          body: LoginForm(
            loading: state.status == AuthStatus.loading,
            isEmailValid: state.isEmailValid,
            isPasswordValid: state.isPasswordValid,
            error: state.error,
            onEmailChanged: store.setEmail,
            onPasswordChanged: store.setPassword,
            onSubmit: store.login,
          ),
        );
      },
    );
  }
}
