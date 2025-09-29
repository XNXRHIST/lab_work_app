import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../routes/routes.dart' as app_routes;
import 'controller/lab2_task2_controller.dart';

class Lab2Task2Screen extends StatelessWidget {
  const Lab2Task2Screen({super.key});

  @override
  Widget build(BuildContext context) {
    final Map<dynamic, dynamic>? args = Get.arguments as Map<dynamic, dynamic>?;
    final bool fromSettings = (args != null && (args['fromSettings'] as bool? ?? false));

    return GetBuilder<Lab2Task2Controller>(
      init: Lab2Task2Controller(),
      builder: (Lab2Task2Controller c) {
        final bool initialized = c.engine != null;
        return Scaffold(
          appBar: AppBar(
            title: const Text('Lab 2 — Task 2'),
            leading: IconButton(
              icon: const Icon(Icons.arrow_back),
              onPressed: () => Get.back(),
            ),
            actions: <Widget>[
              IconButton(
                onPressed: c.restart,
                icon: const Icon(Icons.refresh),
              ),
            ],
          ),
          body: !initialized
              ? const Center(child: CircularProgressIndicator())
              : Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: <Widget>[
                      Obx(() => Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: <Widget>[
                              Text('Time: ${c.timeLabel}', style: Theme.of(context).textTheme.titleLarge),
                              Text('Score: ${c.engine!.score.value}', style: Theme.of(context).textTheme.titleLarge),
                            ],
                          )),
                      const SizedBox(height: 8),
                      Obx(() => Text(
                            'Questions: ${c.engine!.questionsAnswered.value}/${Lab2Task2Controller.maxQuestions}',
                            style: Theme.of(context).textTheme.titleMedium,
                          )),
                      const SizedBox(height: 8),
                      Obx(() {
                        final double v = c.engine!.progress.value;
                        final bool visible = c.engine!.settings.showProgress;
                        return visible ? LinearProgressIndicator(value: v) : const SizedBox.shrink();
                      }),
                      const SizedBox(height: 12),
                      if (!fromSettings)
                        Row(
                          children: <Widget>[
                            const Text('З повторами'),
                            const SizedBox(width: 8),
                            Switch(
                              value: c.engine!.settings.withRepeats,
                              onChanged: (bool v) => c.toggleMode(v),
                            ),
                          ],
                        ),
                      const SizedBox(height: 12),
                      Expanded(
                        child: Obx(() {
                          if (!c.engine!.isRunning.value && !c.engine!.isFinished.value) {
                            return Center(
                              child: ElevatedButton(
                                onPressed: c.start,
                                child: const Text('Почати'),
                              ),
                            );
                          }
                          if (c.engine!.isRunning.value) {
                            return Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: <Widget>[
                                Expanded(
                                  child: Center(
                                    child: Text(
                                      c.engine!.current.value?.text ?? '',
                                      textAlign: TextAlign.center,
                                      style: Theme.of(context).textTheme.titleLarge,
                                    ),
                                  ),
                                ),
                                Row(
                                  children: <Widget>[
                                    Expanded(
                                      child: ElevatedButton(
                                        onPressed: () => c.answer(true),
                                        child: const Text('Вірно'),
                                      ),
                                    ),
                                    const SizedBox(width: 12),
                                    Expanded(
                                      child: ElevatedButton(
                                        onPressed: () => c.answer(false),
                                        child: const Text('Невірно'),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            );
                          }
                          WidgetsBinding.instance.addPostFrameCallback((_) {
                            Get.offNamed(
                              app_routes.AppRoutes.lab4Results,
                              arguments: <String, dynamic>{
                                'score': c.engine!.score.value,
                                'correct': c.engine!.correctCount.value,
                                'wrong': c.engine!.wrongCount.value,
                                'category': c.engine!.settings.category ?? 'Всі',
                                'difficulty': c.engine!.settings.difficulty ?? '',
                              },
                            );
                          });
                          return const SizedBox.shrink();
                        }),
                      ),
                    ],
                  ),
                ),
        );
      },
    );
  }
}
