import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sap_bloc_compare/common/auth_state.dart';
import 'package:sap_bloc_compare/screens/login_form.dart';
import 'package:sap_bloc_compare/screens/overview_screen.dart';
import 'package:sap_bloc_compare/screens/start_screen.dart';
import 'package:sap_bloc_compare/state_manager/cubit/auth_cubit.dart';

class CubitLoginScreen extends StatelessWidget {
  const CubitLoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Cubit Login')),
      body: BlocConsumer<AuthCubit, AuthState>(
        listener: (context, state) {
          if (state.status == AuthStatus.success) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (_) => OverviewScreen(
                  email: context.read<AuthCubit>().state.user?.email,
                  onLogout: () {
                    context.read<AuthCubit>().logout();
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
          return SafeArea(
            child: LoginForm(
              loading: state.status == AuthStatus.loading,
              isEmailValid: state.isEmailValid,
              isPasswordValid: state.isPasswordValid,
              error: state.error,
              onEmailChanged: context.read<AuthCubit>().emailChanged,
              onPasswordChanged: context.read<AuthCubit>().passwordChanged,
              onSubmit: context.read<AuthCubit>().login,
            ),
          );
        },
      ),
    );
  }
}
