import 'package:flutter/material.dart';
import 'quiz_screen.dart';

class Level {
  final String name;
  final Color color;
  IconData icon;
  bool unlocked;
  int stepCompleted;

  Level({
    required this.name,
    required this.color,
    required this.icon,
    this.unlocked = false,
    this.stepCompleted = 0,
  });
}

class LevelSelectionScreen extends StatefulWidget {
  final String operation;

  LevelSelectionScreen({required this.operation});

  @override
  _LevelSelectionScreenState createState() => _LevelSelectionScreenState();
}

class _LevelSelectionScreenState extends State<LevelSelectionScreen> {
  late List<Level> levels;

  @override
  void initState() {
    super.initState();
    levels = [
      Level(name: 'Fer', color: Colors.grey, icon: Icons.lock_open, unlocked: true),
      Level(name: 'Cuivre', color: Colors.orange, icon: Icons.lock),
      Level(name: 'Bronze', color: Colors.brown, icon: Icons.lock),
      Level(name: 'Argent', color: Colors.blueGrey, icon: Icons.lock),
      Level(name: 'Or', color: Colors.amber, icon: Icons.lock),
      Level(name: 'Platine', color: Colors.cyan, icon: Icons.lock),
      Level(name: 'Diamant', color: Colors.lightBlueAccent, icon: Icons.lock),
      Level(name: 'Adamantite', color: Colors.deepPurple, icon: Icons.lock),
      Level(name: 'Légende', color: Colors.deepOrangeAccent, icon: Icons.lock),
      Level(name: 'Mythique', color: Colors.pinkAccent, icon: Icons.lock),
      Level(name: 'Divin', color: Colors.white, icon: Icons.lock),
    ];
  }

  void incrementStep(int index) {
    setState(() {
      if (levels[index].stepCompleted < 3) {
        levels[index].stepCompleted++;
        if (levels[index].stepCompleted == 3 && index + 1 < levels.length) {
          levels[index + 1].unlocked = true;
          levels[index + 1].icon = Icons.lock_open;
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[900],
      appBar: AppBar(
        title: Text('Niveaux - ${widget.operation.toUpperCase()}'),
        backgroundColor: Colors.black,
      ),
      body: ListView.builder(
        itemCount: levels.length,
        itemBuilder: (context, index) {
          final level = levels[index];
          return Card(
            color: level.color.withOpacity(0.2),
            margin: EdgeInsets.symmetric(vertical: 8, horizontal: 16),
            child: ListTile(
              leading: Icon(
                level.icon,
                color: level.unlocked ? level.color : Colors.grey,
              ),
              title: Text(
                level.name,
                style: TextStyle(
                  fontSize: 20,
                  color: level.unlocked ? Colors.white : Colors.grey,
                ),
              ),
              subtitle: LinearProgressIndicator(
                value: level.stepCompleted / 3,
                backgroundColor: Colors.white10,
                valueColor: AlwaysStoppedAnimation<Color>(level.color),
              ),
              trailing: ElevatedButton(
                onPressed: level.unlocked
                    ? () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => QuizScreen(
                        levelName: level.name,
                        operation: widget.operation,
                        onStepCompleted: () {
                          incrementStep(index);
                        },
                      ),
                    ),
                  );
                }
                    : null,
                style: ElevatedButton.styleFrom(
                  backgroundColor: level.unlocked ? level.color : Colors.grey,
                ),
                child: Text(
                  "Step ${level.stepCompleted}/3",
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
