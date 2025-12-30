import 'package:flutter/material.dart';
import 'dart:math';

class QuizScreen extends StatefulWidget {
  final String levelName;
  final String operation;
  final VoidCallback onStepCompleted;

  QuizScreen({
    required this.levelName,
    required this.operation,
    required this.onStepCompleted,
  });

  @override
  _QuizScreenState createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  int currentQuestion = 0;
  int score = 0;
  late List<Question> questions;

  @override
  void initState() {
    super.initState();
    questions = generateQuestions(widget.operation);
  }

  List<Question> generateQuestions(String operation) {
    final rand = Random();
    List<Question> generated = [];
    for (int i = 0; i < 3; i++) {
      int a = rand.nextInt(10) + 1;
      int b = rand.nextInt(10) + 1;
      int answer;
      String opSymbol;

      switch (operation) {
        case 'addition':
          answer = a + b;
          opSymbol = '+';
          break;
        case 'soustraction':
          answer = a - b;
          opSymbol = '-';
          break;
        case 'multiplication':
          answer = a * b;
          opSymbol = '×';
          break;
        case 'division':
          b = rand.nextInt(9) + 1;
          a = b * (rand.nextInt(5) + 1);
          answer = a ~/ b;
          opSymbol = '÷';
          break;
        default:
          answer = a + b;
          opSymbol = '+';
      }

      List<int> choices = [
        answer,
        answer + rand.nextInt(3) + 1,
        answer - (rand.nextInt(3) + 1),
        answer + (rand.nextInt(5) + 2),
      ]..shuffle();

      generated.add(Question(
        text: '$a $opSymbol $b = ?',
        correctAnswer: answer,
        choices: choices,
      ));
    }
    return generated;
  }

  void checkAnswer(int selected) {
    if (selected == questions[currentQuestion].correctAnswer) {
      score++;
    }

    if (currentQuestion < 2) {
      setState(() {
        currentQuestion++;
      });
    } else {
      if (score == 3) {
        widget.onStepCompleted();  // Valide step seulement si score max
      }
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (_) => AlertDialog(
          title: Text('Quiz terminé !'),
          content: Text(
            'Score : $score / 3\n' +
                (score == 3 ? 'Bravo ! Step validé.' : 'Step non validé, recommence.'),
          ),
          actions: [
            TextButton(
              child: Text('Retour'),
              onPressed: () => Navigator.popUntil(context, (route) => route.isFirst),
            ),
          ],
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final question = questions[currentQuestion];
    return Scaffold(
      backgroundColor: Colors.grey[900],
      appBar: AppBar(
        title: Text('Quiz - ${widget.levelName}'),
        backgroundColor: Colors.black,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Question ${currentQuestion + 1} / 3',
              style: TextStyle(color: Colors.white70, fontSize: 20),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 30),
            Text(
              question.text,
              style: TextStyle(color: Colors.white, fontSize: 28),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 30),
            ...question.choices.map(
                  (choice) => Padding(
                padding: const EdgeInsets.symmetric(vertical: 8.0),
                child: ElevatedButton(
                  onPressed: () => checkAnswer(choice),
                  child: Text('$choice', style: TextStyle(fontSize: 24)),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class Question {
  final String text;
  final int correctAnswer;
  final List<int> choices;

  Question({
    required this.text,
    required this.correctAnswer,
    required this.choices,
  });
}
