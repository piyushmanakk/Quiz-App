class QuizQuestions {
  const QuizQuestions(this.text, this.answers, this.difficulty, {this.subject = ''});

  final String text;
  final List<String> answers;
  final String difficulty;
  final String subject;

  List<String> getShuffledAnswers() {
    final shuffledList = List.of(answers);
    shuffledList.shuffle();
    return shuffledList;
  }
}
