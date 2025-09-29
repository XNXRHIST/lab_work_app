import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../routes/routes.dart';

class Lab2Screen extends StatelessWidget {
  const Lab2Screen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Lab 2')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            ElevatedButton(
              onPressed: () => Get.toNamed(AppRoutes.lab2Task1),
              child: const Text('Lab 2 — Task 1'),
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: () => Get.toNamed(AppRoutes.lab2Task2),
              child: const Text('Lab 2 — Task 2'),
            ),
          ],
        ),
      ),
    );
  }
}
