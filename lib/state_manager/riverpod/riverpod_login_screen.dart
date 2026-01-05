import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sap_bloc_compare/common/auth_state.dart';
import 'package:sap_bloc_compare/screens/login_form.dart';
import 'package:sap_bloc_compare/screens/overview_screen.dart';
import 'package:sap_bloc_compare/screens/start_screen.dart';
import 'package:sap_bloc_compare/state_manager/riverpod/auth_riverpod.dart';

class RiverpodLoginScreen extends ConsumerWidget {
  const RiverpodLoginScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(authProvider);

    ref.listen<AuthState>(authProvider, (_, next) {
      if (next.status == AuthStatus.success) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (_) => OverviewScreen(
              email: next.user?.email,
              onLogout: () {
                ref.read(authProvider.notifier).logout();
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
    });

    return Scaffold(
      appBar: AppBar(title: const Text('Riverpod Login')),
      body: LoginForm(
        loading: state.status == AuthStatus.loading,
        isEmailValid: state.isEmailValid,
        isPasswordValid: state.isPasswordValid,
        error: state.error,
        onEmailChanged: ref.read(authProvider.notifier).emailChanged,
        onPasswordChanged: ref.read(authProvider.notifier).passwordChanged,
        onSubmit: ref.read(authProvider.notifier).login,
      ),
    );
  }
}
