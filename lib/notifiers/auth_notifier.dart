// lib/notifiers/auth_notifier.dart
import 'package:flutter/material.dart';
import '../models/user_model.dart';
import '../services/auth_service.dart';

class AuthNotifier with ChangeNotifier {
  final AuthService _authService = AuthService();
  UserModel? _currentUser;

  UserModel? get currentUser => _currentUser;
  bool get isAuthenticated => _currentUser != null;
  String get userRole => _currentUser?.role ?? 'Guest';
  String get userIdKey => _currentUser?.idKey ?? '';

  // Mencoba login
  void login(String username, String password) {
    _currentUser = _authService.login(username, password);
    notifyListeners();
  }

  // Logout
  void logout() {
    _authService.logout();
    _currentUser = null;
    notifyListeners();
  }
}