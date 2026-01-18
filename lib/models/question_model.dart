class Question {
  final String text;
  final List<String> options; // must be 4
  final int correctIndex; // 0..3

  Question({
    required this.text,
    required this.options,
    required this.correctIndex,
  })  : assert(options.length == 4, 'Each question must have exactly 4 options'),
        assert(correctIndex >= 0 && correctIndex < 4, 'correctIndex must be 0..3');
}
