import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

class ProgramDetailsScreen extends StatelessWidget {
  final String title;
  final String instructor;

  const ProgramDetailsScreen({
    super.key,
    required this.title,
    required this.instructor,
  });

  Future<void> enrollCourse(BuildContext context) async {
    final prefs = await SharedPreferences.getInstance();
    List<String> enrolledCourses = prefs.getStringList('enrolledCourses') ?? [];

    Map<String, String> newCourse = {'title': title, 'instructor': instructor};

    // Convert map to JSON string and store
    enrolledCourses.add(jsonEncode(newCourse));
    await prefs.setStringList('enrolledCourses', enrolledCourses);

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('You have successfully enrolled!'),
        backgroundColor: Colors.green,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(title),
        backgroundColor: const Color(0xFF3B82F6),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              'Instructor: $instructor',
              style: const TextStyle(fontSize: 18, color: Colors.grey),
            ),
            const SizedBox(height: 20),
            const Text(
              'Course Description',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 8),
            const Text(
              'Learn step-by-step through hands-on examples and exercises. '
              'This course helps you develop real-world skills that make you job ready.',
              style: TextStyle(fontSize: 16, height: 1.4),
            ),
            const Spacer(),
            Center(
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF3B82F6),
                  padding: const EdgeInsets.symmetric(
                    vertical: 14,
                    horizontal: 50,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                icon: const Icon(Icons.school, color: Colors.white),
                label: const Text(
                  'Enroll Now',
                  style: TextStyle(fontSize: 18, color: Colors.white),
                ),
                onPressed: () => enrollCourse(context),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
