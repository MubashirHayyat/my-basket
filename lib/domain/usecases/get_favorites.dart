import '../entities/product.dart';
import '../repositories/favorites_repository.dart';
import '../../core/utils/result.dart';

/// Use case to get favorite products
class GetFavorites {
  final FavoritesRepository repository;

  GetFavorites(this.repository);

  Future<Result<List<Product>>> call() async {
    return await repository.getFavorites();
  }
}

