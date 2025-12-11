import 'package:flutter/material.dart';

class SharedTasksScreen extends StatelessWidget {
  const SharedTasksScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tâches Partagées'),
        elevation: 2,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.share_outlined, size: 80, color: colors.secondary),
            const SizedBox(height: 24),
            Text(
              'Pas encore de tâches partagées',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    color: colors.onSurfaceVariant,
                  ),
            ),
            const SizedBox(height: 8),
            Text(
              'Invitez votre équipe (Ons, Marwa, Seif…) pour co-suivre les actions.',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: Colors.grey[500],
                  ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            FilledButton.icon(
              icon: const Icon(Icons.person_add_alt),
              label: const Text('Partager une tâche'),
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Choisis une tâche puis ajoute les collaborateurs.'),
                  ),
                );
              },
            ),
            const SizedBox(height: 8),
            Text(
              'But : déléguer et suivre le travail commun.\nEx: “Sprint Sfax”, “Livraison Tunis”.',
              style: Theme.of(context).textTheme.bodySmall,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
