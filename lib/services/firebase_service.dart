import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/user_model.dart';
import '../models/task_model.dart';

class FirebaseService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // ===== USER OPERATIONS =====
  Future<void> createUser(UserModel user) async {
    try {
      await _firestore.collection('users').doc(user.uid).set(user.toJson());
    } catch (e) {
      throw Exception('Erreur création utilisateur: $e');
    }
  }

  Future<UserModel> getUser(String uid) async {
    try {
      final doc = await _firestore.collection('users').doc(uid).get();
      if (doc.exists) {
        return UserModel.fromJson(doc.data()!);
      }
      throw Exception('Utilisateur non trouvé');
    } catch (e) {
      throw Exception('Erreur récupération utilisateur: $e');
    }
  }

  Future<void> updateUser(UserModel user) async {
    try {
      await _firestore.collection('users').doc(user.uid).update(user.toJson());
    } catch (e) {
      throw Exception('Erreur mise à jour utilisateur: $e');
    }
  }

  Future<List<UserModel>> getCollaborators(String userId) async {
    try {
      final doc = await _firestore.collection('users').doc(userId).get();
      List<String> collaboratorIds = List<String>.from(
        doc['collaborators'] ?? [],
      );

      List<UserModel> collaborators = [];
      for (String id in collaboratorIds) {
        final collab = await getUser(id);
        collaborators.add(collab);
      }
      return collaborators;
    } catch (e) {
      throw Exception('Erreur récupération collaborateurs: $e');
    }
  }

  // ===== TASK OPERATIONS =====
  Future<void> createTask(TaskModel task) async {
    try {
      await _firestore.collection('tasks').doc(task.id).set(task.toJson());
    } catch (e) {
      throw Exception('Erreur création tâche: $e');
    }
  }

  Future<List<TaskModel>> getTasks(String userId) async {
    try {
      final snapshot = await _firestore
          .collection('tasks')
          .where('userId', isEqualTo: userId)
          .get();

      return snapshot.docs
          .map((doc) => TaskModel.fromJson(doc.data()))
          .toList();
    } catch (e) {
      throw Exception('Erreur récupération tâches: $e');
    }
  }

  Future<TaskModel> getTask(String taskId) async {
    try {
      final doc = await _firestore.collection('tasks').doc(taskId).get();
      if (doc.exists) {
        return TaskModel.fromJson(doc.data()!);
      }
      throw Exception('Tâche non trouvée');
    } catch (e) {
      throw Exception('Erreur récupération tâche: $e');
    }
  }

  Future<void> updateTask(TaskModel task) async {
    try {
      await _firestore.collection('tasks').doc(task.id).update(task.toJson());
    } catch (e) {
      throw Exception('Erreur mise à jour tâche: $e');
    }
  }

  Future<void> deleteTask(String taskId) async {
    try {
      await _firestore.collection('tasks').doc(taskId).delete();
    } catch (e) {
      throw Exception('Erreur suppression tâche: $e');
    }
  }
}
