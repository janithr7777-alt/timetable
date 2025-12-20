import 'package:flutter/material.dart';
import 'package:glassmorphism/glassmorphism.dart';

class NewAlarmPage extends StatefulWidget {
  const NewAlarmPage({super.key});

  @override
  State<NewAlarmPage> createState() => _NewAlarmPageState();
}

class _NewAlarmPageState extends State<NewAlarmPage> {
  TimeOfDay? _alarmTime;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('New Alarm'),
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
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _buildTimePicker(label: 'Alarm Time', selectedTime: _alarmTime, onSelected: (time) => setState(() => _alarmTime = time)),
                const SizedBox(height: 32),
                ElevatedButton(
                  onPressed: () {
                    if (_alarmTime != null) {
                      // TODO: Link to native alarm system
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('Alarm set for ${_alarmTime!.format(context)}')),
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
                  child: const Text('Set Alarm'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTimePicker({required String label, required TimeOfDay? selectedTime, required ValueChanged<TimeOfDay> onSelected}) {
    return ListTile(
      title: Text(label, style: const TextStyle(color: Colors.white70, fontSize: 20)),
      trailing: Text(selectedTime?.format(context) ?? 'Select Time', style: const TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
      onTap: () async {
        final time = await showTimePicker(context: context, initialTime: selectedTime ?? TimeOfDay.now());
        if (time != null) {
          onSelected(time);
        }
      },
    );
  }
}
