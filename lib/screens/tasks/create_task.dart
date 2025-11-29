import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';
import 'package:provider/provider.dart';
import '../../providers/auth_provider.dart';
import '../../providers/task_provider.dart';
import '../../models/task_model.dart';

class CreateTaskScreen extends StatefulWidget {
  const CreateTaskScreen({Key? key}) : super(key: key);

  @override
  State<CreateTaskScreen> createState() => _CreateTaskScreenState();
}

class _CreateTaskScreenState extends State<CreateTaskScreen> {
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();
  TaskPriority _selectedPriority = TaskPriority.medium;
  TaskStatus _selectedStatus = TaskStatus.todo;

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Créer une tâche')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _titleController,
              decoration: InputDecoration(
                labelText: 'Titre',
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _descriptionController,
              maxLines: 4,
              decoration: InputDecoration(
                labelText: 'Description',
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              ),
            ),
            const SizedBox(height: 16),
            DropdownButton<TaskPriority>(
              value: _selectedPriority,
              isExpanded: true,
              onChanged: (TaskPriority? newValue) {
                setState(() => _selectedPriority = newValue ?? TaskPriority.medium);
              },
              items: TaskPriority.values.map((priority) {
                return DropdownMenuItem<TaskPriority>(
                  value: priority,
                  child: Text(priority.toString().split('.').last),
                );
              }).toList(),
            ),
            const SizedBox(height: 16),
            DropdownButton<TaskStatus>(
              value: _selectedStatus,
              isExpanded: true,
              onChanged: (TaskStatus? newValue) {
                setState(() => _selectedStatus = newValue ?? TaskStatus.todo);
              },
              items: TaskStatus.values.map((status) {
                return DropdownMenuItem<TaskStatus>(
                  value: status,
                  child: Text(status.toString().split('.').last),
                );
              }).toList(),
            ),
            const SizedBox(height: 32),
            Consumer2<AuthProvider, TaskProvider>(
              builder: (context, authProvider, taskProvider, _) {
                return SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: taskProvider.isLoading
                        ? null
                        : () async {
                            const uuid = Uuid();
                            final newTask = TaskModel(
                              id: uuid.v4(),
                              userId: authProvider.currentUser!.uid,
                              title: _titleController.text,
                              description: _descriptionController.text,
                              priority: _selectedPriority,
                              status: _selectedStatus,
                              dueDate: DateTime.now().add(const Duration(days: 7)),
                              category: 'General',
                              createdAt: DateTime.now(),
                            );

                            await taskProvider.createTask(newTask);
                            if (mounted) Navigator.pop(context);
                          },
                    child: taskProvider.isLoading
                        ? const CircularProgressIndicator()
                        : const Text('Créer la tâche'),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
