import 'package:dartz/dartz.dart';
import '../../domain/entities/user.dart';
import '../../domain/repositories/auth_repository.dart';
import '../../core/utils/result.dart';
import '../../core/errors/failures.dart';

/// Authentication repository implementation (mock)
class AuthRepositoryImpl implements AuthRepository {
  User? _currentUser;
  final Map<String, User> _users = {}; // Mock user database
  final Map<String, String> _passwords = {}; // Mock password storage

  @override
  Future<Result<User?>> getCurrentUser() async {
    return Right(_currentUser);
  }

  @override
  Future<Result<User>> signIn(String email, String password) async {
    try {
      // Mock validation - accept any email and password
      if (email.isEmpty || password.isEmpty) {
        return const Left(GeneralFailure('Email and password are required'));
      }

      // Find existing user or create new one
      User? existingUser;
      try {
        existingUser = _users.values.firstWhere((u) => u.email == email);
      } catch (e) {
        // User doesn't exist, will create new one
      }

      User user;
      if (existingUser != null) {
        // Use existing user
        user = existingUser;
      } else {
        // Create new user with the provided email
        user = User(
          id: DateTime.now().millisecondsSinceEpoch.toString(),
          name: email.split('@')[0], // Use email prefix as name
          email: email,
          createdAt: DateTime.now(),
        );
        _users[user.id] = user;
      }

      _currentUser = user;
      return Right(user);
    } catch (e) {
      return Left(GeneralFailure('Failed to sign in: ${e.toString()}'));
    }
  }

  @override
  Future<Result<User>> signUp(String name, String email, String password) async {
    try {
      // Mock validation
      if (name.isEmpty || email.isEmpty || password.isEmpty) {
        return const Left(GeneralFailure('All fields are required'));
      }

      if (password.length < 6) {
        return const Left(GeneralFailure('Password must be at least 6 characters'));
      }

      // Check if user already exists
      if (_users.values.any((u) => u.email == email)) {
        return const Left(GeneralFailure('Email already registered'));
      }

      // Create new user
      final newUser = User(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        name: name,
        email: email,
        createdAt: DateTime.now(),
      );

      _users[newUser.id] = newUser;
      _passwords[newUser.id] = password; // Store password (in real app, this would be hashed)
      _currentUser = newUser;
      return Right(newUser);
    } catch (e) {
      return Left(GeneralFailure('Failed to create account: ${e.toString()}'));
    }
  }

  @override
  Future<Result<void>> signOut() async {
    try {
      _currentUser = null;
      return const Right(null);
    } catch (e) {
      return Left(GeneralFailure('Failed to sign out'));
    }
  }

  @override
  Future<Result<User>> signInAsGuest() async {
    try {
      final guestUser = User(
        id: 'guest_${DateTime.now().millisecondsSinceEpoch}',
        name: 'Guest User',
        email: 'guest@mybasket.com',
        createdAt: DateTime.now(),
      );

      _currentUser = guestUser;
      return Right(guestUser);
    } catch (e) {
      return Left(GeneralFailure('Failed to sign in as guest'));
    }
  }
}
