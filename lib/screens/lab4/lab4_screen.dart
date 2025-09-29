import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../routes/routes.dart';

class Lab4Screen extends StatelessWidget {
  const Lab4Screen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Lab 4')),
      body: OrientationBuilder(
        builder: (BuildContext context, Orientation orientation) {
          final bool isPortrait = orientation == Orientation.portrait;
          final Widget buttons = Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              ElevatedButton(
                onPressed: () => Get.toNamed(AppRoutes.lab4Registration),
                child: const Text('Registration'),
              ),
              const SizedBox(height: 12),
              ElevatedButton(
                onPressed: () => Get.toNamed(AppRoutes.lab3),
                child: const Text('Settings + Game'),
              ),
              const SizedBox(height: 12),
              ElevatedButton(
                onPressed: () => Get.toNamed(AppRoutes.lab4Results),
                child: const Text('Results'),
              ),
            ],
          );
          return Padding(
            padding: const EdgeInsets.all(16),
            child: isPortrait
                ? buttons
                : Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Expanded(child: buttons),
                    ],
                  ),
          );
        },
      ),
    );
  }
}


