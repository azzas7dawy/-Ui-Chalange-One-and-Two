import 'package:challanget_one_two/challange_one.dart';
import 'package:challanget_one_two/challange_two.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
       
      home: TaskManager(),
      //DragDropGame(),
    );
  }
}
