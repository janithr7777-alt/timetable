
import 'package:flutter/material.dart';
import 'package:glassmorphism/glassmorphism.dart';
import 'package:myapp/models/teacher.dart';
import 'teacher_detail_page.dart';

class TeachersPage extends StatelessWidget {
  const TeachersPage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Teacher> teachers = [
      Teacher(
        name: 'Prasanna Maheepala',
        subjects: ['Revision', 'Paper', 'Theory'],
        availability: 'Mon 8:00–14:00, Mon 14:30–17:30, Fri 8:00–14:00, Sun 13:00–16:30',
        notes: 'Lead teacher for core classes',
        profileImage: 'assets/images/teacher_placeholder.png',
      ),
      Teacher(
        name: 'Banuka Ekanayake',
        subjects: ['Revision', 'Theory'],
        availability: 'Tue 8:00–14:00, Sun 10:30–12:45',
        notes: 'Focus on exam prep classes',
        profileImage: 'assets/images/teacher_placeholder.png',
      ),
      Teacher(
        name: 'Ravindu Bandaranayake',
        subjects: ['Revision', 'Theory'],
        availability: 'Tue 10:00–14:00, Tue 20:00–22:00',
        notes: 'Specializes in evening theory',
        profileImage: 'assets/images/teacher_placeholder.png',
      ),
      Teacher(
        name: 'Manoj Solangaarachchi',
        subjects: ['Paper Class', 'Class 1 & 2'],
        availability: 'Wed 15:00–18:00, Wed 17:00–22:30, Sat 13:00–18:30',
        notes: 'Handles multiple classes',
        profileImage: 'assets/images/teacher_placeholder.png',
      ),
      Teacher(
        name: 'Darshana Ukuwela',
        subjects: ['Class'],
        availability: 'Thu 19:30–22:30',
        notes: 'Evening class only',
        profileImage: 'assets/images/teacher_placeholder.png',
      ),
      Teacher(
        name: 'Anuradha Perera',
        subjects: ['Class', 'Online Class'],
        availability: 'Sat 7:00–12:00, Sun 20:30–23:30',
        notes: 'Offers online and offline sessions',
        profileImage: 'assets/images/teacher_placeholder.png',
      ),
    ];

    return Scaffold(
      backgroundColor: Colors.deepPurple,
      appBar: AppBar(
        title: const Text('Teachers', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        backgroundColor: Colors.deepPurple,
        elevation: 0,
      ),
      body: ListView.builder(
        itemCount: teachers.length,
        itemBuilder: (context, index) {
          final teacher = teachers[index];
          return GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => TeacherDetailPage(teacher: teacher),
                ),
              );
            },
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
              child: GlassmorphicContainer(
                width: double.infinity,
                height: 120,
                borderRadius: 16,
                blur: 10,
                border: 1,
                linearGradient: LinearGradient(colors: [Colors.white.withAlpha(20), Colors.white.withAlpha(13)]),
                borderGradient: LinearGradient(colors: [Colors.white.withAlpha(51), Colors.white.withAlpha(26)]),
                child: Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Row(
                    children: [
                      CircleAvatar(
                        radius: 30,
                        backgroundImage: AssetImage(teacher.profileImage),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(teacher.name, style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                            const SizedBox(height: 4),
                            Text(teacher.subjects.join(', '), style: const TextStyle(color: Colors.white70, fontSize: 14)),
                          ],
                        ),
                      ),
                      const Icon(Icons.arrow_forward_ios, color: Colors.white),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
