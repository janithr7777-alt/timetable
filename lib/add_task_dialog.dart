import 'package:flutter/material.dart';

class AddTaskDialog extends StatefulWidget {
  const AddTaskDialog({super.key});

  @override
  _AddTaskDialogState createState() => _AddTaskDialogState();
}

class _AddTaskDialogState extends State<AddTaskDialog> {
  final _formKey = GlobalKey<FormState>();
  String? _selectedTeacher;
  String? _selectedClassType;
  String? _selectedDay;
  DateTime? _selectedDate;
  TimeOfDay? _startTime;
  TimeOfDay? _endTime;

  final List<String> _teachers = [
    'Prasanna Maheepala',
    'Banuka Ekanayake',
    'Ravindu Bandaranayake',
    'Manoj Solangaarachchi',
    'Darshana Ukuwela',
    'Anuradha Perera',
  ];

  final List<String> _classTypes = [
    'Class',
    'Class 1',
    'Class 2',
    'Revision',
    'Theory',
    'Paper Class',
    'Discussion',
    'Paper Discussion',
    'Home Discussion',
  ];

  final List<String> _days = [
    'Monday',
    'Tuesday',
    'Wednesday',
    'Thursday',
    'Friday',
    'Saturday',
    'Sunday',
  ];

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: Colors.grey[900],
      title: const Text('Add Task', style: TextStyle(color: Colors.white)),
      content: Form(
        key: _formKey,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _buildDropdown(_selectedTeacher, _teachers, 'Teacher', (val) => setState(() => _selectedTeacher = val)),
              const SizedBox(height: 16),
              _buildDropdown(_selectedClassType, _classTypes, 'Class Type', (val) => setState(() => _selectedClassType = val)),
              const SizedBox(height: 16),
              Row(
                children: [
                  ElevatedButton(onPressed: _pickStartTime, child: const Text('Start Time')),
                  const SizedBox(width: 8),
                  Text(_startTime?.format(context) ?? 'Not Set'),
                ],
              ),
              Row(
                children: [
                  ElevatedButton(onPressed: _pickEndTime, child: const Text('End Time')),
                  const SizedBox(width: 8),
                  Text(_endTime?.format(context) ?? 'Not Set'),
                ],
              ),
              const SizedBox(height: 16),
              _buildDropdown(_selectedDay, _days, 'Day of the week (for recurring tasks)', (val) => setState(() => _selectedDay = val)),
              const SizedBox(height: 16),
              Row(
                children: [
                  ElevatedButton(onPressed: _pickDate, child: const Text('Date (for one-time tasks)')),
                  const SizedBox(width: 8),
                  Text(_selectedDate?.toLocal().toString().split(' ')[0] ?? 'Not Set'),
                ],
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancel', style: TextStyle(color: Colors.white)),
        ),
        ElevatedButton(
          onPressed: _addTask,
          child: const Text('Add'),
        ),
      ],
    );
  }

  Widget _buildDropdown(String? currentValue, List<String> items, String hint, ValueChanged<String?> onChanged) {
    return DropdownButtonFormField<String>(
      initialValue: currentValue,
      items: items.map((item) => DropdownMenuItem(value: item, child: Text(item))).toList(),
      onChanged: onChanged,
      decoration: InputDecoration(
        labelText: hint,
        labelStyle: TextStyle(color: Colors.white),
        enabledBorder: const UnderlineInputBorder(borderSide: BorderSide(color: Colors.white)),
      ),
      dropdownColor: Colors.grey[800],
      style: const TextStyle(color: Colors.white),
    );
  }

  Future<void> _pickDate() async {
    final date = await showDatePicker(
      context: context,
      initialDate: _selectedDate ?? DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime(2030),
    );
    if (date != null) {
      setState(() => _selectedDate = date);
    }
  }

  Future<void> _pickStartTime() async {
    final time = await showTimePicker(
      context: context,
      initialTime: _startTime ?? TimeOfDay.now(),
    );
    if (time != null) {
      setState(() => _startTime = time);
    }
  }

    Future<void> _pickEndTime() async {
    final time = await showTimePicker(
      context: context,
      initialTime: _endTime ?? TimeOfDay.now(),
    );
    if (time != null) {
      setState(() => _endTime = time);
    }
  }

  void _addTask() {
    if (_formKey.currentState!.validate()) {
      // TODO: Implement task creation logic
      Navigator.of(context).pop();
    }
  }
}
