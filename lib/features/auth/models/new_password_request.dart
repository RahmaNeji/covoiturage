class NewPasswordRequest {
  final String emailOrPhone;
  final String newPassword;
  final String confirmPassword;

  NewPasswordRequest({
    required this.emailOrPhone,
    required this.newPassword,
    required this.confirmPassword,
  });

  Map<String, dynamic> toJson() {
    return {
      'emailOrPhone': emailOrPhone,
      'newPassword': newPassword,
      'confirmPassword': confirmPassword,
    };
  }
}