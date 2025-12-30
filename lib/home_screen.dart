
import 'package:flutter/material.dart';
import 'level_selection_screen.dart';

class HomeScreen extends StatelessWidget {
  final List<Map<String, dynamic>> operations = [
    {'symbol': '+', 'color': Colors.green, 'name': 'Addition'},
    {'symbol': '-', 'color': Colors.red, 'name': 'Soustraction'},
    {'symbol': '×', 'color': Colors.orange, 'name': 'Multiplication'},
    {'symbol': '÷', 'color': Colors.blue, 'name': 'Division'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Choisis une opération'),
      ),
      body: Center(
        child: GridView.builder(
          padding: EdgeInsets.all(20),
          itemCount: operations.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 20,
            mainAxisSpacing: 20,
            childAspectRatio: 1.0,
          ),
          itemBuilder: (context, index) {
            final op = operations[index];
            return ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => LevelSelectionScreen(
                      operationType: op['name'],
                    ),
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: op['color'],
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                padding: EdgeInsets.all(20),
              ),
              child: Text(
                op['symbol'],
                style: TextStyle(
                  fontSize: 48,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}