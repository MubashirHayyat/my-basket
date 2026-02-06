import '../entities/product.dart';
import '../repositories/product_repository.dart';
import '../../core/utils/result.dart';

/// Use case to search products
class SearchProducts {
  final ProductRepository repository;

  SearchProducts(this.repository);

  Future<Result<List<Product>>> call(String query) async {
    return await repository.searchProducts(query);
  }
}

