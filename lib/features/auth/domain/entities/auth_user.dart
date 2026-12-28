import 'package:equatable/equatable.dart';

class AuthUser extends Equatable {
  final int id;
  final String role;
  const AuthUser({required this.id, required this.role});

  @override
  List<Object?> get props => [id, role];
}