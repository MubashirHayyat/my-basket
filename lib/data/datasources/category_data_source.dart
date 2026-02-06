import 'dart:convert';
import 'package:flutter/services.dart';
import '../models/category_model.dart';
import '../../core/constants/app_constants.dart';
import '../../core/errors/failures.dart';

/// Category data source interface
abstract class CategoryDataSource {
  Future<List<CategoryModel>> getCategories();
  Future<CategoryModel> getCategoryById(String id);
}

/// Mock category data source
class MockCategoryDataSource implements CategoryDataSource {
  List<CategoryModel>? _cachedCategories;

  @override
  Future<List<CategoryModel>> getCategories() async {
    if (_cachedCategories != null) {
      return _cachedCategories!;
    }

    try {
      final String jsonString =
          await rootBundle.loadString(AppConstants.categoriesDataPath);
      final List<dynamic> jsonList = json.decode(jsonString);
      _cachedCategories = jsonList
          .map((json) => CategoryModel.fromJson(json as Map<String, dynamic>))
          .toList();
      return _cachedCategories!;
    } catch (e) {
      throw ServerFailure('Failed to load categories: $e');
    }
  }

  @override
  Future<CategoryModel> getCategoryById(String id) async {
    final categories = await getCategories();
    try {
      return categories.firstWhere((category) => category.id == id);
    } catch (e) {
      throw ServerFailure('Category not found: $id');
    }
  }
}

