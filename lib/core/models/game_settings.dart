class GameSettings {
  final bool withRepeats;
  final int durationSeconds;
  final int maxQuestions;
  final String? category;
  final String? difficulty;
  final bool showProgress;
  final bool progressByQuestions;

  const GameSettings({
    required this.withRepeats,
    required this.durationSeconds,
    required this.maxQuestions,
    this.category,
    this.difficulty,
    this.showProgress = false,
    this.progressByQuestions = true,
  });

  GameSettings copyWith({
    bool? withRepeats,
    int? durationSeconds,
    int? maxQuestions,
    String? category,
    String? difficulty,
    bool? showProgress,
    bool? progressByQuestions,
  }) {
    return GameSettings(
      withRepeats: withRepeats ?? this.withRepeats,
      durationSeconds: durationSeconds ?? this.durationSeconds,
      maxQuestions: maxQuestions ?? this.maxQuestions,
      category: category ?? this.category,
      difficulty: difficulty ?? this.difficulty,
      showProgress: showProgress ?? this.showProgress,
      progressByQuestions: progressByQuestions ?? this.progressByQuestions,
    );
  }
}
