import 'package:flutter/material.dart';

class StartScreen extends StatelessWidget {

  const StartScreen(this.startQuizCb, {super.key});

  final void Function(String screenId) startQuizCb;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        spacing: 30,
        mainAxisSize: MainAxisSize.min,
        children: [
          Image.asset(
            'assets/images/quiz-logo.png',
            width: 300,
            color: Color.fromARGB(64, 255, 255, 255),
            //opacity: const AlwaysStoppedAnimation(.1),
          ),
          SizedBox(height: 50),
          const Text(
            'Learn flutter the fun way!',
            style: TextStyle(fontSize: 24, color: Colors.white),
          ),
          OutlinedButton.icon(onPressed: () => {
            startQuizCb('questions')
          },
              style: OutlinedButton.styleFrom(
                foregroundColor: Colors.white,
              ),
              icon: const Icon(Icons.arrow_right_alt),
              label: const Text('Start Quiz')),
        ],
      ),
    );
  }
}
