import 'package:flutter/material.dart';
import 'dart:math';
import 'dart:async';

void main() {
  runApp(MathLearningApp());
}

class MathLearningApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Calcul Mental',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        fontFamily: 'Roboto',
      ),
      home: HomeScreen(),
    );
  }
}

enum Operation { addition, subtraction, multiplication, division }

enum Level {
  fer, cuivre, bronze, argent, or, platine, diamant, adamantite, legende, mythique, divin
}

class GameData {
  static Map<Level, List<bool>> progress = {
    for (Level level in Level.values) level: [false, false, false]
  };

  static Operation? selectedOperation;

  static void resetProgress() {
    progress = {
      for (Level level in Level.values) level: [false, false, false]
    };
  }
}

class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue[100],
      appBar: AppBar(
        title: Text('🧮 Calcul Mental', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
        backgroundColor: Colors.indigo[700],
        elevation: 8,
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Colors.blue[100]!, Colors.purple[100]!],
          ),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.calculate, size: 80, color: Colors.indigo[700]),
              SizedBox(height: 20),
              Text(
                'Choisissez votre opération',
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.indigo[800]),
              ),
              SizedBox(height: 40),
              ...Operation.values.map((op) => Padding(
                padding: EdgeInsets.symmetric(vertical: 8, horizontal: 40),
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: _getOperationColor(op),
                    foregroundColor: Colors.white,
                    padding: EdgeInsets.symmetric(vertical: 16, horizontal: 32),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                    elevation: 5,
                  ),
                  onPressed: () {
                    GameData.selectedOperation = op;
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => LevelScreen()),
                    );
                  },
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(_getOperationIcon(op), size: 24),
                      SizedBox(width: 12),
                      Text(_getOperationName(op), style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600)),
                    ],
                  ),
                ),
              )).toList(),
              SizedBox(height: 40),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red[600],
                  foregroundColor: Colors.white,
                  padding: EdgeInsets.symmetric(vertical: 12, horizontal: 24),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                ),
                onPressed: () {
                  showDialog(
                    context: context,
                    builder: (context) => AlertDialog(
                      title: Text('Réinitialiser les progrès'),
                      content: Text('Êtes-vous sûr de vouloir effacer tous vos progrès ?'),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.pop(context),
                          child: Text('Annuler'),
                        ),
                        TextButton(
                          onPressed: () {
                            GameData.resetProgress();
                            Navigator.pop(context);
                            setState(() {});
                          },
                          child: Text('Confirmer', style: TextStyle(color: Colors.red)),
                        ),
                      ],
                    ),
                  );
                },
                child: Text('🔄 Réinitialiser les progrès'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Color _getOperationColor(Operation op) {
    switch (op) {
      case Operation.addition: return Colors.green[600]!;
      case Operation.subtraction: return Colors.orange[600]!;
      case Operation.multiplication: return Colors.blue[600]!;
      case Operation.division: return Colors.purple[600]!;
    }
  }

  IconData _getOperationIcon(Operation op) {
    switch (op) {
      case Operation.addition: return Icons.add;
      case Operation.subtraction: return Icons.remove;
      case Operation.multiplication: return Icons.close;
      case Operation.division: return Icons.percent;
    }
  }

  String _getOperationName(Operation op) {
    switch (op) {
      case Operation.addition: return 'Addition';
      case Operation.subtraction: return 'Soustraction';
      case Operation.multiplication: return 'Multiplication';
      case Operation.division: return 'Division';
    }
  }
}

class LevelScreen extends StatefulWidget {
  @override
  _LevelScreenState createState() => _LevelScreenState();
}

class _LevelScreenState extends State<LevelScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Niveaux - ${_getOperationName(GameData.selectedOperation!)}'),
        backgroundColor: Colors.indigo[700],
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Colors.blue[50]!, Colors.purple[50]!],
          ),
        ),
        child: ListView.builder(
          padding: EdgeInsets.all(16),
          itemCount: Level.values.length,
          itemBuilder: (context, index) {
            Level level = Level.values[index];
            bool isUnlocked = _isLevelUnlocked(level);
            List<bool> stepProgress = GameData.progress[level]!;

            return Card(
              elevation: 5,
              margin: EdgeInsets.symmetric(vertical: 8),
              child: ListTile(
                leading: CircleAvatar(
                  backgroundColor: _getLevelColor(level),
                  child: Icon(_getLevelIcon(level), color: Colors.white),
                ),
                title: Text(
                  _getLevelName(level),
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: isUnlocked ? Colors.black : Colors.grey,
                  ),
                ),
                subtitle: Row(
                  children: [
                    for (int i = 0; i < 3; i++)
                      Padding(
                        padding: EdgeInsets.only(right: 4),
                        child: Icon(
                          stepProgress[i] ? Icons.star : Icons.star_border,
                          color: stepProgress[i] ? Colors.amber : Colors.grey,
                          size: 20,
                        ),
                      ),
                  ],
                ),
                trailing: Icon(
                  isUnlocked ? Icons.arrow_forward_ios : Icons.lock,
                  color: isUnlocked ? Colors.green : Colors.grey,
                ),
                onTap: isUnlocked ? () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => StepScreen(level: level),
                    ),
                  ).then((_) => setState(() {}));
                } : null,
              ),
            );
          },
        ),
      ),
    );
  }

  bool _isLevelUnlocked(Level level) {
    if (level == Level.fer) return true;

    int currentIndex = Level.values.indexOf(level);
    Level previousLevel = Level.values[currentIndex - 1];
    List<bool> previousProgress = GameData.progress[previousLevel]!;

    return previousProgress.every((step) => step);
  }

  Color _getLevelColor(Level level) {
    switch (level) {
      case Level.fer: return Colors.grey[600]!;
      case Level.cuivre: return Colors.brown[400]!;
      case Level.bronze: return Colors.brown[700]!;
      case Level.argent: return Colors.grey[400]!;
      case Level.or: return Colors.amber[600]!;
      case Level.platine: return Colors.blueGrey[400]!;
      case Level.diamant: return Colors.cyan[400]!;
      case Level.adamantite: return Colors.indigo[600]!;
      case Level.legende: return Colors.purple[600]!;
      case Level.mythique: return Colors.pink[600]!;
      case Level.divin: return Colors.deepPurple[600]!;
    }
  }

  IconData _getLevelIcon(Level level) {
    switch (level) {
      case Level.fer: return Icons.hardware;
      case Level.cuivre: return Icons.hardware;
      case Level.bronze: return Icons.emoji_events;
      case Level.argent: return Icons.star;
      case Level.or: return Icons.star;
      case Level.platine: return Icons.diamond;
      case Level.diamant: return Icons.diamond;
      case Level.adamantite: return Icons.shield;
      case Level.legende: return Icons.military_tech;
      case Level.mythique: return Icons.auto_awesome;
      case Level.divin: return Icons.auto_awesome;
    }
  }

  String _getLevelName(Level level) {
    return level.name.toUpperCase();
  }

  String _getOperationName(Operation op) {
    switch (op) {
      case Operation.addition: return 'Addition';
      case Operation.subtraction: return 'Soustraction';
      case Operation.multiplication: return 'Multiplication';
      case Operation.division: return 'Division';
    }
  }
}

class StepScreen extends StatefulWidget {
  final Level level;

  StepScreen({required this.level});

  @override
  _StepScreenState createState() => _StepScreenState();
}

class _StepScreenState extends State<StepScreen> {
  @override
  Widget build(BuildContext context) {
    List<bool> stepProgress = GameData.progress[widget.level]!;

    return Scaffold(
      appBar: AppBar(
        title: Text('${widget.level.name.toUpperCase()} - Étapes'),
        backgroundColor: Colors.indigo[700],
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Colors.blue[50]!, Colors.purple[50]!],
          ),
        ),
        child: ListView.builder(
          padding: EdgeInsets.all(16),
          itemCount: 3,
          itemBuilder: (context, stepIndex) {
            bool isCompleted = stepProgress[stepIndex];
            bool isUnlocked = stepIndex == 0 || stepProgress[stepIndex - 1];

            return Card(
              elevation: 5,
              margin: EdgeInsets.symmetric(vertical: 8),
              child: ListTile(
                leading: CircleAvatar(
                  backgroundColor: isCompleted ? Colors.green : (isUnlocked ? Colors.blue : Colors.grey),
                  child: Text('${stepIndex + 1}', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                ),
                title: Text(
                  'Étape ${stepIndex + 1}',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: isUnlocked ? Colors.black : Colors.grey,
                  ),
                ),
                subtitle: Text(
                  isCompleted ? 'Terminé ✓' : (isUnlocked ? 'Disponible' : 'Verrouillé'),
                  style: TextStyle(
                    color: isCompleted ? Colors.green : (isUnlocked ? Colors.blue : Colors.grey),
                  ),
                ),
                trailing: Icon(
                  isCompleted ? Icons.check_circle : (isUnlocked ? Icons.play_arrow : Icons.lock),
                  color: isCompleted ? Colors.green : (isUnlocked ? Colors.blue : Colors.grey),
                ),
                onTap: isUnlocked ? () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => GameScreen(level: widget.level, step: stepIndex),
                    ),
                  ).then((_) => setState(() {}));
                } : null,
              ),
            );
          },
        ),
      ),
    );
  }
}

class GameScreen extends StatefulWidget {
  final Level level;
  final int step;

  GameScreen({required this.level, required this.step});

  @override
  _GameScreenState createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  late List<Question> questions;
  int currentQuestionIndex = 0;
  int correctAnswers = 0;
  Timer? timer;
  int timeLeft = 0;
  bool isAnswering = false;
  TextEditingController answerController = TextEditingController();
  String? selectedAnswer;

  @override
  void initState() {
    super.initState();
    generateQuestions();
    if (_hasTimer()) {
      startTimer();
    }
  }

  @override
  void dispose() {
    timer?.cancel();
    answerController.dispose();
    super.dispose();
  }

  void generateQuestions() {
    questions = [];
    int questionCount = _getQuestionCount();

    for (int i = 0; i < questionCount; i++) {
      questions.add(_generateQuestion());
    }
  }

  int _getQuestionCount() {
    if (widget.level.index < Level.or.index) return 1;
    if (widget.level.index < Level.diamant.index) return 2;
    return 3;
  }

  Question _generateQuestion() {
    Random random = Random();
    int maxDigits = _getMaxDigits();
    bool isQCM = _isQCM();
    bool hasPriorityOps = widget.level.index >= Level.diamant.index;

    if (hasPriorityOps && random.nextBool()) {
      return _generatePriorityQuestion(isQCM);
    }

    int a, b, result;
    String expression;

    switch (GameData.selectedOperation!) {
      case Operation.addition:
        a = _generateNumber(maxDigits, random);
        b = _generateNumber(maxDigits, random);
        result = a + b;
        expression = '$a + $b';
        break;
      case Operation.subtraction:
        a = _generateNumber(maxDigits, random);
        b = _generateNumber(maxDigits, random);
        if (a < b) {
          int temp = a;
          a = b;
          b = temp;
        }
        result = a - b;
        expression = '$a - $b';
        break;
      case Operation.multiplication:
        a = _generateNumber(maxDigits, random);
        b = _generateNumber(maxDigits, random);
        result = a * b;
        expression = '$a × $b';
        break;
      case Operation.division:
        b = _generateNumber(maxDigits, random);
        if (b == 0) b = 1;
        result = _generateNumber(maxDigits, random);
        a = result * b;
        expression = '$a ÷ $b';
        break;
    }

    if (isQCM) {
      List<int> options = [result];
      while (options.length < 4) {
        int wrongAnswer = result + random.nextInt(20) - 10;
        if (wrongAnswer != result && !options.contains(wrongAnswer) && wrongAnswer >= 0) {
          options.add(wrongAnswer);
        }
      }
      options.shuffle();
      return Question(expression: expression, correctAnswer: result, options: options);
    }

    return Question(expression: expression, correctAnswer: result);
  }

  Question _generatePriorityQuestion(bool isQCM) {
    Random random = Random();

    // Ex: 3 + 2 × 4 = 11
    int a = random.nextInt(9) + 1;
    int b = random.nextInt(9) + 1;
    int c = random.nextInt(9) + 1;

    int result = a + (b * c);
    String expression = '$a + $b × $c';

    if (isQCM) {
      List<int> options = [result];
      options.add((a + b) * c); // Mauvaise réponse commune
      while (options.length < 4) {
        int wrongAnswer = result + random.nextInt(10) - 5;
        if (!options.contains(wrongAnswer) && wrongAnswer >= 0) {
          options.add(wrongAnswer);
        }
      }
      options.shuffle();
      return Question(expression: expression, correctAnswer: result, options: options);
    }

    return Question(expression: expression, correctAnswer: result);
  }

  int _generateNumber(int maxDigits, Random random) {
    int min = maxDigits == 1 ? 0 : pow(10, maxDigits - 1).toInt();
    int max = pow(10, maxDigits).toInt() - 1;
    return min + random.nextInt(max - min + 1);
  }

  int _getMaxDigits() {
    switch (widget.level) {
      case Level.fer: return 1;
      case Level.cuivre: return 2;
      case Level.bronze: return 3;
      default: return 3;
    }
  }

  bool _isQCM() {
    return widget.level.index < Level.argent.index;
  }

  bool _hasTimer() {
    return widget.level.index >= Level.or.index;
  }

  int _getTimeLimit() {
    switch (widget.level) {
      case Level.or:
      case Level.platine: return 30;
      case Level.diamant:
      case Level.adamantite: return 20;
      default: return 15;
    }
  }

  void startTimer() {
    timeLeft = _getTimeLimit();
    timer = Timer.periodic(Duration(seconds: 1), (timer) {
      if (timeLeft > 0) {
        setState(() {
          timeLeft--;
        });
      } else {
        timer.cancel();
        _handleTimeout();
      }
    });
  }

  void _handleTimeout() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        title: Text('⏰ Temps écoulé !'),
        content: Text('Vous n\'avez pas répondu à temps.'),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.pop(context);
            },
            child: Text('Recommencer'),
          ),
        ],
      ),
    );
  }

  void _submitAnswer() {
    if (isAnswering) return;

    setState(() {
      isAnswering = true;
    });

    timer?.cancel();

    int userAnswer;
    if (_isQCM()) {
      userAnswer = int.parse(selectedAnswer ?? '0');
    } else {
      userAnswer = int.tryParse(answerController.text) ?? -1;
    }

    bool isCorrect = userAnswer == questions[currentQuestionIndex].correctAnswer;

    if (isCorrect) {
      correctAnswers++;
    }

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        title: Text(isCorrect ? '✅ Correct !' : '❌ Incorrect'),
        content: Text(
          isCorrect
              ? 'Bonne réponse !'
              : 'La bonne réponse était ${questions[currentQuestionIndex].correctAnswer}',
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              _nextQuestion();
            },
            child: Text('Continuer'),
          ),
        ],
      ),
    );
  }

  void _nextQuestion() {
    if (currentQuestionIndex < questions.length - 1) {
      setState(() {
        currentQuestionIndex++;
        selectedAnswer = null;
        answerController.clear();
        isAnswering = false;
      });
      if (_hasTimer()) {
        startTimer();
      }
    } else {
      _showResults();
    }
  }

  void _showResults() {
    bool passed = correctAnswers == questions.length;

    if (passed) {
      GameData.progress[widget.level]![widget.step] = true;
    }

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        title: Text(passed ? '🎉 Félicitations !' : '💪 Continuez vos efforts !'),
        content: Text(
          passed
              ? 'Vous avez réussi cette étape avec ${correctAnswers}/${questions.length} bonnes réponses !'
              : 'Vous avez ${correctAnswers}/${questions.length} bonnes réponses. Il faut 100% pour valider.',
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.pop(context);
            },
            child: Text(passed ? 'Continuer' : 'Recommencer'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    Question currentQuestion = questions[currentQuestionIndex];

    return Scaffold(
      appBar: AppBar(
        title: Text('${widget.level.name.toUpperCase()} - Étape ${widget.step + 1}'),
        backgroundColor: Colors.indigo[700],
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Colors.blue[50]!, Colors.purple[50]!],
          ),
        ),
        child: Padding(
          padding: EdgeInsets.all(16),
          child: Column(
            children: [
              if (_hasTimer())
                Container(
                  padding: EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: timeLeft > 10 ? Colors.green[100] : Colors.red[100],
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.timer, color: timeLeft > 10 ? Colors.green : Colors.red),
                      SizedBox(width: 8),
                      Text(
                        'Temps restant: ${timeLeft}s',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: timeLeft > 10 ? Colors.green[800] : Colors.red[800],
                        ),
                      ),
                    ],
                  ),
                ),
              SizedBox(height: 20),
              Text(
                'Question ${currentQuestionIndex + 1}/${questions.length}',
                style: TextStyle(fontSize: 16, color: Colors.grey[600]),
              ),
              SizedBox(height: 20),
              Container(
                padding: EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(15),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.3),
                      spreadRadius: 2,
                      blurRadius: 5,
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    Text(
                      currentQuestion.expression,
                      style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
                    ),
                    SizedBox(height: 20),
                    if (_isQCM())
                      ...currentQuestion.options!.map((option) => Padding(
                        padding: EdgeInsets.symmetric(vertical: 4),
                        child: SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: selectedAnswer == option.toString() ? Colors.blue : Colors.grey[200],
                              foregroundColor: selectedAnswer == option.toString() ? Colors.white : Colors.black,
                              padding: EdgeInsets.symmetric(vertical: 16),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                            ),
                            onPressed: isAnswering ? null : () {
                              setState(() {
                                selectedAnswer = option.toString();
                              });
                            },
                            child: Text(option.toString(), style: TextStyle(fontSize: 18)),
                          ),
                        ),
                      )).toList()
                    else
                      TextField(
                        controller: answerController,
                        keyboardType: TextInputType.number,
                        style: TextStyle(fontSize: 24),
                        textAlign: TextAlign.center,
                        decoration: InputDecoration(
                          hintText: 'Votre réponse',
                          border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                          contentPadding: EdgeInsets.symmetric(vertical: 16),
                        ),
                        enabled: !isAnswering,
                        onChanged: (value) {
                          setState(() {
                            // Déclenche un rebuild pour mettre à jour l'état du bouton
                          });
                        },
                      ),
                  ],
                ),
              ),
              SizedBox(height: 30),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green[600],
                    foregroundColor: Colors.white,
                    padding: EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                    elevation: 5,
                  ),
                  onPressed: (_canSubmit() && !isAnswering) ? _submitAnswer : null,
                  child: Text(
                    'Valider la réponse',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  bool _canSubmit() {
    if (_isQCM()) {
      return selectedAnswer != null && selectedAnswer!.isNotEmpty;
    } else {
      return answerController.text.trim().isNotEmpty;
    }
  }
}

class Question {
  final String expression;
  final int correctAnswer;
  final List<int>? options;

  Question({
    required this.expression,
    required this.correctAnswer,
    this.options,
  });
}