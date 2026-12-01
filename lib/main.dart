import 'package:flutter/material.dart';
import 'package:widgets/screens/courses_selection_screen.dart';
import 'package:widgets/screens/home_screen.dart';
import 'package:widgets/screens/profile_screen.dart';
import 'package:widgets/screens/student_details_screen.dart';
import 'package:widgets/screens/student_list_screen.dart';
import 'package:widgets/services/user_service.dart';
import 'package:widgets/widgets/align_widget.dart';
import 'package:widgets/widgets/simple_profile.dart';
import 'package:widgets/widgets/task.dart';
import 'package:widgets/widgets/ui.dart';

void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  final userService = UserService();
  // await userService.fetchUsers();

  runApp(const MyApp());
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      initialRoute: '/home_screen',
      routes: {
        '/home_screen': (context) => const HomeScreen(),
        '/profile_screen': (context) => const ProfileScreen(),
        '/profile': (context) => const SimpleProfileCard(),
        '/task': (context) => const UiWidgets(),
        '/Student_screen': (context) => const StudentListScreen(),
        '/detail_screen': (context) => const StudentDetailsScreen(student: {},),
        '/course_selection_screeen': (context) => const CourseSelectionScreen()

      },



    );
  }
}
