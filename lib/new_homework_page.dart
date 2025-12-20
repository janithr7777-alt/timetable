import 'package:flutter/material.dart';
import 'package:glassmorphism/glassmorphism.dart';

class NewHomeworkPage extends StatefulWidget {
  const NewHomeworkPage({super.key});

  @override
  State<NewHomeworkPage> createState() => _NewHomeworkPageState();
}

class _NewHomeworkPageState extends State<NewHomeworkPage> {
  final _formKey = GlobalKey<FormState>();
  DateTime? _dueDate;
  String? _selectedSubject;
  final List<String> _subjects = ['Math', 'Science', 'English', 'History', 'Art'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('New Homework'),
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
                    _buildTextField(label: 'Title'),
                    const SizedBox(height: 16),
                    _buildTextField(label: 'Description', maxLines: 3),
                    const SizedBox(height: 16),
                     _buildDatePicker(label: 'Due Date', selectedDate: _dueDate, onSelected: (date) => setState(() => _dueDate = date)),
                    const SizedBox(height: 16),
                    _buildSubjectDropdown(),
                    const SizedBox(height: 32),
                    ElevatedButton(
                      onPressed: () {
                        if (_formKey.currentState!.validate()) {
                          _formKey.currentState!.save();
                          // TODO: Save the new homework
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('Homework created!')),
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
                      child: const Text('Create Homework'),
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

  Widget _buildTextField({required String label, int maxLines = 1}) {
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
      maxLines: maxLines,
      validator: (value) => value == null || value.isEmpty ? 'Please enter a $label' : null,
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
