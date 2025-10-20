import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

class EnrolledCoursesScreen extends StatefulWidget {
  const EnrolledCoursesScreen({super.key});

  @override
  State<EnrolledCoursesScreen> createState() => _EnrolledCoursesScreenState();
}

class _EnrolledCoursesScreenState extends State<EnrolledCoursesScreen> {
  List<Map<String, String>> enrolledCourses = [];

  @override
  void initState() {
    super.initState();
    loadEnrolledCourses();
  }

  Future<void> loadEnrolledCourses() async {
    final prefs = await SharedPreferences.getInstance();
    List<String> storedCourses = prefs.getStringList('enrolledCourses') ?? [];
    setState(() {
      enrolledCourses = storedCourses
          .map((e) => Map<String, String>.from(jsonDecode(e)))
          .toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Enrolled Courses'),
        backgroundColor: const Color(0xFF3B82F6),
      ),
      body: enrolledCourses.isEmpty
          ? const Center(
              child: Text(
                'You haven’t enrolled in any course yet.',
                style: TextStyle(fontSize: 18, color: Colors.grey),
              ),
            )
          : ListView.builder(
              itemCount: enrolledCourses.length,
              padding: const EdgeInsets.all(8),
              itemBuilder: (context, index) {
                final course = enrolledCourses[index];
                return Card(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  margin: const EdgeInsets.symmetric(
                    vertical: 6,
                    horizontal: 4,
                  ),
                  elevation: 3,
                  child: ListTile(
                    title: Text(course['title']!),
                    subtitle: Text(course['instructor']!),
                    leading: const Icon(
                      Icons.check_circle,
                      color: Colors.green,
                    ),
                  ),
                );
              },
            ),
    );
  }
}
