import 'package:flutter/material.dart';

import '../models/task.dart';

class AddScreen extends StatefulWidget {
  const AddScreen({super.key});

  @override
  State<AddScreen> createState() => _AddScreenState();
}

class _AddScreenState extends State<AddScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _noteController = TextEditingController();

  @override
  void initState() {
    super.initState();
    debugPrint('[Add] initState');
  }

  @override
  void dispose() {
    _titleController.dispose();
    _noteController.dispose();
    debugPrint('[Add] dispose');
    super.dispose();
  }

  void _save() {
    if (!_formKey.currentState!.validate()) {
      debugPrint('[Add] validate failed');
      return;
    }
    final task = Task(
      title: _titleController.text.trim(),
      note: _noteController.text.trim(),
    );
    debugPrint('[Add] pop $task');
    Navigator.pop(context, task);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Add Task · 67114587')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextFormField(
                key: const Key('titleField'),
                controller: _titleController,
                autofocus: true,
                decoration: const InputDecoration(
                  labelText: 'ชื่อ task',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'กรุณาใส่ชื่อ task';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                key: const Key('noteField'),
                controller: _noteController,
                maxLines: 3,
                decoration: const InputDecoration(
                  labelText: 'รายละเอียด (ไม่บังคับ)',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 24),
              FilledButton.icon(
                onPressed: _save,
                icon: const Icon(Icons.save),
                label: const Text('Save'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
