import '../entities/user.dart';
import '../../core/utils/result.dart';

/// Authentication repository interface
abstract class AuthRepository {
  /// Get current user
  Future<Result<User?>> getCurrentUser();

  /// Sign in with email and password
  Future<Result<User>> signIn(String email, String password);

  /// Sign up with name, email and password
  Future<Result<User>> signUp(String name, String email, String password);

  /// Sign out
  Future<Result<void>> signOut();

  /// Sign in as guest
  Future<Result<User>> signInAsGuest();
}

