import 'package:basic_quiz_app/Data/questions.dart';
import 'package:basic_quiz_app/questions_screen.dart';
import 'package:basic_quiz_app/results_screen.dart';
import 'package:basic_quiz_app/start_screen.dart';
import 'package:flutter/material.dart';

class Quiz extends StatefulWidget {
  const Quiz({super.key});

  @override
  State<Quiz> createState() {
    return _QuizState();
  }
}

class _QuizState extends State<Quiz> {

  Widget? activeScreen;
  List<String> answers = [];

  @override
  void initState() {
    activeScreen = StartScreen(_switchScreen);
    super.initState();
  }

  void _switchScreen(String screenId) {

    setState(() {
      switch (screenId) {
        case 'start':
          answers.clear();
          activeScreen = StartScreen(_switchScreen);
          break;
        case 'questions':
          activeScreen = QuestionsScreen(_onQuestionAnswered);
          break;
        case 'results':
          activeScreen = ResultScreen(_switchScreen, answers);
          break;
      }
    });
  }

  void _onQuestionAnswered(String answer) {
    answers.add(answer);
    if(answers.length == questions.length){
      setState(() {
        _switchScreen('results');
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        body: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.deepPurple, Colors.deepPurpleAccent],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: activeScreen,
        ),
      ),
    );
  }
}
