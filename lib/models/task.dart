
import 'package:flutter/material.dart';

class Task {
  final String teacher;
  final String classType;
  final String? day; // For recurring tasks
  final DateTime? date; // For one-time tasks
  final TimeOfDay startTime;
  final TimeOfDay endTime;

  const Task({
    required this.teacher,
    required this.classType,
    this.day,
    this.date,
    required this.startTime,
    required this.endTime,
  });
}
