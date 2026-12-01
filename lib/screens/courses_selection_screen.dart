import 'package:flutter/material.dart';

class CourseSelectionScreen extends StatelessWidget {
  const CourseSelectionScreen({super.key});

  final List<String> courses = const [
    'Software Engineering',
    'Computer Science',
    'Information Technology',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Select Course')),
      body: ListView.builder(
        itemCount: courses.length,
        itemBuilder: (context, index) {
          final course = courses[index];

          return ListTile(
            title: Text(course),
            trailing: const Icon(Icons.arrow_forward),
            onTap: () {
              Navigator.pop(context, course);
            },
          );
        },
      ),
    );
  }
}