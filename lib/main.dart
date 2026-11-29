import 'package:flutter/material.dart';
import 'package:widgets/widgets/align_widget.dart';
import 'package:widgets/widgets/simple_profile.dart';
import 'package:widgets/widgets/task2.dart';

void main() {
  runApp(const MyApp());
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: StackWidgets(),



    );
  }
}
