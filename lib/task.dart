class Task {
  final String day;
  final String date;
  final String time;
  final String teacher;
  final String classType;
  final int week;

  Task({
    required this.day,
    required this.date,
    required this.time,
    required this.teacher,
    required this.classType,
    required this.week,
  });

  String get timeKey => '$date-$time';
  String get teacherKey => '$date-$teacher';
}
