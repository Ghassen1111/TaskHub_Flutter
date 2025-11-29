import 'package:flutter/material.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Paramètres')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          ListTile(
            title: const Text('Notifications'),
            trailing: Switch(value: true, onChanged: (_) {}),
          ),
          ListTile(
            title: const Text('Thème sombre'),
            trailing: Switch(value: false, onChanged: (_) {}),
          ),
          ListTile(
            title: const Text('Langue'),
            subtitle: const Text('Français'),
            onTap: () {},
          ),
          ListTile(
            title: const Text('À propos'),
            subtitle: const Text('Version 1.0.0'),
            onTap: () {},
          ),
        ],
      ),
    );
  }
}
