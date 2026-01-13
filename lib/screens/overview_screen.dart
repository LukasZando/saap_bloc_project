import 'package:flutter/material.dart';

class OverviewScreen extends StatelessWidget {
  final String? email;
  final VoidCallback onLogout;

  const OverviewScreen({super.key, this.email, required this.onLogout});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Overview'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              onLogout();
            },
          ),
        ],
      ),
      body: Center(
        child: email == null
            ? const Text('No user logged in')
            : Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.account_circle, size: 80),
                  const SizedBox(height: 16),
                  Text(
                    'Welcome',
                    style: Theme.of(context).textTheme.headlineSmall,
                  ),
                  const SizedBox(height: 8),
                  Text(email!, style: Theme.of(context).textTheme.titleMedium),
                ],
              ),
      ),
    );
  }
}
