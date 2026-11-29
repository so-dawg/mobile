import '../model/question.dart';
import '../model/quiz.dart';

class QuizService {
  late Quiz quiz;
  Map<int, String> answered = {};

  QuizService() {
    _createQuestion();
  }

  int get score {
    int result = 0;
    answered.forEach((k, v) {
      for (var n in quiz.questions) {
        if (n.id == k) {
          if (n.goodAnswer == v) {
            result += 5;
          }
        }
      }
    });
    return result;
  }

  int get cQuestion => quiz.questions.length;

  void _createQuestion() {
    Question q1 = const Question(
        title: "Who is the best teacher?",
        possibleAnswers: ["ronan", "hongly", 'leangsiv'],
        goodAnswer: 'ronan',
        id: 1);
    Question q2 = const Question(
        title: "Which color is the best?",
        possibleAnswers: ["blue", "red", 'green'],
        goodAnswer: 'red',
        id: 2);

    List<Question> myQuestions = [q1, q2];
    quiz = Quiz(title: "Crazy Quizz", questions: myQuestions);
  }

  void setPlayerAnswer(int questionId, String choiceId) {
    answered[questionId] = choiceId;
  }

  void resetAnswer() {
    answered.clear();
  }
}
