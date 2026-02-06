import 'package:dartz/dartz.dart';
import '../../domain/entities/product.dart';
import '../../domain/repositories/favorites_repository.dart';
import '../../core/utils/result.dart';
import '../../core/errors/failures.dart';
import '../datasources/product_data_source.dart';

/// Favorites repository implementation (in-memory)
class FavoritesRepositoryImpl implements FavoritesRepository {
  final ProductDataSource productDataSource;
  final Set<String> _favoriteIds = {};

  FavoritesRepositoryImpl(this.productDataSource);

  @override
  Future<Result<List<Product>>> getFavorites() async {
    try {
      final allProducts = await productDataSource.getProducts();
      final favorites = allProducts
          .where((product) => _favoriteIds.contains(product.id))
          .toList();
      return Right(favorites);
    } on Failure catch (failure) {
      return Left(failure);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Result<void>> addToFavorites(String productId) async {
    try {
      _favoriteIds.add(productId);
      return const Right(null);
    } catch (e) {
      return Left(GeneralFailure(e.toString()));
    }
  }

  @override
  Future<Result<void>> removeFromFavorites(String productId) async {
    try {
      _favoriteIds.remove(productId);
      return const Right(null);
    } catch (e) {
      return Left(GeneralFailure(e.toString()));
    }
  }

  @override
  Future<Result<bool>> isFavorite(String productId) async {
    return Right(_favoriteIds.contains(productId));
  }
}

