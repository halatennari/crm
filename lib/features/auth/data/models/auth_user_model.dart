import '../../domain/entities/auth_user.dart';

class AuthUserModel extends AuthUser {
  const AuthUserModel({required super.id, required super.role});

  factory AuthUserModel.fromJson(Map<String, dynamic> json) => AuthUserModel(
        id: json['id'] as int,
        role: json['role'] as String,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'role': role,
      };
}