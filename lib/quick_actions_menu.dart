import 'package:flutter/material.dart';
import 'package:glassmorphism/glassmorphism.dart';
import 'package:myapp/new_alarm_page.dart';
import 'package:myapp/new_class_page.dart';
import 'package:myapp/new_homework_page.dart';
import 'package:myapp/new_note_page.dart';

class QuickActionsMenu extends StatelessWidget {
  const QuickActionsMenu({super.key});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: const BorderRadius.only(
        topLeft: Radius.circular(24),
        topRight: Radius.circular(24),
      ),
      child: GlassmorphicContainer(
        width: double.infinity,
        height: 300,
        borderRadius: 0,
        blur: 10,
        border: 1,
        linearGradient: LinearGradient(
          colors: [
            Colors.white.withAlpha(20),
            Colors.white.withAlpha(13)
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderGradient: LinearGradient(
          colors: [
            Colors.white.withAlpha(51),
            Colors.white.withAlpha(26)
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              const Text(
                'Create New',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _buildActionItem(context, Icons.class_, 'New Class', () {
                    Navigator.pop(context);
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const NewClassPage()),
                    );
                  }),
                  _buildActionItem(context, Icons.assignment, 'New Homework', () {
                    Navigator.pop(context);
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const NewHomeworkPage()),
                    );
                  }),
                ],
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                   _buildActionItem(context, Icons.note_add, 'New Note', () {
                    Navigator.pop(context);
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const NewNotePage()),
                    );
                  }),
                  _buildActionItem(context, Icons.alarm, 'New Alarm', () {
                    Navigator.pop(context);
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const NewAlarmPage()),
                    );
                  }),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildActionItem(BuildContext context, IconData icon, String label, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: GlassmorphicContainer(
        width: 120,
        height: 100,
        borderRadius: 16,
        blur: 10,
        border: 1,
        linearGradient: LinearGradient(
          colors: [
            Colors.white.withAlpha(26),
            Colors.white.withAlpha(13)
          ],
        ),
        borderGradient: LinearGradient(
          colors: [
            Colors.white.withAlpha(77),
            Colors.white.withAlpha(26)
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: Colors.white, size: 30),
            const SizedBox(height: 8),
            Text(
              label,
              style: const TextStyle(color: Colors.white, fontSize: 14),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
