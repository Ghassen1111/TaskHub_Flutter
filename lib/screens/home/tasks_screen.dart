import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/task_provider.dart';
import '../../models/task_model.dart';

class TasksScreen extends StatefulWidget {
  const TasksScreen({Key? key}) : super(key: key);

  @override
  State<TasksScreen> createState() => _TasksScreenState();
}

class _TasksScreenState extends State<TasksScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('📋 Mes Tâches'),
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(text: 'À faire'),
            Tab(text: 'En cours'),
            Tab(text: 'Terminé'),
          ],
        ),
      ),
      body: Consumer<TaskProvider>(
        builder: (context, taskProvider, _) {
          if (taskProvider.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (taskProvider.error != null) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.error_outline, size: 48, color: Colors.red),
                  const SizedBox(height: 16),
                  Text(taskProvider.error ?? 'Erreur'),
                ],
              ),
            );
          }

          final todoTasks = taskProvider.tasks
              .where((t) => t.status == TaskStatus.todo)
              .toList();
          final inProgressTasks = taskProvider.tasks
              .where((t) => t.status == TaskStatus.inProgress)
              .toList();
          final completedTasks = taskProvider.tasks
              .where((t) => t.status == TaskStatus.completed)
              .toList();

          return TabBarView(
            controller: _tabController,
            children: [
              _buildTaskList(todoTasks, context, taskProvider),
              _buildTaskList(inProgressTasks, context, taskProvider),
              _buildTaskList(completedTasks, context, taskProvider),
            ],
          );
        },
      ),
    );
  }

  Widget _buildTaskList(
      List<TaskModel> tasks, BuildContext context, TaskProvider taskProvider) {
    if (tasks.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.inbox_outlined, size: 64, color: Colors.grey[300]),
            const SizedBox(height: 16),
            const Text('Aucune tâche'),
          ],
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: tasks.length,
      itemBuilder: (context, index) {
        final task = tasks[index];
        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          child: ListTile(
            title: Text(task.title),
            subtitle: Text(task.description),
            trailing: Chip(
              label: Text(task.priority.toString().split('.').last),
              backgroundColor: task.priority == TaskPriority.high
                  ? Colors.red
                  : task.priority == TaskPriority.medium
                      ? Colors.orange
                      : Colors.green,
              labelStyle: const TextStyle(color: Colors.white),
            ),
            onTap: () {
              _showTaskDetailsDialog(context, task, taskProvider);
            },
          ),
        );
      },
    );
  }

  void _showTaskDetailsDialog(
      BuildContext context, TaskModel task, TaskProvider taskProvider) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Détails de la tâche'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Titre: ${task.title}'),
            const SizedBox(height: 8),
            Text('Description: ${task.description}'),
            const SizedBox(height: 8),
            Text('Priorité: ${task.priority.toString().split('.').last}'),
            const SizedBox(height: 8),
            Text('Statut: ${task.status.toString().split('.').last}'),
            const SizedBox(height: 16),
            const Text('Changer le statut :',
                style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              children: [
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.grey,
                  ),
                  onPressed: () async {
                    final updated = TaskModel(
                      id: task.id,
                      userId: task.userId,
                      title: task.title,
                      description: task.description,
                      priority: task.priority,
                      status: TaskStatus.todo,
                      dueDate: task.dueDate,
                      category: task.category,
                      createdAt: task.createdAt,
                    );
                    await taskProvider.updateTask(updated);
                    if (context.mounted) Navigator.pop(context);
                  },
                  child: const Text('À faire'),
                ),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.orange,
                  ),
                  onPressed: () async {
                    final updated = TaskModel(
                      id: task.id,
                      userId: task.userId,
                      title: task.title,
                      description: task.description,
                      priority: task.priority,
                      status: TaskStatus.inProgress,
                      dueDate: task.dueDate,
                      category: task.category,
                      createdAt: task.createdAt,
                    );
                    await taskProvider.updateTask(updated);
                    if (context.mounted) Navigator.pop(context);
                  },
                  child: const Text('En cours'),
                ),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                  ),
                  onPressed: () async {
                    final updated = TaskModel(
                      id: task.id,
                      userId: task.userId,
                      title: task.title,
                      description: task.description,
                      priority: task.priority,
                      status: TaskStatus.completed,
                      dueDate: task.dueDate,
                      category: task.category,
                      createdAt: task.createdAt,
                    );
                    await taskProvider.updateTask(updated);
                    if (context.mounted) Navigator.pop(context);
                  },
                  child: const Text('Terminé'),
                ),
              ],
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Fermer'),
          ),
        ],
      ),
    );
  }
}
