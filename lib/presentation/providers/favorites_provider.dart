import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/entities/product.dart';
import '../../domain/usecases/get_favorites.dart';
import 'repositories_provider.dart';

/// Favorites provider
final favoritesProvider = FutureProvider<List<Product>>((ref) async {
  final repository = ref.watch(favoritesRepositoryProvider);
  final useCase = GetFavorites(repository);
  final result = await useCase();
  return result.fold(
    (failure) => throw failure,
    (products) => products,
  );
});

/// Check if product is favorite provider
final isFavoriteProvider = FutureProvider.family<bool, String>((ref, productId) async {
  final repository = ref.watch(favoritesRepositoryProvider);
  final result = await repository.isFavorite(productId);
  return result.fold(
    (failure) => false,
    (isFavorite) => isFavorite,
  );
});

/// Toggle favorite function
Future<void> toggleFavorite(WidgetRef ref, String productId) async {
  final repository = ref.read(favoritesRepositoryProvider);
  final isFavoriteResult = await repository.isFavorite(productId);
  final isFavorite = isFavoriteResult.fold(
    (failure) => false,
    (value) => value,
  );
  
  final result = isFavorite
      ? await repository.removeFromFavorites(productId)
      : await repository.addToFavorites(productId);
  
  result.fold(
    (failure) => throw failure,
    (_) {
      ref.invalidate(favoritesProvider);
      ref.invalidate(isFavoriteProvider(productId));
    },
  );
}

/// Toggle favorite provider (for compatibility)
final toggleFavoriteProvider = FutureProvider.family<void, String>((ref, productId) async {
  final repository = ref.read(favoritesRepositoryProvider);
  final isFavoriteResult = await repository.isFavorite(productId);
  final isFavorite = isFavoriteResult.fold(
    (failure) => false,
    (value) => value,
  );
  
  final result = isFavorite
      ? await repository.removeFromFavorites(productId)
      : await repository.addToFavorites(productId);
  
  result.fold(
    (failure) => throw failure,
    (_) {
      ref.invalidate(favoritesProvider);
      ref.invalidate(isFavoriteProvider(productId));
    },
  );
});
