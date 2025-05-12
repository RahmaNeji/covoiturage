import 'package:covoiturage_mobile/features/auth/models/user_model.dart';

class AuthResponse {
  final User? user;
  final String? token;
  final String? message;
  final bool success;

  AuthResponse({
    this.user,
    this.token,
    this.message,
    required this.success,
  });

  factory AuthResponse.fromJson(Map<String, dynamic> json) {
    return AuthResponse(
      user: json['user'] != null ? User.fromJson(json['user']) : null,
      token: json['token'],
      message: json['message'],
      success: json['success'] ?? false,
    );
  }
}