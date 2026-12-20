import 'package:flutter/material.dart';

import '../models/task.dart';

class DetailScreen extends StatefulWidget {
  final Task task;

  const DetailScreen({super.key, required this.task});

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  @override
  void initState() {
    super.initState();
    debugPrint('[Detail] initState ${widget.task}');
  }

  @override
  void dispose() {
    debugPrint('[Detail] dispose');
    super.dispose();
  }

  void _markDone() {
    debugPrint('[Detail] pop true');
    Navigator.pop(context, true);
  }

  @override
  Widget build(BuildContext context) {
    final task = widget.task;
    final textTheme = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(title: const Text('Detail · 67114587')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(task.title, style: textTheme.headlineSmall),
            const SizedBox(height: 12),
            Text(
              task.note.isEmpty ? '(ไม่มีรายละเอียด)' : task.note,
              style: textTheme.bodyLarge,
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Icon(
                  task.done ? Icons.check_circle : Icons.pending_outlined,
                  color: task.done ? Colors.green : null,
                ),
                const SizedBox(width: 8),
                Text('สถานะ: ${task.done ? 'Done' : 'ยังไม่เสร็จ'}'),
              ],
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                onPressed: task.done ? null : _markDone,
                icon: const Icon(Icons.done),
                label: const Text('Mark as done'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
