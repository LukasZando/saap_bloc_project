import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sap_bloc_compare/common/auth_event.dart';
import 'package:sap_bloc_compare/common/auth_state.dart';
import 'package:sap_bloc_compare/screens/login_form.dart';
import 'package:sap_bloc_compare/screens/overview_screen.dart';
import 'package:sap_bloc_compare/screens/start_screen.dart';
import 'package:sap_bloc_compare/state_manager/bloc/auth_bloc.dart';

class BlocLoginScreen extends StatelessWidget {
  const BlocLoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('BLoC Login')),
      body: BlocConsumer<AuthBloc, AuthState>(
        listener: (context, state) {
          if (state.status == AuthStatus.success) {
            final bloc = context.read<AuthBloc>();
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (newContext) => BlocProvider.value(
                  value: bloc, // reuse existing bloc
                  child: OverviewScreen(
                    email: bloc.state.user?.email,
                    onLogout: () {
                      bloc.add(LogoutRequested());
                      Navigator.of(context).pushAndRemoveUntil(
                        MaterialPageRoute(builder: (_) => const StartScreen()),
                        (route) => false,
                      );
                    },
                  ),
                ),
              ),
            );
          }
        },
        builder: (context, state) {
          return SafeArea(
            child: LoginForm(
              loading: state.status == AuthStatus.loading,
              isEmailValid: state.isEmailValid,
              isPasswordValid: state.isPasswordValid,
              error: state.error,
              onEmailChanged: (v) =>
                  context.read<AuthBloc>().add(EmailChanged(v)),
              onPasswordChanged: (v) =>
                  context.read<AuthBloc>().add(PasswordChanged(v)),
              onSubmit: () => context.read<AuthBloc>().add(LoginSubmitted()),
            ),
          );
        },
      ),
    );
  }
}
