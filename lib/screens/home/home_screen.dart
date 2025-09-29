import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../routes/routes.dart';
import '../../core/services/auth_service.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final AuthService auth = Get.find<AuthService>();
    return Scaffold(
      appBar: AppBar(
        title: const Text('Home'),
        actions: <Widget>[
          Obx(() {
            final bool loggedIn = auth.currentUser.value != null;
            if (!loggedIn) {
              return TextButton(
                onPressed: () => Get.toNamed(AppRoutes.lab4Login),
                child: const Text('Login', style: TextStyle(color: Colors.white)),
              );
            }
            return TextButton(
              onPressed: () async {
                await auth.logout();
                Get.snackbar('Signed out', 'You are now a guest');
              },
              child: const Text('Logout', style: TextStyle(color: Colors.white)),
            );
          }),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            Obx(() {
              final String who = auth.currentUser.value?.name ?? 'Guest';
              final String email = auth.currentUser.value?.email ?? '';
              return Text('User: $who${email.isNotEmpty ? ' ($email)' : ''}');
            }),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () => Get.toNamed(AppRoutes.lab2),
              child: const Text('Lab 2'),
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: () => Get.toNamed(AppRoutes.lab3),
              child: const Text('Lab 3'),
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: () => Get.toNamed(AppRoutes.lab4),
              child: const Text('Lab 4'),
            ),
          ],
        ),
      ),
    );
  }
}
