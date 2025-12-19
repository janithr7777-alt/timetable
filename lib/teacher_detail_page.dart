import 'package:flutter/material.dart';
import 'package:glassmorphism/glassmorphism.dart';
import 'package:myapp/models/teacher.dart';

class TeacherDetailPage extends StatelessWidget {
  final Teacher teacher;

  const TeacherDetailPage({super.key, required this.teacher});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.deepPurple,
      appBar: AppBar(
        title: Text(teacher.name, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        backgroundColor: Colors.deepPurple,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: GlassmorphicContainer(
          width: double.infinity,
          height: double.infinity,
          borderRadius: 16,
          blur: 10,
          border: 1,
          linearGradient: LinearGradient(colors: [Colors.white.withAlpha(20), Colors.white.withAlpha(13)]),
          borderGradient: LinearGradient(colors: [Colors.white.withAlpha(51), Colors.white.withAlpha(26)]),
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: CircleAvatar(
                    radius: 50,
                    backgroundImage: AssetImage(teacher.profileImage),
                  ),
                ),
                const SizedBox(height: 20),
                Center(
                  child: Text(teacher.name, style: const TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
                ),
                const SizedBox(height: 20),
                _buildDetailRow(Icons.subject, 'Subjects', teacher.subjects.join(', ')),
                const SizedBox(height: 16),
                _buildDetailRow(Icons.access_time, 'Availability', teacher.availability),
                const SizedBox(height: 16),
                _buildDetailRow(Icons.notes, 'Notes', teacher.notes),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildDetailRow(IconData icon, String title, String subtitle) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, color: Colors.white70, size: 24),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 4),
              Text(subtitle, style: const TextStyle(color: Colors.white70, fontSize: 16)),
            ],
          ),
        ),
      ],
    );
  }
}
