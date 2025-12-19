import 'package:flutter/material.dart';
import 'package:glassmorphism/glassmorphism.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'task.dart';
import 'task_card.dart';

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

  final List<Task> _allTasks = [
    Task(day: 'Monday', date: '2025/12/01', time: '8:00 AM – 2:00 PM', teacher: 'Prasanna Maheepala', classType: 'Revision', week: 1),
    Task(day: 'Monday', date: '2025/12/01', time: '2:30 PM – 5:30 PM', teacher: 'Prasanna Maheepala', classType: 'Paper Class', week: 1),
    Task(day: 'Tuesday', date: '2025/12/02', time: '8:00 AM – 2:00 PM', teacher: 'Banuka Ekanayake', classType: 'Revision', week: 1),
    Task(day: 'Tuesday', date: '2025/12/02', time: '10:00 AM – 2:00 PM', teacher: 'Ravindu Bandaranayake', classType: 'Revision', week: 1),
    Task(day: 'Tuesday', date: '2025/12/02', time: '8:00 PM – 10:00 PM', teacher: 'Ravindu Bandaranayake', classType: 'Theory', week: 1),
    Task(day: 'Wednesday', date: '2025/12/03', time: '3:00 PM – 6:00 PM', teacher: 'Manoj Solangaarachchi', classType: 'Paper Class', week: 1),
    Task(day: 'Wednesday', date: '2025/12/03', time: '5:00 PM – 10:30 PM', teacher: 'Manoj Solangaarachchi', classType: 'Class 2', week: 1),
    Task(day: 'Thursday', date: '2025/12/04', time: '7:30 PM – 10:30 PM', teacher: 'Darshana Ukuwela', classType: 'Class', week: 1),
    Task(day: 'Friday', date: '2025/12/05', time: '8:00 AM – 2:00 PM', teacher: 'Prasanna Maheepala', classType: 'Class', week: 1),
    Task(day: 'Saturday', date: '2025/12/06', time: '7:00 AM – 12:00 PM', teacher: 'Anuradha Perera', classType: 'Class', week: 1),
    Task(day: 'Saturday', date: '2025/12/06', time: '1:00 PM – 6:30 PM', teacher: 'Manoj Solangaarachchi', classType: 'Class 1', week: 1),
    Task(day: 'Sunday', date: '2025/12/07', time: '10:30 AM – 12:45 PM', teacher: 'Banuka Ekanayake', classType: 'Theory', week: 1),
    Task(day: 'Sunday', date: '2025/12/07', time: '1:00 PM – 4:30 PM', teacher: 'Prasanna Maheepala', classType: 'Theory', week: 1),
    Task(day: 'Sunday', date: '2025/12/07', time: '8:30 PM – 11:30 PM', teacher: 'Anuradha Perera', classType: 'Online Class', week: 1),
  ];

  @override
  void initState() {
    super.initState();
    _loadTaskStatus();
  }

  Future<void> _loadTaskStatus() async {
    _prefs = await SharedPreferences.getInstance();
    setState(() {
      for (var task in _allTasks) {
        _taskStatus[task.timeKey] = _prefs.getBool(task.timeKey);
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
    final Map<String, List<Task>> tasksByDay = {};
    for (var task in _allTasks.where((t) => t.week == _selectedWeek)) {
      (tasksByDay[task.day] ??= []).add(task);
    }

    return CustomScrollView(
      slivers: [
        _buildHeader(),
        SliverList(
          delegate: SliverChildBuilderDelegate(
            (context, index) {
              if (tasksByDay.isEmpty) return const SizedBox.shrink();
              final day = tasksByDay.keys.elementAt(index);
              final tasks = tasksByDay[day]!;
              return _buildDayCard(day, tasks[0].date, tasks);
            },
            childCount: tasksByDay.isEmpty ? 1 : tasksByDay.length,
          ),
        ),
      ],
    );
  }

  Widget _buildHeader() {
    return SliverAppBar(
      pinned: true,
      backgroundColor: Colors.transparent,
      flexibleSpace: GlassmorphicContainer(
        width: double.infinity,
        height: 200,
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
        child: Padding(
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
                  timeStatus: _taskStatus[task.timeKey],
                  onTimeStatusChanged: (status) => _updateTaskStatus(task.timeKey, status),
                )),
          ],
        ),
      ),
    );
  }
}
