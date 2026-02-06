import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/entities/product.dart';
import '../../domain/usecases/get_products.dart';
import '../../domain/usecases/search_products.dart';
import '../../domain/usecases/get_product_by_id.dart';
import 'repositories_provider.dart';

/// Products provider
final productsProvider = FutureProvider<List<Product>>((ref) async {
  final repository = ref.watch(productRepositoryProvider);
  final useCase = GetProducts(repository);
  final result = await useCase();
  return result.fold(
    (failure) => throw failure,
    (products) => products,
  );
});

/// Product by ID provider
final productByIdProvider = FutureProvider.family<Product, String>((ref, id) async {
  final repository = ref.watch(productRepositoryProvider);
  final useCase = GetProductById(repository);
  final result = await useCase(id);
  return result.fold(
    (failure) => throw failure,
    (product) => product,
  );
});

/// Search query provider
final searchQueryProvider = StateProvider<String>((ref) => '');

/// Search results provider
final searchResultsProvider = FutureProvider<List<Product>>((ref) async {
  final query = ref.watch(searchQueryProvider);
  if (query.isEmpty) {
    return [];
  }
  final repository = ref.watch(productRepositoryProvider);
  final useCase = SearchProducts(repository);
  final result = await useCase(query);
  return result.fold(
    (failure) => throw failure,
    (products) => products,
  );
});

/// Selected category provider
final selectedCategoryProvider = StateProvider<String?>((ref) => null);

/// Filtered products by category provider
final filteredProductsByCategoryProvider = FutureProvider<List<Product>>((ref) async {
  final categoryId = ref.watch(selectedCategoryProvider);
  if (categoryId == null) {
    return ref.watch(productsProvider).value ?? [];
  }
  final repository = ref.watch(productRepositoryProvider);
  final result = await repository.filterProductsByCategory(categoryId);
  return result.fold(
    (failure) => throw failure,
    (products) => products,
  );
});

