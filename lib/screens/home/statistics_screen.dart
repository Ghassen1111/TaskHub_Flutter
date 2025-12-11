import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/task_provider.dart';
import '../../models/task_model.dart';

class StatisticsScreen extends StatelessWidget {
  const StatisticsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Builder(
          builder: (context) => IconButton(
            icon: const Icon(Icons.menu),
            onPressed: () {
              Scaffold.of(context).openDrawer();
            },
            tooltip: 'Ouvrir le menu',
          ),
        ),
        title: const Text('📊 Statistiques'),
        elevation: 2,
      ),
      body: Consumer<TaskProvider>(
        builder: (context, taskProvider, _) {
          final tasks = taskProvider.tasks;
          final total = tasks.length;
          final completed = tasks
              .where((t) => t.status == TaskStatus.completed)
              .length;
          final inProgress = tasks
              .where((t) => t.status == TaskStatus.inProgress)
              .length;
          final todo = tasks.where((t) => t.status == TaskStatus.todo).length;

          final highPriority = tasks
              .where((t) => t.priority == TaskPriority.high)
              .length;
          final mediumPriority = tasks
              .where((t) => t.priority == TaskPriority.medium)
              .length;
          final lowPriority = tasks
              .where((t) => t.priority == TaskPriority.low)
              .length;

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Résumé des tâches',
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
                const SizedBox(height: 16),
                _buildStatCard(
                  title: 'Total',
                  count: total,
                  color: Colors.blue,
                ),
                _buildStatCard(
                  title: 'À faire',
                  count: todo,
                  color: Colors.grey,
                ),
                _buildStatCard(
                  title: 'En cours',
                  count: inProgress,
                  color: Colors.orange,
                ),
                _buildStatCard(
                  title: 'Terminé',
                  count: completed,
                  color: Colors.green,
                ),
                const SizedBox(height: 32),
                Text(
                  'Par priorité',
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
                const SizedBox(height: 16),
                _buildStatCard(
                  title: 'Haute priorité',
                  count: highPriority,
                  color: Colors.red,
                ),
                _buildStatCard(
                  title: 'Priorité moyenne',
                  count: mediumPriority,
                  color: Colors.amber,
                ),
                _buildStatCard(
                  title: 'Basse priorité',
                  count: lowPriority,
                  color: Colors.green,
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildStatCard({
    required String title,
    required int count,
    required Color color,
  }) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(title),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: color,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                count.toString(),
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
