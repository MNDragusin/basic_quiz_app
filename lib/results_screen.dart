import 'package:basic_quiz_app/questions_summary.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'Data/questions.dart';

class ResultScreen extends StatelessWidget {
  const ResultScreen(this._startQuizCb, this._chosenAnswers, {super.key});

  final Function(String screenId) _startQuizCb;
  final List<String> _chosenAnswers;

  List<Map<String, Object>> _getSummaryData() {
    final summary = <Map<String, Object>>[];

    for (var i = 0; i < _chosenAnswers.length; i++) {
      summary.add({
        'question_index': i,
        'question': questions[i].questionText,
        'correct_answer': questions[i].answers[0],
        'user_answer': _chosenAnswers[i],
      });
    }

    return summary;
  }

  @override
  Widget build(BuildContext context) {
    final numTotalQuestions = questions.length;
    final summaryData = _getSummaryData();
    final numCorrectQuestions = summaryData.where((data) {
      return data['user_answer'] == data['correct_answer'];
    }).length;

    return SizedBox(
      width: double.infinity,
      child: Container(
        margin: const EdgeInsets.all(40),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'You answered $numCorrectQuestions out of $numTotalQuestions questions correctly!',
              textAlign: TextAlign.center,
              style: GoogleFonts.lato(
                fontSize: 24,
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 30),
            QuestionsSummary(summaryData),
            TextButton.icon(
              onPressed: () => {
                _startQuizCb('start')
              },
              icon: Icon(Icons.refresh),
              label: Text('Restart Quiz'),
            ),
          ],
        ),
      ),
    );
  }
}
