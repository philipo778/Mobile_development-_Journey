import 'package:flutter/material.dart';
import 'package:widgets/screens/profile_screen.dart';
import 'package:widgets/screens/student_details_screen.dart';
import 'package:widgets/screens/student_list_screen.dart';
import 'package:widgets/widgets/align_widget.dart';
import 'package:widgets/widgets/simple_profile.dart';
import 'package:widgets/widgets/task.dart';
import 'package:widgets/widgets/ui.dart';

void main() {
  runApp(const MyApp());
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: '/Student_screen',
      routes: {
        '/home': (context) => const ProfileScreen(),
        '/profile': (context) => const SimpleProfileCard(),
        '/task': (context) => const UiWidgets(),
        '/Student_screen': (context) => StudentListScreen(),
        '/detail_screen': (context) => StudentDetailsScreen(student: student,)

      },



    );
  }
}
