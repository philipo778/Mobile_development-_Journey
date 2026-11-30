import 'package:flutter/material.dart';
import 'package:widgets/screens/student_details_screen.dart';

class StudentListScreen extends StatelessWidget {
  const StudentListScreen({super.key});

  final List<Map<String, dynamic>> students = const [
    {'id': 1, 'name': 'John', 'course': 'Software Engineering'},
    {'id': 2, 'name': 'Mary', 'course': 'Computer Science'},
    {'id': 3, 'name': 'Peter', 'course': 'Information Technology'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Students'),
      ),
      body: ListView.builder(
        itemCount: students.length,
        itemBuilder: (context, index) {
          final student = students[index];

          return ListTile(
            title: Text(student['name']),
            subtitle: Text(student['course']),
            trailing: const Icon(Icons.arrow_forward_ios),

            onTap: (){
              Navigator.pushNamed(
                context,
                '/detail_screen',
                    arguments: student

              );
            },
          );
        },
      ),
    );
  }
}