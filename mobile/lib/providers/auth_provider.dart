import 'package:flutter/material.dart';

enum UserRole { guest, client, admin }

class AuthProvider extends ChangeNotifier {
  UserRole _role = UserRole.guest;

  UserRole get role => _role;
  bool get isLoggedIn => _role != UserRole.guest;
}
