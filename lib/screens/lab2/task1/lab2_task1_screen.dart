import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'controller/lab2_task1_controller.dart';

class Lab2Task1Screen extends StatelessWidget {
  const Lab2Task1Screen({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<Lab2Task1Controller>(
      init: Lab2Task1Controller(),
      builder: (Lab2Task1Controller c) {
        return Scaffold(
          appBar: AppBar(
            title: const Text('Lab 2 — Task 1'),
            leading: IconButton(
              icon: const Icon(Icons.arrow_back),
              onPressed: () => Get.back(),
            ),
            actions: <Widget>[
              IconButton(
                onPressed: c.restart,
                icon: const Icon(Icons.refresh),
                tooltip: 'Restart',
              ),
            ],
          ),
          body: Obx(() {
            return Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: <Widget>[
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: <Widget>[
                      Text('Time: ${c.timeLabel}', style: Theme.of(context).textTheme.titleLarge),
                      Text('Score: ${c.score.value}', style: Theme.of(context).textTheme.titleLarge),
                    ],
                  ),
                  const SizedBox(height: 40),
                  Expanded(
                    child: Center(
                      child: c.isFinished.value
                          ? Column(
                              mainAxisSize: MainAxisSize.min,
                              children: <Widget>[
                                Text(
                                  'Result: ${c.score.value}',
                                  style: Theme.of(context).textTheme.displaySmall,
                                ),
                                const SizedBox(height: 12),
                                Text('Правильно: ${c.correctCount.value}', style: Theme.of(context).textTheme.titleLarge),
                                const SizedBox(height: 4),
                                Text('Неправильно: ${c.wrongCount.value}', style: Theme.of(context).textTheme.titleLarge),
                              ],
                            )
                          : Text(
                              c.textLabel.value,
                              style: TextStyle(
                                fontSize: 48,
                                fontWeight: FontWeight.bold,
                                color: c.displayedColor.value,
                              ),
                            ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  if (!c.isFinished.value)
                    Row(
                      children: <Widget>[
                        Expanded(
                          child: ElevatedButton(
                            onPressed: () => c.answer(true),
                            child: const Text('Збігається'),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: ElevatedButton(
                            onPressed: () => c.answer(false),
                            child: const Text('Не збігається'),
                          ),
                        ),
                      ],
                    ),
                  if (c.isFinished.value) ...<Widget>[
                    ElevatedButton(
                      onPressed: c.restart,
                      child: const Text('Почати знову'),
                    ),
                  ],
                ],
              ),
            );
          }),
        );
      },
    );
  }
}
