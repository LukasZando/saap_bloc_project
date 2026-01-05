import 'package:flutter/material.dart';

class LoginForm extends StatelessWidget {
  final bool loading;
  final bool isEmailValid;
  final bool isPasswordValid;
  final String? error;
  final void Function(String) onEmailChanged;
  final void Function(String) onPasswordChanged;
  final VoidCallback onSubmit;

  const LoginForm({
    super.key,
    required this.loading,
    required this.isEmailValid,
    required this.isPasswordValid,
    required this.onEmailChanged,
    required this.onPasswordChanged,
    required this.onSubmit,
    this.error,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 16, right: 16),
      child: Column(
        children: [
          TextField(
            onChanged: onEmailChanged,
            decoration: InputDecoration(
              labelText: 'Email',
              errorText: isEmailValid ? null : 'Invalid email',
            ),
          ),
          const SizedBox(height: 16),

          TextField(
            obscureText: true,
            onChanged: onPasswordChanged,
            decoration: InputDecoration(
              labelText: 'Password',
              errorText: isPasswordValid ? null : 'Min 6 characters',
            ),
          ),
          const SizedBox(height: 24),

          if (error != null)
            Text(error!, style: const TextStyle(color: Colors.red)),

          ElevatedButton(
            onPressed: loading ? null : onSubmit,
            child:
                loading
                    ? const CircularProgressIndicator()
                    : const Text('Login'),
          ),
        ],
      )
    );
  }
}
