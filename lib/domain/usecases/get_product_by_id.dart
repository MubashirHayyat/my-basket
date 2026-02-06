import '../entities/product.dart';
import '../repositories/product_repository.dart';
import '../../core/utils/result.dart';

/// Use case to get product by ID
class GetProductById {
  final ProductRepository repository;

  GetProductById(this.repository);

  Future<Result<Product>> call(String id) async {
    return await repository.getProductById(id);
  }
}

