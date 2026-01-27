class Question {
  final int? id;
  final String text;
  final List<String> options;
  final int correctIndex;
  final String category;

  Question({
    this.id,
    required this.text,
    required this.options,
    required this.correctIndex,
    required this.category,
  })  : assert(options.length == 4),
        assert(correctIndex >= 0 && correctIndex < 4);

  Map<String, dynamic> toMap() => {
    'id': id,
    'text': text,
    'options': options.join('|||'),
    'correctIndex': correctIndex,
    'category': category,
  };

  factory Question.fromMap(Map<String, dynamic> map) => Question(
    id: map['id'] as int?,
    text: map['text'] as String,
    options: (map['options'] as String).split('|||'),
    correctIndex: map['correctIndex'] as int,
    category: map['category'] as String,
  );
}
