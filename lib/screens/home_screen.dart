import 'package:flutter/material.dart';

import '../models/task.dart';
import 'add_screen.dart';
import 'detail_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with WidgetsBindingObserver {
  final List<Task> _tasks = [
    const Task(title: 'อ่านสไลด์ Lab T4', note: 'Step 1–8'),
    const Task(title: 'วาดแผนผัง navigation', note: 'ใส่ข้อมูลบนทุกลูกศร'),
  ];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    debugPrint('[Home] initState');
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    debugPrint('[Home] dispose');
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    debugPrint('[Lifecycle] $state');
  }

  Future<void> _openAdd() async {
    debugPrint('[Home] push /add');
    final result = await Navigator.push<Task>(
      context,
      MaterialPageRoute(
        builder: (_) => const AddScreen(),
        settings: const RouteSettings(name: '/add'),
      ),
    );
    if (!mounted) return;
    debugPrint('[Home] /add returned $result');
    if (result == null) {
      debugPrint('[Home] add cancelled, list unchanged');
      return;
    }
    setState(() => _tasks.add(result));
  }

  Future<void> _openDetail(int index) async {
    debugPrint('[Home] push /detail ${_tasks[index]}');
    final result = await Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder: (_) => DetailScreen(task: _tasks[index]),
        settings: const RouteSettings(name: '/detail'),
      ),
    );
    if (!mounted) return;
    debugPrint('[Home] /detail returned $result');
    if (result != true) {
      debugPrint('[Home] detail closed without change');
      return;
    }
    setState(() => _tasks[index] = _tasks[index].copyWith(done: true));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tasks · 67114587')),
      body: ListView.builder(
        itemCount: _tasks.length,
        itemBuilder: (context, index) {
          final task = _tasks[index];
          return ListTile(
            leading: Icon(
              task.done ? Icons.check_circle : Icons.radio_button_unchecked,
              color: task.done ? Colors.green : null,
            ),
            title: Text(
              task.title,
              style: TextStyle(
                decoration: task.done ? TextDecoration.lineThrough : null,
              ),
            ),
            subtitle: task.note.isEmpty ? null : Text(task.note),
            trailing: task.done ? const Chip(label: Text('Done')) : null,
            onTap: () => _openDetail(index),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _openAdd,
        tooltip: 'Add task',
        child: const Icon(Icons.add),
      ),
    );
  }
}
