import 'package:flutter/material.dart';

class SharedTasksScreen extends StatelessWidget {
  const SharedTasksScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tâches Partagées')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.share_outlined, size: 64, color: Colors.grey[300]),
            const SizedBox(height: 16),
            const Text('Aucune tâche partagée'),
          ],
        ),
      ),
    );
  }
}
