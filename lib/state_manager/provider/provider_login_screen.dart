import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sap_bloc_compare/common/auth_state.dart';
import 'package:sap_bloc_compare/screens/login_form.dart';
import 'package:sap_bloc_compare/screens/overview_screen.dart';
import 'package:sap_bloc_compare/screens/start_screen.dart';
import 'package:sap_bloc_compare/state_manager/provider/auth_provider.dart';

class ProviderLoginScreen extends StatelessWidget {
  const ProviderLoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();

    if (auth.state.status == AuthStatus.success) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (_) => OverviewScreen(
              email: auth.state.user?.email,
              onLogout: () {
                auth.logout();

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
      appBar: AppBar(title: const Text('Provider Login')),
      body: LoginForm(
        loading: auth.state.status == AuthStatus.loading,
        isEmailValid: auth.state.isEmailValid,
        isPasswordValid: auth.state.isPasswordValid,
        error: auth.state.error,
        onEmailChanged: auth.setEmail,
        onPasswordChanged: auth.setPassword,
        onSubmit: auth.login,
      ),
    );
  }
}
