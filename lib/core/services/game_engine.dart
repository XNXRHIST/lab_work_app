import 'dart:async';
import 'dart:math';
import 'package:get/get.dart';
import '../../screens/lab2/task2/model/question.dart';
import '../../screens/lab2/task2/model/question_bank.dart';
import '../models/game_settings.dart';

class GameEngine extends GetxController {
  GameEngine(this.settings);

  final GameSettings settings;

  final RxBool isRunning = false.obs;
  final RxBool isFinished = false.obs;

  final RxInt remainingSeconds = 0.obs;
  final RxInt questionsAnswered = 0.obs;
  final RxInt score = 0.obs;
  final RxInt correctCount = 0.obs;
  final RxInt wrongCount = 0.obs;

  final RxDouble progress = 0.0.obs;

  final Rxn<Question> current = Rxn<Question>();

  final Random _random = Random();
  Timer? _timer;
  final List<Question> _pool = <Question>[];

  List<Question> _filteredQuestions() {
    if (settings.category == null || settings.category == 'Всі') {
      return QuestionBank.questions;
    }
    return QuestionBank.questions.where((Question q) => q.category == settings.category).toList();
  }

  void start() {
    isRunning.value = true;
    isFinished.value = false;
    score.value = 0;
    correctCount.value = 0;
    wrongCount.value = 0;
    questionsAnswered.value = 0;
    progress.value = 0.0;
    remainingSeconds.value = settings.durationSeconds;
    _pool
      ..clear()
      ..addAll(_filteredQuestions());
    _startTimer();
    _nextQuestion();
  }

  void restart() {
    _timer?.cancel();
    start();
  }

  void stop() {
    _timer?.cancel();
    isRunning.value = false;
    isFinished.value = true;
  }

  void answer(bool userSaysTrue) {
    if (!isRunning.value || isFinished.value) return;
    final Question? q = current.value;
    if (q == null) return;
    final bool isCorrect = (userSaysTrue == q.isTrue);
    if (isCorrect) {
      score.value = score.value + 1;
      correctCount.value = correctCount.value + 1;
    } else {
      wrongCount.value = wrongCount.value + 1;
    }
    questionsAnswered.value = questionsAnswered.value + 1;

    _updateProgress();

    if (questionsAnswered.value >= settings.maxQuestions) {
      stop();
      return;
    }
    _nextQuestion();
  }

  void _startTimer() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (Timer t) {
      if (remainingSeconds.value <= 1) {
        remainingSeconds.value = 0;
        _updateProgress();
        stop();
        return;
      }
      remainingSeconds.value = remainingSeconds.value - 1;
      _updateProgress();
    });
  }

  void _nextQuestion() {
    final List<Question> source = _filteredQuestions();
    if (source.isEmpty) {
      stop();
      return;
    }
    if (settings.withRepeats) {
      current.value = source[_random.nextInt(source.length)];
      return;
    }
    if (_pool.isEmpty) {
      current.value = source[_random.nextInt(source.length)];
      return;
    }
    final int idx = _random.nextInt(_pool.length);
    current.value = _pool.removeAt(idx);
  }

  void _updateProgress() {
    if (!settings.showProgress) {
      progress.value = 0.0;
      return;
    }
    if (settings.progressByQuestions) {
      progress.value = questionsAnswered.value / settings.maxQuestions;
    } else {
      final int total = settings.durationSeconds;
      final int spent = total - remainingSeconds.value;
      progress.value = total == 0 ? 0.0 : spent / total;
    }
    if (progress.value < 0) progress.value = 0.0;
    if (progress.value > 1) progress.value = 1.0;
  }

  String get timeLabel {
    final int minutes = remainingSeconds.value ~/ 60;
    final int seconds = remainingSeconds.value % 60;
    final String s = seconds < 10 ? '0$seconds' : '$seconds';
    return '$minutes:$s';
  }

  @override
  void onClose() {
    _timer?.cancel();
    super.onClose();
  }
}
