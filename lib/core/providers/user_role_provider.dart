import 'package:flutter/material.dart';
import 'package:covoiturage_mobile/core/enums/user_role.dart';

class UserRoleProvider extends ChangeNotifier {
  UserRole _currentRole = UserRole.passager;

  UserRole get currentRole => _currentRole;

  void setRole(UserRole role) {
    _currentRole = role;
    notifyListeners();
  }
}
