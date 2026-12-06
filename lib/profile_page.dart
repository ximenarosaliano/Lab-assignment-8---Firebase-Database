import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'auth_repository.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final authRepo = context.watch<AuthRepository>();
    final user = authRepo.user;

    if (user == null) {
      return const Scaffold(
        body: Center(
          child: Text('Not authenticated'),
        ),
      );
    }

    final providers = user.providerData
        .map((provider) => provider.providerId)
        .join(', ');

    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Icon(
              Icons.account_circle,
              size: 90,
            ),
            const SizedBox(height: 16),
            const Text(
              'Account Information',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 24),
            Card(
              child: Column(
                children: [
                  ListTile(
                    leading: const Icon(Icons.email),
                    title: const Text('Email'),
                    subtitle: Text(user.email ?? ''),
                  ),
                  const Divider(),
                  ListTile(
                    leading: const Icon(Icons.badge),
                    title: const Text('User ID'),
                    subtitle: Text(user.uid),
                  ),
                  const Divider(),
                  ListTile(
                    leading: const Icon(Icons.security),
                    title: const Text(
                      'Authentication Provider',
                    ),
                    subtitle: Text(providers),
                  ),
                  const Divider(),
                  const ListTile(
                    leading: Icon(Icons.check_circle),
                    title: Text('Login Status'),
                    subtitle: Text('Logged In'),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: authRepo.isLoading
                  ? null
                  : () async {
                await authRepo.signOut();

                if (!context.mounted) return;

                Navigator.of(context).popUntil(
                      (route) => route.isFirst,
                );
              },
              child: const Text('Sign Out'),
            ),
          ],
        ),
      ),
    );
  }
}
