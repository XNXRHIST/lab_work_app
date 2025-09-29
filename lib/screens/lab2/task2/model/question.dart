class Question {
  final String text;
  final bool isTrue;
  final String category;
  final String? source;

  const Question({
    required this.text,
    required this.isTrue,
    required this.category,
    this.source,
  });
}






