class Question {
  final String title;
  final List<String> possibleAnswers;
  final String goodAnswer;
  final int id;

  const Question({
    required this.id,
    required this.title,
    required this.possibleAnswers,
    required this.goodAnswer,
  });
}
