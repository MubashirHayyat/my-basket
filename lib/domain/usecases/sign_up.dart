import '../entities/user.dart';
import '../repositories/auth_repository.dart';
import '../../core/utils/result.dart';

/// Use case to sign up
class SignUp {
  final AuthRepository repository;

  SignUp(this.repository);

  Future<Result<User>> call(String name, String email, String password) async {
    return await repository.signUp(name, email, password);
  }
}

