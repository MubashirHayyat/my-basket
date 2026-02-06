import '../entities/category.dart';
import '../../core/utils/result.dart';

/// Category repository interface
abstract class CategoryRepository {
  /// Get all categories
  Future<Result<List<Category>>> getCategories();

  /// Get category by ID
  Future<Result<Category>> getCategoryById(String id);
}

