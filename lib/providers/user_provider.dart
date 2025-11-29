import 'package:flutter/material.dart';
import '../services/firebase_service.dart';
import '../models/user_model.dart';

class UserProvider extends ChangeNotifier {
  final FirebaseService _firebaseService = FirebaseService();

  UserModel? _user;
  List<UserModel> _collaborators = [];
  String? _error;
  bool _isLoading = false;

  UserModel? get user => _user;
  List<UserModel> get collaborators => _collaborators;
  String? get error => _error;
  bool get isLoading => _isLoading;

  Future<void> loadUser(String userId) async {
    try {
      _isLoading = true;
      _error = null;
      notifyListeners();

      _user = await _firebaseService.getUser(userId);

      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> updateUser(UserModel user) async {
    try {
      _isLoading = true;
      _error = null;
      notifyListeners();

      await _firebaseService.updateUser(user);
      _user = user;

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

  Future<void> loadCollaborators(String userId) async {
    try {
      _isLoading = true;
      _error = null;
      notifyListeners();

      _collaborators = await _firebaseService.getCollaborators(userId);

      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }

  void clearError() {
    _error = null;
    notifyListeners();
  }
}
