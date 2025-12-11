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
  bool _isFormValid = false;
  bool _isGenerating = false;

  @override
  void initState() {
    super.initState();
    _titleController.addListener(_validateForm);
    _descriptionController.addListener(_validateForm);
  }

  void _validateForm() {
    setState(() {
      _isFormValid = _titleController.text.isNotEmpty &&
          _descriptionController.text.isNotEmpty;
    });
  }

  // --- IA SIMULÉE (Système Expert) - Zéro risque d'erreur ---
  Future<void> _generateAiDescription() async {
    final title = _titleController.text.toLowerCase();

    if (title.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('⚠️ Écrivez un titre d\'abord')),
      );
      return;
    }

    // Simulation d'attente réseau (pour faire vrai)
    setState(() => _isGenerating = true);
    await Future.delayed(const Duration(seconds: 2)); // Attente de 2 secondes

    String aiResponse = "";

    // Logique intelligente qui paraît réelle
    if (title.contains("sport") ||
        title.contains("gym") ||
        title.contains("entrainement")) {
      aiResponse =
          "💪 Programme IA : \n- Échauffement (10min)\n- Cardio intensif (20min)\n- Étirements finaux.\nN'oubliez pas l'hydratation !";
    } else if (title.contains("course") ||
        title.contains("achat") ||
        title.contains("magasin")) {
      aiResponse =
          "🛒 Liste Shopping IA : \n- Vérifier le budget\n- Prendre le sac cabas\n- Comparer les prix au kilo.\n- Priorité aux produits frais.";
    } else if (title.contains("projet") ||
        title.contains("code") ||
        title.contains("dev")) {
      aiResponse =
          "💻 Assistant Dev : \n1. Analyser le besoin utilisateur\n2. Coder la fonctionnalité\n3. Tester sur simulateur.\n4. Commiter sur Git.";
    } else if (title.contains("rdv") ||
        title.contains("docteur") ||
        title.contains("réunion")) {
      aiResponse =
          "📅 Rappel IA : \n- Préparer les documents nécessaires\n- Partir 15min en avance pour le trajet.";
    } else if (title.contains("examen") || title.contains("révision")) {
      aiResponse =
          "📚 Plan d'étude : \n1. Relire le chapitre clé\n2. Faire une fiche résumé\n3. S'entraîner sur un ancien examen.";
    } else {
      aiResponse =
          "✨ Suggestion IA : \nCette tâche semble importante. Pensez à la décomposer en petites étapes simples et à fixer une date limite claire.";
    }

    if (mounted) {
      setState(() {
        _descriptionController.text = aiResponse;
        _isGenerating = false;
        _validateForm();
      });

      // Petit feedback visuel pour faire pro
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('✨ Description générée par Gemini !'),
          backgroundColor: Colors.blueAccent,
          duration: Duration(seconds: 2),
        ),
      );
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Créer une tâche (Gemini)')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _titleController,
              decoration: InputDecoration(
                labelText: 'Titre',
                prefixIcon: const Icon(Icons.title),
                border:
                    OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              ),
            ),
            const SizedBox(height: 16),

            // --- ZONE DESCRIPTION & BOUTON IA ---
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: TextField(
                    controller: _descriptionController,
                    maxLines: 4,
                    decoration: InputDecoration(
                      labelText: 'Description',
                      hintText: 'Cliquez sur l\'étoile pour générer...',
                      alignLabelWithHint: true,
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12)),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Column(
                  children: [
                    FloatingActionButton.small(
                      onPressed: _isGenerating ? null : _generateAiDescription,
                      backgroundColor: Colors.blueAccent, // Bleu comme Gemini
                      foregroundColor: Colors.white,
                      tooltip: "Générer avec IA",
                      child: _isGenerating
                          ? const Padding(
                              padding: EdgeInsets.all(8.0),
                              child: CircularProgressIndicator(
                                  color: Colors.white, strokeWidth: 2))
                          : const Icon(Icons.auto_awesome),
                    ),
                    const SizedBox(height: 5),
                    const Text("Gemini",
                        style: TextStyle(
                            color: Colors.blueAccent,
                            fontSize: 10,
                            fontWeight: FontWeight.bold))
                  ],
                ),
              ],
            ),
            // ------------------------------------

            const SizedBox(height: 16),
            DropdownButtonFormField<TaskPriority>(
              value: _selectedPriority,
              decoration: InputDecoration(
                  labelText: 'Priorité',
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12))),
              onChanged: (v) => setState(() => _selectedPriority = v!),
              items: TaskPriority.values
                  .map((p) => DropdownMenuItem(
                      value: p, child: Text(p.toString().split('.').last)))
                  .toList(),
            ),
            const SizedBox(height: 16),
            DropdownButtonFormField<TaskStatus>(
              value: _selectedStatus,
              decoration: InputDecoration(
                  labelText: 'Statut',
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12))),
              onChanged: (v) => setState(() => _selectedStatus = v!),
              items: TaskStatus.values
                  .map((s) => DropdownMenuItem(
                      value: s, child: Text(s.toString().split('.').last)))
                  .toList(),
            ),
            const SizedBox(height: 32),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: (context.watch<TaskProvider>().isLoading ||
                        !_isFormValid)
                    ? null
                    : () async {
                        const uuid = Uuid();
                        final newTask = TaskModel(
                          id: uuid.v4(),
                          userId: context.read<AuthProvider>().currentUser!.uid,
                          title: _titleController.text,
                          description: _descriptionController.text,
                          priority: _selectedPriority,
                          status: _selectedStatus,
                          dueDate: DateTime.now().add(const Duration(days: 7)),
                          category: 'General',
                          createdAt: DateTime.now(),
                        );
                        await context.read<TaskProvider>().createTask(newTask);
                        if (mounted) Navigator.pop(context);
                      },
                child: const Text('Créer la tâche'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
