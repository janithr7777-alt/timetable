
import 'package:flutter/material.dart';
import 'package:glassmorphism/glassmorphism.dart';

class TeacherDetailPage extends StatelessWidget {
  final String teacherName;

  const TeacherDetailPage({super.key, required this.teacherName});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: Text(teacherName),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Center(
        child: GlassmorphicContainer(
          width: 300,
          height: 300,
          borderRadius: 20,
          blur: 15,
          border: 1,
          linearGradient: LinearGradient(
            colors: [Colors.white.withOpacity(0.1), Colors.white.withOpacity(0.05)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderGradient: LinearGradient(
            colors: [Colors.white.withOpacity(0.5), Colors.white.withOpacity(0.1)],
          ),
          child: Center(
            child: Text(
              '$teacherName\'s Details',
              style: const TextStyle(color: Colors.white, fontSize: 24),
              textAlign: TextAlign.center,
            ),
          ),
        ),
      ),
    );
  }
}
