import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/theme_provider.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Paramètres'),
      ),
      body: Consumer<ThemeProvider>(
        builder: (context, themeProvider, _) {
          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              const _SectionTitle(title: 'Affichage'),
              SwitchListTile(
                title: const Text('Mode sombre'),
                subtitle: Text(
                  themeProvider.isDark
                      ? 'Mode Nuit activé'
                      : 'Mode Clair activé',
                ),
                value: themeProvider.isDark,
                onChanged: (value) => themeProvider.toggleTheme(value),
              ),
              const Divider(),
              const _SectionTitle(title: 'Notifications'),
              SwitchListTile(
                title: const Text('Notifications push'),
                subtitle: const Text('Recevoir les rappels de tâches'),
                value: true,
                onChanged: (_) {},
              ),
              const Divider(),
              const _SectionTitle(title: 'Infos'),
              ListTile(
                title: const Text('Langue'),
                subtitle: const Text('Français (TN)'),
                trailing: const Icon(Icons.chevron_right),
                onTap: () {},
              ),
              ListTile(
                title: const Text('À propos'),
                subtitle: const Text('Version 1.0.0 - TaskHub'),
                onTap: () {},
              ),
            ],
          );
        },
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final String title;
  const _SectionTitle({required this.title});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Text(
        title,
        style: Theme.of(context).textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
            ),
      ),
    );
  }
}
