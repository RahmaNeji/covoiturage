import 'package:get/get.dart';
import 'package:covoiturage_mobile/core/enums/user_role.dart';

class UserRoleController extends GetxController {
  final _currentRole = UserRole.passager.obs;

  UserRole get currentRole => _currentRole.value;

  void setRole(UserRole role) {
    if (_currentRole.value != role) {
      _currentRole.value = role;
    }
  }

  bool get isPassager => _currentRole.value == UserRole.passager;
  bool get isConducteur => _currentRole.value == UserRole.conducteur;
}