import 'package:flutter/material.dart';
import 'program_details_screen.dart';
import 'enrolled_courses_screen.dart';

class ProgramListingScreen extends StatelessWidget {
  const ProgramListingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> programs = [
      {'title': 'Python Beginner Course', 'instructor': 'Patricia Lopez'},
      {
        'title': 'Flutter + Dart Intermediate Course',
        'instructor': 'Charles Gonzalez',
      },
      {'title': 'Java Advanced Course', 'instructor': 'Jennifer Wilson'},
      {'title': 'Data Science with R', 'instructor': 'Daniel Anderson'},
      {
        'title': 'Web Development with JavaScript',
        'instructor': 'Elizabeth Thomas',
      },
      {'title': 'Machine Learning Basics', 'instructor': 'Matthew Taylor'},
      {'title': 'Cybersecurity Fundamentals', 'instructor': 'Susan Moore'},
      {'title': 'Cloud Computing with AWS', 'instructor': 'Anthony Jackson'},
      {
        'title': 'Mobile App Development with React',
        'instructor': 'Sarah Miller',
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Program Listing'),
        backgroundColor: const Color(0xFF3B82F6),
        actions: [
          IconButton(
            icon: const Icon(Icons.bookmark),
            tooltip: 'My Enrolled Courses',
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const EnrolledCoursesScreen(),
                ),
              );
            },
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: programs.length,
        padding: const EdgeInsets.all(8),
        itemBuilder: (context, index) {
          final program = programs[index];
          return Card(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 4),
            elevation: 3,
            child: ListTile(
              title: Text(
                program['title']!,
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
              subtitle: Text(program['instructor']!),
              trailing: const Icon(Icons.arrow_forward_ios, color: Colors.grey),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ProgramDetailsScreen(
                      title: program['title']!,
                      instructor: program['instructor']!,
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
