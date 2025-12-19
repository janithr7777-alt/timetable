import 'package:flutter/material.dart';
import 'package:glassmorphism/glassmorphism.dart';
import 'home_page.dart';
import 'teachers_page.dart';
import 'subjects_page.dart';
import 'alarms_page.dart';
import 'notes_page.dart';
import 'settings_page.dart';
import 'new_class_page.dart';

class TimetableScreen extends StatefulWidget {
  const TimetableScreen({super.key});

  @override
  TimetableScreenState createState() => TimetableScreenState();
}

class TimetableScreenState extends State<TimetableScreen> {
  int _selectedIndex = 0;

  static const List<Widget> _pages = <Widget>[
    HomePage(),
    TeachersPage(),
    SubjectsPage(),
    AlarmsPage(),
    NotesPage(),
    SettingsPage(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      body: _pages[_selectedIndex],
      bottomNavigationBar: GlassmorphicContainer(
        width: double.infinity,
        height: 70,
        borderRadius: 20,
        blur: 10,
        alignment: Alignment.bottomCenter,
        border: 2,
        linearGradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Colors.white.withAlpha(26),
            Colors.white.withAlpha(13),
          ],
          stops: const [0.1, 1],
        ),
        borderGradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Colors.white.withAlpha(128),
            Colors.white.withAlpha(26),
          ],
        ),
        child: BottomNavigationBar(
          items: const <BottomNavigationBarItem>[
            BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
            BottomNavigationBarItem(icon: Icon(Icons.people), label: 'Teachers'),
            BottomNavigationBarItem(icon: Icon(Icons.book), label: 'Subjects'),
            BottomNavigationBarItem(icon: Icon(Icons.alarm), label: 'Alarms'),
            BottomNavigationBarItem(icon: Icon(Icons.note), label: 'Notes'),
            BottomNavigationBarItem(icon: Icon(Icons.settings), label: 'Settings'),
          ],
          currentIndex: _selectedIndex,
          onTap: _onItemTapped,
          backgroundColor: Colors.transparent,
          selectedItemColor: Colors.deepPurple,
          unselectedItemColor: Colors.grey,
          elevation: 0,
          type: BottomNavigationBarType.fixed,
        ),
      ),
      floatingActionButton: _selectedIndex == 0
          ? FloatingActionButton(
              onPressed: () {
                _showBottomSheet(context);
              },
              backgroundColor: Colors.deepPurple,
              child: const Icon(Icons.add),
            )
          : null,
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
    );
  }

  void _showBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return GlassmorphicContainer(
          width: double.infinity,
          height: 300,
          borderRadius: 20,
          blur: 10,
          border: 2,
          linearGradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Colors.white.withAlpha(26),
              Colors.white.withAlpha(13),
            ],
          ),
          borderGradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Colors.white.withAlpha(128),
              Colors.white.withAlpha(26),
            ],
          ),
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildBottomSheetItem(context, 'New Class', Icons.class_),
                _buildBottomSheetItem(context, 'New Homework', Icons.assignment),
                _buildBottomSheetItem(context, 'New Alarm', Icons.alarm_add),
                _buildBottomSheetItem(context, 'New Note', Icons.note_add),
                _buildBottomSheetItem(context, 'New Teacher', Icons.person_add),
                _buildBottomSheetItem(context, 'New Subject', Icons.book_online),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildBottomSheetItem(BuildContext context, String label, IconData icon) {
    return InkWell(
      onTap: () {
        Navigator.pop(context); // Close bottom sheet
        if (label == 'New Class') {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const NewClassPage()),
          );
        }
        // Handle tap
      },
      child: Row(
        children: [
          Icon(icon, color: Colors.white, size: 28),
          const SizedBox(width: 15),
          Text(label, style: const TextStyle(color: Colors.white, fontSize: 18)),
        ],
      ),
    );
  }
}
