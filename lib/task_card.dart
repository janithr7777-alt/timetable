import 'package:flutter/material.dart';
import 'package:glassmorphism/glassmorphism.dart';
import 'package:myapp/models/task.dart';

class TaskCard extends StatelessWidget {
  final Task task;
  final bool? timeStatus;
  final ValueChanged<bool?> onTimeStatusChanged;

  const TaskCard({
    super.key,
    required this.task,
    required this.timeStatus,
    required this.onTimeStatusChanged,
  });

  String get timeKey => '${task.teacher}-${task.classType}-${task.startTime.hour}:${task.startTime.minute}';

  @override
  Widget build(BuildContext context) {
    return GlassmorphicContainer(
      width: double.infinity,
      height: 90,
      margin: const EdgeInsets.symmetric(vertical: 6.0),
      borderRadius: 12,
      blur: 8,
      border: 1,
      linearGradient: LinearGradient(colors: [Colors.white.withAlpha(20), Colors.white.withAlpha(13)]),
      borderGradient: LinearGradient(colors: [Colors.white.withAlpha(51), Colors.white.withAlpha(26)]),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8.0),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('${task.startTime.format(context)} - ${task.endTime.format(context)}', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
                  const SizedBox(height: 5),
                  Text(task.teacher, style: const TextStyle(color: Colors.white70, fontSize: 14)),
                  const SizedBox(height: 5),
                  Text(task.classType, style: const TextStyle(color: Colors.deepPurpleAccent, fontSize: 14, fontStyle: FontStyle.italic)),
                ],
              ),
            ),
            _buildActionButtons(),
            PopupMenuButton<String>(
              onSelected: (value) {
                if (value == 'edit') {
                  // Handle edit action
                }
              },
              itemBuilder: (BuildContext context) => <PopupMenuEntry<String>>[
                const PopupMenuItem<String>(
                  value: 'edit',
                  child: Text('Edit'),
                ),
              ],
              icon: const Icon(Icons.more_vert, color: Colors.white),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActionButtons() {
    return GlassmorphicContainer(
      width: 100,
      height: 40,
      borderRadius: 20,
      blur: 10,
      border: 1,
      linearGradient: LinearGradient(colors: [Colors.white.withAlpha(26), Colors.white.withAlpha(13)]),
      borderGradient: LinearGradient(colors: [Colors.white.withAlpha(77), Colors.white.withAlpha(26)]),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          IconButton(
            icon: const Icon(Icons.check, size: 22),
            color: timeStatus == true ? Colors.greenAccent : Colors.white54,
            splashRadius: 20,
            onPressed: () => onTimeStatusChanged(timeStatus == true ? null : true),
          ),
          IconButton(
            icon: const Icon(Icons.close, size: 22),
            color: timeStatus == false ? Colors.redAccent : Colors.white54,
            splashRadius: 20,
            onPressed: () => onTimeStatusChanged(timeStatus == false ? null : false),
          ),
        ],
      ),
    );
  }
}
