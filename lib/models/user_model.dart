import 'dart:convert';

class UserModel {
  final int? userId;
  final String mobileNumber;
  final String password;
  final String createdAt;

  UserModel({
    this.userId,
    required this.mobileNumber,
    required this.password,
    required this.createdAt,
  });

  Map<String, dynamic> toMap() => {
    "phone": mobileNumber,
    "password": password,
    "created_at": createdAt

  };

  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      userId: map['user_id'],
      mobileNumber: map['phone'],
      password: map['password'],
      createdAt: map['created_at']
    );
  }
}
