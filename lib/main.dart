import 'package:flutter/material.dart';
import 'package:widgets/screens/profile.dart';
import 'package:widgets/widgets/align_widget.dart';
import 'package:widgets/widgets/dashboard.dart';
import 'package:widgets/widgets/stack.dart';
import 'package:widgets/widgets/task.dart';
import 'package:widgets/widgets/task2.dart';
import  'screens/profile_screen.dart';

void main() {
  runApp(const MyApp());
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: AlignWidgets(),



    );
  }
}
