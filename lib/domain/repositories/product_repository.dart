import '../entities/product.dart';
import '../../core/utils/result.dart';

/// Product repository interface
abstract class ProductRepository {
  /// Get all products
  Future<Result<List<Product>>> getProducts();

  /// Get product by ID
  Future<Result<Product>> getProductById(String id);

  /// Search products
  Future<Result<List<Product>>> searchProducts(String query);

  /// Filter products by category
  Future<Result<List<Product>>> filterProductsByCategory(String categoryId);

  /// Filter products by price range
  Future<Result<List<Product>>> filterProductsByPriceRange({
    double? minPrice,
    double? maxPrice,
  });

  /// Get products by seller
  Future<Result<List<Product>>> getProductsBySeller(String sellerId);
}

