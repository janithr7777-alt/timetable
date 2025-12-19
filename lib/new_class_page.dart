import 'package:flutter/material.dart';
import 'package:glassmorphism/glassmorphism.dart';

class NewClassPage extends StatefulWidget {
  const NewClassPage({super.key});

  @override
  _NewClassPageState createState() => _NewClassPageState();
}

class _NewClassPageState extends State<NewClassPage> {
  String? _selectedSubject;
  String? _selectedTeacher;
  TimeOfDay? _startTime;
  TimeOfDay? _endTime;
  bool _isRecurring = false;
  DateTime? _oneTimeDate;
  final Set<String> _recurringDays = {};

  final List<String> _subjects = ['Combined Mathematics', 'Physics', 'Chemistry', 'Biology', 'IT', 'English'];
  final List<String> _teachers = ['Prasanna Maheepala', 'Banuka Ekanayake', 'Ravindu Bandaranayake', 'Manoj Solangaarachchi', 'Darshana Ukuwela', 'Anuradha Perera'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Add New Class', style: TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _buildDropdown('Subject', _selectedSubject, _subjects, (val) => setState(() => _selectedSubject = val)),
            const SizedBox(height: 20),
            _buildDropdown('Teacher', _selectedTeacher, _teachers, (val) => setState(() => _selectedTeacher = val)),
            const SizedBox(height: 20),
            _buildTimePicker(context, 'Start Time', _startTime, (time) => setState(() => _startTime = time)),
            const SizedBox(height: 20),
            _buildTimePicker(context, 'End Time', _endTime, (time) => setState(() => _endTime = time)),
            const SizedBox(height: 20),
            _buildFrequencySelector(),
            if (_isRecurring) _buildRecurringDaysSelector(),
            if (!_isRecurring) _buildOneTimeDatePicker(context),
            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: () {
                // Save logic
                Navigator.pop(context);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.deepPurple,
                padding: const EdgeInsets.symmetric(vertical: 15),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
              ),
              child: const Text('Save Class', style: TextStyle(fontSize: 18, color: Colors.white)),
            )
          ],
        ),
      ),
    );
  }

  Widget _buildDropdown(String hint, String? value, List<String> items, ValueChanged<String?> onChanged) {
    return GlassmorphicContainer(
        width: double.infinity, 
        height: 60, 
        borderRadius: 15,
        blur: 10, 
        border: 1, 
        linearGradient: LinearGradient(colors: [Colors.white.withOpacity(0.1), Colors.white.withOpacity(0.05)]),
        borderGradient: LinearGradient(colors: [Colors.white.withOpacity(0.5), Colors.white.withOpacity(0.1)]),
        child: DropdownButtonHideUnderline(
          child: DropdownButton<String>(
            value: value,
            hint: Padding(padding: const EdgeInsets.only(left: 20), child: Text(hint, style: TextStyle(color: Colors.white70))),
            isExpanded: true,
            dropdownColor: Colors.black.withOpacity(0.8),
            icon: const Icon(Icons.arrow_drop_down, color: Colors.white),
            items: items.map((item) => DropdownMenuItem(value: item, child: Padding(padding: const EdgeInsets.only(left: 20), child: Text(item, style: const TextStyle(color: Colors.white))))).toList(),
            onChanged: onChanged,
          ),
        ),
      );
  }

  Widget _buildTimePicker(BuildContext context, String label, TimeOfDay? time, ValueChanged<TimeOfDay?> onTimePicked) {
    return GlassmorphicContainer(
      width: double.infinity, height: 60, borderRadius: 15, blur: 10, border: 1,
      linearGradient: LinearGradient(colors: [Colors.white.withOpacity(0.1), Colors.white.withOpacity(0.05)]),
      borderGradient: LinearGradient(colors: [Colors.white.withOpacity(0.5), Colors.white.withOpacity(0.1)]),
      child: InkWell(
        onTap: () async {
          final selectedTime = await showTimePicker(context: context, initialTime: time ?? TimeOfDay.now());
          if (selectedTime != null) onTimePicked(selectedTime);
        },
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(time == null ? label : time.format(context), style: TextStyle(color: time == null ? Colors.white70 : Colors.white, fontSize: 16)),
              const Icon(Icons.access_time, color: Colors.white70),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFrequencySelector() {
    return Row(mainAxisAlignment: MainAxisAlignment.center, children: [
        const Text('One-Time', style: TextStyle(color: Colors.white70)),
        Switch(value: _isRecurring, onChanged: (val) => setState(() => _isRecurring = val), activeThumbColor: Colors.deepPurple),
        const Text('Weekly', style: TextStyle(color: Colors.white)),
      ]);
  }

  Widget _buildRecurringDaysSelector() {
    final days = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
    return Wrap(
      spacing: 10, alignment: WrapAlignment.center,
      children: days.map((day) {
        final isSelected = _recurringDays.contains(day);
        return ChoiceChip(
          label: Text(day), 
          selected: isSelected, 
          onSelected: (selected) => setState(() => isSelected ? _recurringDays.remove(day) : _recurringDays.add(day)),
          backgroundColor: Colors.grey.shade800, 
          selectedColor: Colors.deepPurple,
          labelStyle: TextStyle(color: isSelected ? Colors.white : Colors.white70),
        );
      }).toList(),
    );
  }
  
  Widget _buildOneTimeDatePicker(BuildContext context) {
    return GlassmorphicContainer(
      width: double.infinity, height: 60, borderRadius: 15, blur: 10, border: 1,
      linearGradient: LinearGradient(colors: [Colors.white.withOpacity(0.1), Colors.white.withOpacity(0.05)]),
      borderGradient: LinearGradient(colors: [Colors.white.withOpacity(0.5), Colors.white.withOpacity(0.1)]),
      child: InkWell(
        onTap: () async {
          final selectedDate = await showDatePicker(context: context, initialDate: _oneTimeDate ?? DateTime.now(), firstDate: DateTime.now(), lastDate: DateTime(2100));
          if (selectedDate != null) setState(() => _oneTimeDate = selectedDate);
        },
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(_oneTimeDate == null ? 'Select Date' : '${_oneTimeDate!.toLocal()}'.split(' ')[0], style: TextStyle(color: _oneTimeDate == null ? Colors.white70 : Colors.white, fontSize: 16)),
              const Icon(Icons.calendar_today, color: Colors.white70),
            ],
          ),
        ),
      ),
    );
  }
}
