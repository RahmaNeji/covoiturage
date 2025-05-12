class User {
  final String? id;
  final String name;
  final String email;
  final String phone;
  final String? password;
  final String? verificationCode;
  final DateTime? createdAt;
  final bool isVerified;

  User({
    this.id,
    required this.name,
    required this.email,
    required this.phone,
    this.password,
    this.verificationCode,
    this.createdAt,
    this.isVerified = false,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'],
      name: json['name'],
      email: json['email'],
      phone: json['phone'],
      password: json['password'],
      verificationCode: json['verificationCode'],
      createdAt: json['createdAt'] != null ? DateTime.parse(json['createdAt']) : null,
      isVerified: json['isVerified'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'phone': phone,
      'password': password,
      'verificationCode': verificationCode,
      'createdAt': createdAt?.toIso8601String(),
      'isVerified': isVerified,
    };
  }
}