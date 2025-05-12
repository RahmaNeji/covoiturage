class ResetPasswordRequest {
  final String emailOrPhone;
  final String method; // 'email' or 'phone'

  ResetPasswordRequest({
    required this.emailOrPhone,
    required this.method,
  });

  Map<String, dynamic> toJson() {
    return {
      'emailOrPhone': emailOrPhone,
      'method': method,
    };
  }
}