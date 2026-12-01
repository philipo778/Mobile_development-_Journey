
import 'package:flutter/material.dart';
import 'package:widgets/screens/student_details_screen.dart';
import 'courses_selection_screen.dart';

class StudentListScreen extends StatefulWidget {
  const StudentListScreen({super.key});

  @override
  State<StudentListScreen> createState() => _StudentListScreenState();
}

class _StudentListScreenState extends State<StudentListScreen> {

  final List<Map<String, dynamic>> students = const [
    {'id': 1, 'name': 'John', 'course': 'Software Engineering'},
    {'id': 2, 'name': 'Mary', 'course': 'Computer Science'},
    {'id': 3, 'name': 'Peter', 'course': 'Information Technology'},
  ];

  String? selectedCourse;

  Future<void> selectCourse() async {
    final course = await Navigator.push<String>(
      context,
      MaterialPageRoute(
        builder: (context) => const CourseSelectionScreen(),
      ),
    );

    if (!mounted) return;

    if (course != null) {
      setState(() {
        selectedCourse = course;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Students'),
        actions: [
          IconButton(
            onPressed: selectCourse,
            icon: const Icon(Icons.school),
          ),
        ],
      ),
      body: Column(
        children: [
          if (selectedCourse != null)
            Padding(
              padding: const EdgeInsets.all(16),
              child: Text('Selected course: $selectedCourse'),
            ),

          Expanded(
            child: ListView.builder(
              itemCount: students.length,
              itemBuilder: (context, index) {
                final student = students[index];

                return ListTile(
                  title: Text(student['name']),
                  subtitle: Text(student['course']),
                  trailing: const Icon(Icons.arrow_forward_ios),
                  onTap: () {
                    Navigator.pushNamed(
                      context,
                      '/detail_screen',
                      arguments: student,
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
