import 'package:flutter/material.dart';
import 'package:glassmorphism/glassmorphism.dart';

class NewClassPage extends StatefulWidget {
  const NewClassPage({super.key});

  @override
  State<NewClassPage> createState() => _NewClassPageState();
}

class _NewClassPageState extends State<NewClassPage> {
  final _formKey = GlobalKey<FormState>();
  TimeOfDay? _startTime;
  TimeOfDay? _endTime;
  DateTime? _date;
  bool _repeats = false;
  final List<bool> _selectedDays = List.filled(7, false);
  String? _selectedSubject;
  final List<String> _subjects = ['Math', 'Science', 'English', 'History', 'Art'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('New Class'),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      extendBodyBehindAppBar: true,
      body: GlassmorphicContainer(
        width: double.infinity,
        height: double.infinity,
        borderRadius: 0,
        blur: 10,
        border: 0,
        linearGradient: LinearGradient(
          colors: [Colors.black.withAlpha(77), Colors.black.withAlpha(51)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderGradient: const LinearGradient(
          colors: [Colors.transparent, Colors.transparent],
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Form(
              key: _formKey,
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    _buildSubjectDropdown(),
                    const SizedBox(height: 16),
                    _buildTextField(label: 'Teacher'),
                    const SizedBox(height: 16),
                    _buildTimePicker(label: 'Start Time', selectedTime: _startTime, onSelected: (time) => setState(() => _startTime = time)),
                    const SizedBox(height: 16),
                    _buildTimePicker(label: 'End Time', selectedTime: _endTime, onSelected: (time) => setState(() => _endTime = time)),
                    const SizedBox(height: 16),
                    SwitchListTile(
                      title: const Text('Repeats', style: TextStyle(color: Colors.white)),
                      value: _repeats,
                      onChanged: (value) => setState(() => _repeats = value),
                      activeThumbColor: Colors.deepPurple,
                    ),
                    if (_repeats)
                      _buildDaySelector()
                    else
                      _buildDatePicker(label: 'Date', selectedDate: _date, onSelected: (date) => setState(() => _date = date)),
                    const SizedBox(height: 32),
                    ElevatedButton(
                      onPressed: () {
                        if (_formKey.currentState!.validate()) {
                          _formKey.currentState!.save();
                          // TODO: Save the new class
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('Class created!')),
                          );
                          Navigator.pop(context);
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.deepPurple,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      child: const Text('Create Class'),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTextField({required String label, FormFieldSetter<String>? onSaved}) {
    return TextFormField(
      decoration: InputDecoration(
        labelText: label,
        labelStyle: const TextStyle(color: Colors.white70),
        filled: true,
        fillColor: Colors.white.withAlpha(20),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide.none,
        ),
      ),
      style: const TextStyle(color: Colors.white),
      validator: (value) => value == null || value.isEmpty ? 'Please enter a $label' : null,
      onSaved: onSaved,
    );
  }

  Widget _buildTimePicker({required String label, required TimeOfDay? selectedTime, required ValueChanged<TimeOfDay> onSelected}) {
    return ListTile(
      title: Text(label, style: const TextStyle(color: Colors.white70)),
      trailing: Text(selectedTime?.format(context) ?? 'Select Time', style: const TextStyle(color: Colors.white)),
      onTap: () async {
        final time = await showTimePicker(context: context, initialTime: selectedTime ?? TimeOfDay.now());
        if (time != null) {
          onSelected(time);
        }
      },
    );
  }

    Widget _buildDatePicker({required String label, required DateTime? selectedDate, required ValueChanged<DateTime> onSelected}) {
    return ListTile(
      title: Text(label, style: const TextStyle(color: Colors.white70)),
      trailing: Text(selectedDate != null ? '${selectedDate.toLocal()}'.split(' ')[0] : 'Select Date', style: const TextStyle(color: Colors.white)),
      onTap: () async {
        final date = await showDatePicker(context: context, initialDate: selectedDate ?? DateTime.now(), firstDate: DateTime(2020), lastDate: DateTime(2100));
        if (date != null) {
          onSelected(date);
        }
      },
    );
  }

  Widget _buildDaySelector() {
    final days = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
    return Wrap(
      alignment: WrapAlignment.spaceEvenly,
      spacing: 8.0,
      runSpacing: 8.0,
      children: List.generate(7, (index) {
        return ChoiceChip(
          label: Text(days[index]),
          selected: _selectedDays[index],
          onSelected: (selected) {
            setState(() {
              _selectedDays[index] = selected;
            });
          },
          backgroundColor: Colors.white.withAlpha(20),
          selectedColor: Colors.deepPurple,
          labelStyle: const TextStyle(color: Colors.white),
        );
      }),
    );
  }

  Widget _buildSubjectDropdown() {
    return DropdownButtonFormField<String>(
      initialValue: _selectedSubject,
      hint: const Text('Select Subject', style: TextStyle(color: Colors.white70)),
      items: _subjects.map((String subject) {
        return DropdownMenuItem<String>(
          value: subject,
          child: Text(subject),
        );
      }).toList(),
      onChanged: (newValue) {
        setState(() {
          _selectedSubject = newValue;
        });
      },
      validator: (value) => value == null ? 'Please select a subject' : null,
      decoration: InputDecoration(
        labelText: 'Subject',
        labelStyle: const TextStyle(color: Colors.white70),
        filled: true,
        fillColor: Colors.white.withAlpha(20),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide.none,
        ),
      ),
      dropdownColor: Colors.black.withAlpha(200),
      style: const TextStyle(color: Colors.white),
    );
  }
}
