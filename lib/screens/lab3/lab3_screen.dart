import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../core/models/game_settings.dart';
import '../../core/services/settings_storage.dart';
import '../../routes/routes.dart';

class Lab3Screen extends StatefulWidget {
  const Lab3Screen({super.key});

  @override
  State<Lab3Screen> createState() => _Lab3ScreenState();
}

class _Lab3ScreenState extends State<Lab3Screen> {
  bool withRepeats = true;
  String category = 'Всі';
  String difficulty = 'Нормально';
  bool showProgress = true;
  bool progressByQuestions = true;

  int _durationForDifficulty(String d) {
    switch (d) {
      case 'Легко':
        return 180;
      case 'Складно':
        return 60;
      default:
        return 120;
    }
  }

  @override
  void initState() {
    super.initState();
    SettingsStorage.loadGameSettings().then((GameSettings? s) {
      if (s != null) {
        setState(() {
          withRepeats = s.withRepeats;
          category = s.category ?? category;
          difficulty = s.difficulty ?? difficulty;
          showProgress = s.showProgress;
          progressByQuestions = s.progressByQuestions;
        });
      }
    });
  }

  Future<void> _startWithSettings() async {
    final GameSettings settings = GameSettings(
      withRepeats: withRepeats,
      durationSeconds: _durationForDifficulty(difficulty),
      maxQuestions: 20,
      category: category,
      difficulty: difficulty,
      showProgress: showProgress,
      progressByQuestions: progressByQuestions,
    );
    await SettingsStorage.saveGameSettings(settings);
    Get.toNamed(AppRoutes.lab2Task2, arguments: <String, dynamic>{'fromSettings': true});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Lab 3 — Settings')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            SwitchListTile(
              title: const Text('З повторами'),
              value: withRepeats,
              onChanged: (bool v) => setState(() => withRepeats = v),
            ),
            SwitchListTile(
              title: const Text('Показувати прогрес'),
              value: showProgress,
              onChanged: (bool v) => setState(() => showProgress = v),
            ),
            CheckboxListTile(
              title: const Text('Прогрес за кількістю питань (інакше — за часом)'),
              value: progressByQuestions,
              onChanged: (bool? v) => setState(() => progressByQuestions = v ?? progressByQuestions),
            ),
            const SizedBox(height: 8),
            const Text('Складність'),
            RadioListTile<String>(
              title: const Text('Легко (3 хв)'),
              value: 'Легко',
              groupValue: difficulty,
              onChanged: (String? v) => setState(() => difficulty = v ?? difficulty),
            ),
            RadioListTile<String>(
              title: const Text('Нормально (2 хв)'),
              value: 'Нормально',
              groupValue: difficulty,
              onChanged: (String? v) => setState(() => difficulty = v ?? difficulty),
            ),
            RadioListTile<String>(
              title: const Text('Складно (1 хв)'),
              value: 'Складно',
              groupValue: difficulty,
              onChanged: (String? v) => setState(() => difficulty = v ?? difficulty),
            ),
            const SizedBox(height: 8),
            const Text('Категорія'),
            DropdownButton<String>(
              value: category,
              items: const <DropdownMenuItem<String>>[
                DropdownMenuItem<String>(value: 'Всі', child: Text('Всі')),
                DropdownMenuItem<String>(value: 'Географія', child: Text('Географія')),
                DropdownMenuItem<String>(value: 'Річки', child: Text('Річки')),
                DropdownMenuItem<String>(value: 'Історія', child: Text('Історія')),
                DropdownMenuItem<String>(value: 'Адміністративний устрій', child: Text('Адміністративний устрій')),
              ],
              onChanged: (String? v) => setState(() => category = v ?? category),
            ),
            const Spacer(),
            ElevatedButton(
              onPressed: _startWithSettings,
              child: const Text('Почати гру з налаштуваннями'),
            ),
          ],
        ),
      ),
    );
  }
}
