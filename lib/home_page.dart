import 'package:flutter/material.dart';
import 'package:glassmorphism/glassmorphism.dart';
import 'package:intl/intl.dart';
import 'package:myapp/models/task.dart';
import 'package:myapp/providers/task_provider.dart';
import 'package:myapp/task_card.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  HomePageState createState() => HomePageState();
}

class HomePageState extends State<HomePage> {
  String _selectedYear = '2025';
  String _selectedMonth = 'December';
  int _selectedWeek = 1;

  late SharedPreferences _prefs;
  final Map<String, bool?> _taskStatus = {};

  @override
  void initState() {
    super.initState();
    _loadTaskStatus();
  }

  Future<void> _loadTaskStatus() async {
    _prefs = await SharedPreferences.getInstance();
    if (!mounted) return; // Check if the widget is still in the tree
    final taskProvider = Provider.of<TaskProvider>(context, listen: false);
    setState(() {
      for (var task in taskProvider.tasks) {
        _taskStatus[task.teacher] = _prefs.getBool(task.teacher);
      }
    });
  }

  Future<void> _updateTaskStatus(String key, bool? status) async {
    setState(() {
      _taskStatus[key] = status;
    });
    if (status == null) {
      await _prefs.remove(key);
    } else {
      await _prefs.setBool(key, status);
    }
  }

  @override
  Widget build(BuildContext context) {
    final taskProvider = Provider.of<TaskProvider>(context);
    final tasks = taskProvider.tasks;

    final weekStart = DateTime.utc(2025, 12, 1).add(Duration(days: (_selectedWeek - 1) * 7));
    final weekEnd = weekStart.add(const Duration(days: 6));

    final weekTasks = tasks.where((task) {
      if (task.date != null) {
        return task.date!.isAfter(weekStart.subtract(const Duration(days: 1))) && task.date!.isBefore(weekEnd.add(const Duration(days: 1)));
      } else if (task.day != null) {
        return true; // Recurring tasks are always shown for now
      }
      return false;
    }).toList();

    final tasksByDay = <String, List<Task>>{};
    for (var task in weekTasks) {
      final day = task.day ?? DateFormat('EEEE').format(task.date!);
      (tasksByDay[day] ??= []).add(task);
    }

    final sortedDays = tasksByDay.keys.toList()
      ..sort((a, b) => _dayOfWeek(a).compareTo(_dayOfWeek(b)));

    return CustomScrollView(
      slivers: [
        _buildHeader(),
        if (sortedDays.isEmpty)
          SliverToBoxAdapter(
            child: Center(
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Text(
                  'No tasks for this week.',
                  style: TextStyle(fontSize: 18, color: Colors.grey[600]),
                ),
              ),
            ),
          )
        else
          SliverList(
            delegate: SliverChildBuilderDelegate(
              (context, index) {
                final day = sortedDays[index];
                final tasks = tasksByDay[day]!;
                final date = tasks.first.date != null ? DateFormat('yyyy/MM/dd').format(tasks.first.date!) : '';
                return _buildDayCard(day, date, tasks);
              },
              childCount: sortedDays.length,
            ),
          ),
      ],
    );
  }

  int _dayOfWeek(String day) {
    switch (day) {
      case 'Monday':
        return 1;
      case 'Tuesday':
        return 2;
      case 'Wednesday':
        return 3;
      case 'Thursday':
        return 4;
      case 'Friday':
        return 5;
      case 'Saturday':
        return 6;
      case 'Sunday':
        return 7;
      default:
        return 8; // Should not happen
    }
  }

  Widget _buildHeader() {
    return SliverAppBar(
      pinned: true,
      backgroundColor: Colors.transparent,
      expandedHeight: 200,
      flexibleSpace: GlassmorphicContainer(
        width: double.infinity,
        height: 250,
        borderRadius: 0,
        blur: 10,
        border: 0,
        linearGradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Colors.black.withAlpha(77), Colors.black.withAlpha(51)],
        ),
        borderGradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Colors.transparent, Colors.transparent],
        ),
        child: FlexibleSpaceBar(
          background: Padding(
            padding: const EdgeInsets.all(12.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _buildDropdown(_selectedYear, ['2025'], (val) => setState(() => _selectedYear = val!)),
                    _buildDropdown(_selectedMonth, ['December'], (val) => setState(() => _selectedMonth = val!)),
                  ],
                ),
                const SizedBox(height: 20),
                _buildWeekSelector(),
              ],
            ),
          ),
        ),
      ),
      toolbarHeight: 150,
    );
  }

  Widget _buildDropdown(String value, List<String> items, ValueChanged<String?> onChanged) {
    return GlassmorphicContainer(
      width: 150,
      height: 40,
      borderRadius: 10,
      blur: 10,
      border: 1,
      linearGradient: LinearGradient(colors: [Colors.white.withAlpha(26), Colors.white.withAlpha(13)]),
      borderGradient: LinearGradient(colors: [Colors.white.withAlpha(128), Colors.white.withAlpha(26)]),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: value,
          isExpanded: true,
          dropdownColor: Colors.black.withAlpha(179),
          icon: const Icon(Icons.arrow_drop_down, color: Colors.white),
          items: items.map((String item) {
            return DropdownMenuItem<String>(
              value: item,
              child: Center(child: Text(item, style: const TextStyle(color: Colors.white, fontSize: 16))),
            );
          }).toList(),
          onChanged: onChanged,
        ),
      ),
    );
  }

  Widget _buildWeekSelector() {
    return GlassmorphicContainer(
      width: double.infinity,
      height: 50,
      borderRadius: 25,
      blur: 10,
      border: 1,
      linearGradient: LinearGradient(colors: [Colors.white.withAlpha(26), Colors.white.withAlpha(13)]),
      borderGradient: LinearGradient(colors: [Colors.white.withAlpha(128), Colors.white.withAlpha(26)]),
      child: Row(
        children: List.generate(5, (index) {
          final week = index + 1;
          final isSelected = _selectedWeek == week;
          return Expanded(
            child: GestureDetector(
              onTap: () => setState(() => _selectedWeek = week),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(25),
                  color: isSelected ? Colors.deepPurple.withAlpha(128) : Colors.transparent,
                  boxShadow: isSelected ? [BoxShadow(color: Colors.deepPurple.withAlpha(179), blurRadius: 10, spreadRadius: 1)] : [],
                ),
                child: Center(
                  child: Text('Week $week', style: TextStyle(color: Colors.white, fontWeight: isSelected ? FontWeight.bold : FontWeight.normal)),
                ),
              ),
            ),
          );
        }),
      ),
    );
  }

  Widget _buildDayCard(String day, String date, List<Task> tasks) {
    final double calculatedHeight = 60 + (tasks.length * 102.0);
    return GlassmorphicContainer(
      width: double.infinity,
      height: calculatedHeight,
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
      borderRadius: 15,
      blur: 10,
      border: 1,
      linearGradient: LinearGradient(colors: [Colors.white.withAlpha(13), Colors.white.withAlpha(5)]),
      borderGradient: LinearGradient(colors: [Colors.white.withAlpha(51), Colors.white.withAlpha(26)]),
      child: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.only(left: 8.0, bottom: 8.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(day, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white)),
                    Text(date, style: const TextStyle(fontSize: 16, color: Colors.grey)),
                  ],
                ),
              ),
              ...tasks.map((task) => TaskCard(
                    task: task,
                    timeStatus: _taskStatus[task.teacher],
                    onTimeStatusChanged: (status) => _updateTaskStatus(task.teacher, status),
                  )),
            ],
          ),
        ),
      ),
    );
  }
}
