
class Teacher {
  final String name;
  final List<String> subjects;
  final String availability;
  final String notes;
  final String profileImage;

  Teacher({
    required this.name,
    required this.subjects,
    required this.availability,
    required this.notes,
    this.profileImage = 'assets/images/teacher_placeholder.png', // Default placeholder
  });
}
