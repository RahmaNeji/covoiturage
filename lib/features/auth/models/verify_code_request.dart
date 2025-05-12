class VerifyCodeRequest {
  final String code;
  final String emailOrPhone;

  VerifyCodeRequest({
    required this.code,
    required this.emailOrPhone,
  });

  Map<String, dynamic> toJson() {
    return {
      'code': code,
      'emailOrPhone': emailOrPhone,
    };
  }
}