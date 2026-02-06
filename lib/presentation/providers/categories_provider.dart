import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/entities/category.dart';
import '../../domain/usecases/get_categories.dart';
import 'repositories_provider.dart';

/// Categories provider
final categoriesProvider = FutureProvider<List<Category>>((ref) async {
  final repository = ref.watch(categoryRepositoryProvider);
  final useCase = GetCategories(repository);
  final result = await useCase();
  return result.fold(
    (failure) => throw failure,
    (categories) => categories,
  );
});

