import '../entities/product.dart';
import '../../core/utils/result.dart';

/// Favorites repository interface
abstract class FavoritesRepository {
  /// Get all favorite products
  Future<Result<List<Product>>> getFavorites();

  /// Add product to favorites
  Future<Result<void>> addToFavorites(String productId);

  /// Remove product from favorites
  Future<Result<void>> removeFromFavorites(String productId);

  /// Check if product is favorite
  Future<Result<bool>> isFavorite(String productId);
}

