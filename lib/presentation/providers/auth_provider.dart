import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/entities/user.dart';
import '../../domain/repositories/auth_repository.dart';
import '../../domain/usecases/sign_in.dart';
import '../../domain/usecases/sign_up.dart';
import '../../data/repositories/auth_repository_impl.dart';

/// Auth repository provider
final authRepositoryProvider = Provider<AuthRepository>((ref) {
  return AuthRepositoryImpl();
});

/// Auth state notifier
class AuthNotifier extends StateNotifier<AsyncValue<User?>> {
  final AuthRepository _repository;

  AuthNotifier(this._repository) : super(const AsyncValue.loading()) {
    _checkAuthState();
  }

  Future<void> _checkAuthState() async {
    state = const AsyncValue.loading();
    try {
      final result = await _repository.getCurrentUser();
      result.fold(
        (failure) => state = AsyncValue.error(failure, StackTrace.current),
        (user) => state = AsyncValue.data(user),
      );
    } catch (e, stack) {
      state = AsyncValue.error(e, stack);
    }
  }

  Future<bool> signIn(String email, String password) async {
    try {
      state = const AsyncValue.loading();
      final useCase = SignIn(_repository);
      final result = await useCase(email, password);
      return result.fold(
        (failure) {
          state = AsyncValue.error(failure, StackTrace.current);
          return false;
        },
        (user) {
          state = AsyncValue.data(user);
          return true;
        },
      );
    } catch (e, stack) {
      state = AsyncValue.error(e, stack);
      return false;
    }
  }

  Future<bool> signUp(String name, String email, String password) async {
    try {
      state = const AsyncValue.loading();
      final useCase = SignUp(_repository);
      final result = await useCase(name, email, password);
      return result.fold(
        (failure) {
          state = AsyncValue.error(failure, StackTrace.current);
          return false;
        },
        (user) {
          state = AsyncValue.data(user);
          return true;
        },
      );
    } catch (e, stack) {
      state = AsyncValue.error(e, stack);
      return false;
    }
  }

  Future<void> signOut() async {
    try {
      final result = await _repository.signOut();
      result.fold(
        (failure) => state = AsyncValue.error(failure, StackTrace.current),
        (_) => state = const AsyncValue.data(null),
      );
    } catch (e, stack) {
      state = AsyncValue.error(e, stack);
    }
  }

  Future<void> signInAsGuest() async {
    try {
      state = const AsyncValue.loading();
      final result = await _repository.signInAsGuest();
      result.fold(
        (failure) => state = AsyncValue.error(failure, StackTrace.current),
        (user) => state = AsyncValue.data(user),
      );
    } catch (e, stack) {
      state = AsyncValue.error(e, stack);
    }
  }
}

/// Auth state provider
final authProvider = StateNotifierProvider<AuthNotifier, AsyncValue<User?>>((ref) {
  final repository = ref.watch(authRepositoryProvider);
  return AuthNotifier(repository);
});

/// Current user provider
final currentUserProvider = Provider<User?>((ref) {
  final authState = ref.watch(authProvider);
  return authState.value;
});

/// Is authenticated provider
final isAuthenticatedProvider = Provider<bool>((ref) {
  final user = ref.watch(currentUserProvider);
  return user != null;
});

