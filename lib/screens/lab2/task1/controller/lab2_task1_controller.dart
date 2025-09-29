import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Lab2Task1Controller extends GetxController {
  final RxInt remainingSeconds = 180.obs;
  final RxInt score = 0.obs;
  final RxInt correctCount = 0.obs;
  final RxInt wrongCount = 0.obs;
  final RxString textLabel = ''.obs;
  final Rx<Color> displayedColor = Colors.white.obs;
  final RxBool expectedMatch = false.obs;
  final RxBool isFinished = false.obs;

  Timer? _timer;
  final Random _random = Random();

  final Map<String, Color> _palette = <String, Color>{
    'RED': Colors.red,
    'GREEN': Colors.green,
    'BLUE': Colors.blue,
    'YELLOW': Colors.yellow,
    'PURPLE': Colors.purple,
    'ORANGE': Colors.orange,
    'BLACK': Colors.black,
    'WHITE': Colors.white,
  };

  @override
  void onInit() {
    super.onInit();
    startGame();
  }

  @override
  void onClose() {
    _timer?.cancel();
    super.onClose();
  }

  void startGame() {
    isFinished.value = false;
    score.value = 0;
    correctCount.value = 0;
    wrongCount.value = 0;
    remainingSeconds.value = 180;
    _startTimer();
    _generateRound();
  }

  void restart() {
    _timer?.cancel();
    startGame();
  }

  void _startTimer() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (Timer t) {
      if (remainingSeconds.value <= 1) {
        remainingSeconds.value = 0;
        isFinished.value = true;
        t.cancel();
        return;
      }
      remainingSeconds.value = remainingSeconds.value - 1;
    });
  }

  void _generateRound() {
    final List<String> names = _palette.keys.toList(growable: false);
    final String chosenName = names[_random.nextInt(names.length)];
    final bool makeMatch = _random.nextBool();

    Color colorToShow;
    if (makeMatch) {
      colorToShow = _palette[chosenName]!;
    } else {
      final List<String> otherNames = names.where((String n) => n != chosenName).toList(growable: false);
      final String differentName = otherNames[_random.nextInt(otherNames.length)];
      colorToShow = _palette[differentName]!;
    }

    textLabel.value = chosenName;
    displayedColor.value = colorToShow;
    expectedMatch.value = makeMatch;
  }

  void answer(bool userThinksMatch) {
    if (isFinished.value || remainingSeconds.value <= 0) return;
    final bool isCorrect = userThinksMatch == expectedMatch.value;
    if (isCorrect) {
      score.value = score.value + 1;
      correctCount.value = correctCount.value + 1;
    } else {
      wrongCount.value = wrongCount.value + 1;
    }
    _generateRound();
  }

  String get timeLabel {
    final int minutes = remainingSeconds.value ~/ 60;
    final int seconds = remainingSeconds.value % 60;
    final String s = seconds < 10 ? '0$seconds' : '$seconds';
    return '$minutes:$s';
  }
}
