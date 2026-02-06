import '../entities/category.dart';
import '../repositories/category_repository.dart';
import '../../core/utils/result.dart';

/// Use case to get all categories
class GetCategories {
  final CategoryRepository repository;

  GetCategories(this.repository);

  Future<Result<List<Category>>> call() async {
    return await repository.getCategories();
  }
}

