import 'package:flutter/material.dart';

enum UserRole { guest, client, admin }

class AuthProvider extends ChangeNotifier {
  UserRole _role = UserRole.guest;

  UserRole get role => _role;
  bool get isLoggedIn => _role != UserRole.guest;

  void login(String email) {
    _role = email.toLowerCase().contains('admin')
        ? UserRole.admin
        : UserRole.client;
    notifyListeners();
  }

  void logout() {
    _role = UserRole.guest;
    notifyListeners();
  }
}