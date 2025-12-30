import 'package:flutter/material.dart';
import 'quiz_screen.dart';

class Level {
  final String name;
  final Color color;
  bool unlocked;
  int stepsCompleted;

  Level({
    required this.name,
    required this.color,
    this.unlocked = false,
    this.stepsCompleted = 0,
  });
}

class LevelSelectionScreen extends StatefulWidget {
  final String operationType;

  const LevelSelectionScreen({required this.operationType});

  @override
  _LevelSelectionScreenState createState() => _LevelSelectionScreenState();
}

class _LevelSelectionScreenState extends State<LevelSelectionScreen> {
  late List<Level> levels;

  @override
  void initState() {
    super.initState();
    levels = [
      Level(name: 'Fer', color: Colors.grey, unlocked: true),
      Level(name: 'Cuivre', color: Colors.orange),
      Level(name: 'Bronze', color: Colors.brown),
      Level(name: 'Argent', color: Colors.blueGrey),
      Level(name: 'Or', color: Colors.amber),
      Level(name: 'Platine', color: Colors.cyan),
      Level(name: 'Diamant', color: Colors.lightBlue),
      Level(name: 'Adamantite', color: Colors.deepPurple),
      Level(name: 'Légendaire', color: Colors.deepOrange),
      Level(name: 'Mythique', color: Colors.pink),
      Level(name: 'Divin', color: Colors.white),
    ];
  }

  void completeStep(int levelIndex) {
    setState(() {
      levels[levelIndex].stepsCompleted++;

      if (levels[levelIndex].stepsCompleted >= 3 &&
          levelIndex < levels.length - 1) {
        levels[levelIndex + 1].unlocked = true;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Niveaux - ${widget.operationType}'),
      ),
      body: ListView.builder(
        padding: EdgeInsets.all(16),
        itemCount: levels.length,
        itemBuilder: (context, index) {
          final level = levels[index];
          return Card(
            color: level.color.withOpacity(0.2),
            margin: EdgeInsets.symmetric(vertical: 8),
            child: ListTile(
              leading: Icon(
                level.unlocked ? Icons.lock_open : Icons.lock,
                color: level.unlocked ? level.color : Colors.grey,
              ),
              title: Text(
                level.name,
                style: TextStyle(
                  color: level.unlocked ? Colors.white : Colors.grey,
                  fontSize: 18,
                ),
              ),
              subtitle: LinearProgressIndicator(
                value: level.stepsCompleted / 3,
                backgroundColor: Colors.grey[800],
                valueColor: AlwaysStoppedAnimation<Color>(level.color),
              ),
              trailing: Text(
                '${level.stepsCompleted}/3',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                ),
              ),
              onTap: level.unlocked
                  ? () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => QuizScreen(
                      levelName: level.name,
                      operation: widget.operationType.toLowerCase(),
                      onQuizCompleted: (success) {
                        if (success) {
                          completeStep(index);
                        }
                      },
                    ),
                  ),
                );
              }
                  : null,
            ),
          );
        },
      ),
    );
  }
}