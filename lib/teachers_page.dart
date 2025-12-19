import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:glassmorphism/glassmorphism.dart';
import 'teacher_detail_page.dart';

// Teacher Model
class Teacher {
  final String name;
  final String subject;
  final String? classType;

  Teacher({required this.name, required this.subject, this.classType});
}

// Main Page Widget
class TeachersPage extends StatefulWidget {
  const TeachersPage({super.key});

  @override
  State<TeachersPage> createState() => TeachersPageState();
}

class TeachersPageState extends State<TeachersPage> {
  // Initial list of teachers - this would typically come from a database or API
  final List<Teacher> _teachers = [
    Teacher(name: 'Prasanna Maheepala', subject: 'Combined Mathematics', classType: 'Revision'),
    Teacher(name: 'Banuka Ekanayake', subject: 'Physics', classType: 'Theory'),
    Teacher(name: 'Ravindu Bandaranayake', subject: 'Chemistry', classType: 'Paper Class'),
    Teacher(name: 'Manoj Solangaarachchi', subject: 'Biology', classType: 'Theory'),
    Teacher(name: 'Darshana Ukuwela', subject: 'IT', classType: 'Online'),
    Teacher(name: 'Anuradha Perera', subject: 'English', classType: 'Physical'),
  ];

  // Method to remove a teacher
  void _removeTeacher(int index) {
    setState(() {
      _teachers.removeAt(index);
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Teacher removed')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      floatingActionButton: _buildFloatingActionButton(),
      body: Stack(
        children: [
          // Use a CustomScrollView for the main content to allow for the sticky header effect
          CustomScrollView(
            slivers: [
              // Give the header some space
              const SliverPadding(padding: EdgeInsets.only(top: 100)), 
              
              _teachers.isEmpty
                  ? SliverFillRemaining(child: _buildEmptyState())
                  : _buildTeacherList(),
            ],
          ),
          // The fixed liquid-glass header
          _buildHeader(),
        ],
      ),
    );
  }

  // Builds the fixed header at the top
  Widget _buildHeader() {
    return ClipRect(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10), // Frosted glass blur
        child: Container(
          height: 100,
          width: double.infinity,
          color: Colors.white.withAlpha(26), // Semi-transparent background
          child: const Center(
            child: Padding(
              padding: EdgeInsets.only(top: 20), // Adjust for status bar
              child: Text(
                'Teachers',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  // Builds the list of teacher cards
  Widget _buildTeacherList() {
    return SliverPadding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 80), // Padding for the list
      sliver: SliverList(
        delegate: SliverChildBuilderDelegate(
          (context, index) {
            final teacher = _teachers[index];
            // Use Dismissible for swipe-to-delete
            return Dismissible(
              key: Key(teacher.name), // Unique key for each item
              direction: DismissDirection.endToStart,
              onDismissed: (direction) => _removeTeacher(index),
              background: _buildSwipeBackground(),
              child: _buildTeacherCard(teacher),
            );
          },
          childCount: _teachers.length,
        ),
      ),
    );
  }

  // The actual teacher card UI
  Widget _buildTeacherCard(Teacher teacher) {
    return GestureDetector(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => TeacherDetailPage(teacherName: teacher.name)),
      ),
      onLongPress: () => _showTeacherOptions(context, teacher),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8.0),
        child: GlassmorphicContainer(
          width: double.infinity,
          height: 100,
          borderRadius: 16,
          blur: 15,
          border: 1,
          linearGradient: LinearGradient(
            colors: [Colors.white.withAlpha(38), Colors.white.withAlpha(13)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderGradient: LinearGradient(
            colors: [Colors.white.withAlpha(51), Colors.white.withAlpha(26)],
          ),
          child: Padding(
            padding: const EdgeInsets.all(12.0),
            child: Row(
              children: [
                // Left Side: Avatar
                CircleAvatar(
                  radius: 30,
                  backgroundColor: Colors.deepPurple.shade300.withAlpha(179),
                  child: Text(
                    teacher.name.substring(0, 1), // Initial
                    style: const TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                ),
                const SizedBox(width: 16),
                // Center: Name and Subject
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(teacher.name, style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 4),
                      Text(teacher.subject, style: TextStyle(color: Colors.white.withAlpha(179), fontSize: 14)),
                      if (teacher.classType != null)
                        Padding(
                          padding: const EdgeInsets.only(top: 4.0),
                          child: Text(
                            teacher.classType!,
                            style: TextStyle(color: Colors.cyanAccent.withAlpha(204), fontStyle: FontStyle.italic, fontSize: 12),
                          ),
                        ),
                    ],
                  ),
                ),
                // Right Side: Icons (subtly visible)
                Column(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Icon(Icons.edit, color: Colors.white.withAlpha(77), size: 20),
                    Icon(Icons.delete, color: Colors.white.withAlpha(77), size: 20),
                  ],
                )
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Background for the swipe-to-delete action
  Widget _buildSwipeBackground() {
    return Container(
      alignment: Alignment.centerRight,
      padding: const EdgeInsets.only(right: 20.0),
      margin: const EdgeInsets.symmetric(vertical: 8.0),
      decoration: BoxDecoration(
        color: Colors.red.shade900,
        borderRadius: BorderRadius.circular(16),
      ),
      child: const Icon(Icons.delete_sweep, color: Colors.white),
    );
  }

  // The floating action button
  Widget _buildFloatingActionButton() {
    return GlassmorphicContainer(
      width: 60,
      height: 60,
      borderRadius: 30,
      blur: 10,
      border: 1,
      linearGradient: LinearGradient(colors: [Colors.deepPurple.withAlpha(153), Colors.deepPurple.withAlpha(102)]),
      borderGradient: LinearGradient(colors: [Colors.white.withAlpha(77), Colors.white.withAlpha(26)]),
      child: FloatingActionButton(
        onPressed: () => _showAddOptions(context),
        backgroundColor: Colors.transparent,
        elevation: 0,
        child: const Icon(Icons.add, color: Colors.white, size: 30),
      ),
    );
  }

  // The empty state widget when no teachers are present
  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.school_outlined, size: 100, color: Colors.white30),
          const SizedBox(height: 20),
          const Text('No teachers added yet', style: TextStyle(color: Colors.white54, fontSize: 18)),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: () => _showAddOptions(context),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.deepPurple,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
            ),
            child: const Text('Add Your First Teacher', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }
  
  // Bottom sheet for long-press on a teacher card
  void _showTeacherOptions(BuildContext context, Teacher teacher) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return GlassmorphicContainer(
          width: double.infinity,
          height: 250,
          borderRadius: 20,
          blur: 15,
          border: 1,
          linearGradient: LinearGradient(colors: [Colors.grey.shade900.withAlpha(230), Colors.black.withAlpha(204)]),
          borderGradient: LinearGradient(colors: [Colors.white.withAlpha(51), Colors.white.withAlpha(26)]),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildBottomSheetItem(context, Icons.person_search, 'View Profile'),
                _buildBottomSheetItem(context, Icons.edit, 'Edit Teacher'),
                _buildBottomSheetItem(context, Icons.class_, 'Assign Subject'),
                _buildBottomSheetItem(context, Icons.delete_outline, 'Delete Teacher'),
              ],
            ),
          ),
        );
      },
    );
  }
  
  // Bottom sheet for the floating action button
  void _showAddOptions(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return GlassmorphicContainer(
          width: double.infinity,
          height: 200,
          borderRadius: 20,
          blur: 15,
          border: 1,
          linearGradient: LinearGradient(colors: [Colors.grey.shade900.withAlpha(230), Colors.black.withAlpha(204)]),
          borderGradient: LinearGradient(colors: [Colors.white.withAlpha(51), Colors.white.withAlpha(26)]),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildBottomSheetItem(context, Icons.person_add, 'Add New Teacher'),
                _buildBottomSheetItem(context, Icons.library_add, 'Add Subject'),
                _buildBottomSheetItem(context, Icons.group_add, 'Import from Class'),
              ],
            ),
          ),
        );
      },
    );
  }
  
  // Reusable widget for bottom sheet items
  Widget _buildBottomSheetItem(BuildContext context, IconData icon, String label) {
    return InkWell(
      onTap: () => Navigator.pop(context), // Placeholder action
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12.0),
        child: Row(
          children: [
            Icon(icon, color: Colors.white70, size: 24),
            const SizedBox(width: 20),
            Text(label, style: const TextStyle(color: Colors.white, fontSize: 16)),
          ],
        ),
      ),
    );
  }
}
