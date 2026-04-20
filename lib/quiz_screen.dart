import 'package:flutter/material.dart';
import 'api_service.dart';
import 'question.dart';

class QuizScreen extends StatefulWidget {
  @override
  _QuizScreenState createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  List<Question> _questions = [];
  int _currentIndex = 0;
  int _score = 0;
  bool _answered = false;

  @override
  void initState() {
    super.initState();
    loadQuestions();
  }

  void loadQuestions() async {
    final questions = await ApiService.fetchQuestions();
    setState(() {
      _questions = questions;
    });
  }

  void answerQuestion(String selected) {
    if (_answered) return;

    setState(() {
      _answered = true;

      if (selected == _questions[_currentIndex].correctAnswer) {
        _score++;
      }
    });
  }

  void nextQuestion() {
    setState(() {
      _currentIndex++;
      _answered = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_questions.isEmpty) {
      return Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    final currentQ = _questions[_currentIndex];

    return Scaffold(
      appBar: AppBar(title: Text("Quiz App")),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            Text(currentQ.question),

            ...currentQ.options.map((option) {
              return ElevatedButton(
                onPressed: _answered ? null : () => answerQuestion(option),
                child: Text(option),
              );
            }),

            SizedBox(height: 20),

            if (_answered)
              ElevatedButton(
                onPressed: nextQuestion,
                child: Text("Next"),
              ),

            Text("Score: $_score"),
          ],
        ),
      ),
    );
  }
}