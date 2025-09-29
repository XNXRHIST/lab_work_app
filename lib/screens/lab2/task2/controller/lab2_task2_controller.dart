import 'package:get/get.dart';
import '../../../../core/models/game_settings.dart';
import '../../../../core/services/game_engine.dart';
import '../../../../core/services/settings_storage.dart';

class Lab2Task2Controller extends GetxController {
  static const int maxQuestions = 20;
  static const int gameDurationSeconds = 60;

  GameEngine? engine;

  @override
  void onInit() {
    super.onInit();
    _initEngine();
  }

  Future<void> _initEngine() async {
    final GameSettings defaultSettings = const GameSettings(
      withRepeats: true,
      durationSeconds: gameDurationSeconds,
      maxQuestions: maxQuestions,
    );
    final GameSettings settings = await SettingsStorage.loadGameSettings() ?? defaultSettings;
    engine = GameEngine(settings);
    update();
  }

  void toggleMode(bool value) {
    if (engine == null) return;
    engine = GameEngine(engine!.settings.copyWith(withRepeats: value));
    update();
  }

  void start() => engine?.start();
  void restart() => engine?.restart();
  void answer(bool userSaysTrue) => engine?.answer(userSaysTrue);

  String get timeLabel => engine?.timeLabel ?? '0:00';
}
