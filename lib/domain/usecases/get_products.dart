import '../entities/product.dart';
import '../repositories/product_repository.dart';
import '../../core/utils/result.dart';

/// Use case to get all products
class GetProducts {
  final ProductRepository repository;

  GetProducts(this.repository);

  Future<Result<List<Product>>> call() async {
    return await repository.getProducts();
  }
}

