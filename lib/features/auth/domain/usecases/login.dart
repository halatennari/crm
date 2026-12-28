import '../entities/auth_user.dart';
import '../repositories/auth_repository.dart';

class Login {
  final AuthRepository repository;
  Login(this.repository);

  Future<AuthUser> call(String email, String password) =>
      repository.login(email, password);
}