import 'package:flutter/material.dart';

class DragDropGame extends StatefulWidget {
  const DragDropGame({super.key});

  @override
  State<DragDropGame> createState() => _DragDropGameState();
}

class _DragDropGameState extends State<DragDropGame> {
  final Map<Color, bool> score = {
    Colors.red: false,
    Colors.green: false,
    Colors.blue: false,
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Drag & Drop Game")),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
        
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: score.keys.map((color) {
              return Draggable<Color>(
                data: color,
                feedback: ball(color, 40),
                childWhenDragging: ball(color.withOpacity(0.3), 40),
                child: ball(color, 40),
              );
            }).toList(),
          ),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: score.keys.map((color) {
              return DragTarget<Color>(
                onAccept: (receivedColor) {
                  setState(() {
                    if (receivedColor == color) {
                      score[color] = true;
                    }
                  });
                },
                onWillAccept: (receivedColor) =>
                    receivedColor == color, // Only accept matching color
                builder: (context, candidateData, rejectedData) {
                  return Container(
                    height: 80,
                    width: 80,
                    decoration: BoxDecoration(
                      color: score[color]!
                          ? color.withOpacity(0.7)
                          : Colors.grey.shade200,
                      border: Border.all(color: color, width: 3),
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Center(
                      child: score[color]!
                          ? const Icon(Icons.check, color: Colors.white, size: 30)
                          : null,
                    ),
                  );
                },
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  Widget ball(Color color, double size) {
    return Container(
      height: size,
      width: size,
      decoration:
          BoxDecoration(color: color, shape: BoxShape.circle, boxShadow: [
        BoxShadow(color: color.withOpacity(0.5), blurRadius: 8, spreadRadius: 2),
      ]),
    );
  }
}
