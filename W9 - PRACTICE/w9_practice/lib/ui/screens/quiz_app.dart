import 'package:flutter/material.dart';

import '../../service/quiz_service.dart';
import '../theme/theme.dart';
import 'welcome/welcome_screen.dart';
import 'questions/question_screen.dart';
import 'result/result_screen.dart';

enum ScreenState {
  welcome,
  question,
  result,
}

class QuizApp extends StatefulWidget {
  final QuizService quizService;

  const QuizApp({
    super.key,
    required this.quizService,
  });

  @override
  State<QuizApp> createState() => QuizAppState();
}

class QuizAppState extends State<QuizApp> {
  ScreenState state = ScreenState.welcome;
  int questionIndex = 0;

  void onStartPressed() {
    setState(() {
      state = ScreenState.question;
      questionIndex = 0;
    });
  }

  void onAnswerSelected(String answer) {
    setState(() {
      widget.quizService.setPlayerAnswer(questionIndex + 1, answer);
      if (questionIndex < widget.quizService.quiz.questions.length - 1) {
        questionIndex++;
      } else {
        state = ScreenState.result;
      }
    });
  }

  void onReStartPressed() {
    setState(() {
      state = ScreenState.welcome;
      questionIndex = 0;
      widget.quizService.resetAnswer();
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        backgroundColor: AppTheme.primaryColor,
        body: Center(
            // Temporary welcome screen !! To be updated
            child: switch (state) {
          ScreenState.question => QuestionScreen(
              onAnswerSelected: onAnswerSelected,
              question: widget.quizService.quiz.questions[questionIndex],
            ),
          ScreenState.welcome => WelcomeScreen(
              onStartPresssed: onStartPressed,
              title: widget.quizService.quiz.title),
          ScreenState.result => ResultScreen(
              onReStartPressed: onReStartPressed,
              score: widget.quizService.score,
              cQuestion: widget.quizService.cQuestion,
            ),
        }),
      ),
    );
  }
}
