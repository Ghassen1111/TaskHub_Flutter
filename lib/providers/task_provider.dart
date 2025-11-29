import 'package:flutter/material.dart';
import '../services/firebase_service.dart';
import '../models/task_model.dart';

class TaskProvider extends ChangeNotifier {
  final FirebaseService _firebaseService = FirebaseService();

  List<TaskModel> _tasks = [];
  String? _error;
  bool _isLoading = false;

  List<TaskModel> get tasks => _tasks;
  String? get error => _error;
  bool get isLoading => _isLoading;

  Future<void> loadTasks(String userId) async {
    try {
      _isLoading = true;
      _error = null;
      notifyListeners();

      _tasks = await _firebaseService.getTasks(userId);

      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> createTask(TaskModel task) async {
    try {
      _isLoading = true;
      _error = null;
      notifyListeners();

      await _firebaseService.createTask(task);
      _tasks.add(task);

      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  Future<bool> updateTask(TaskModel task) async {
    try {
      _isLoading = true;
      _error = null;
      notifyListeners();

      await _firebaseService.updateTask(task);

      final index = _tasks.indexWhere((t) => t.id == task.id);
      if (index >= 0) {
        _tasks[index] = task;
      }

      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  Future<bool> deleteTask(String taskId) async {
    try {
      _isLoading = true;
      _error = null;
      notifyListeners();

      await _firebaseService.deleteTask(taskId);
      _tasks.removeWhere((t) => t.id == taskId);

      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  void clearError() {
    _error = null;
    notifyListeners();
  }
}
