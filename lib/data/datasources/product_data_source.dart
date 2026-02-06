import 'dart:convert';
import 'package:flutter/services.dart';
import '../models/product_model.dart';
import '../../core/constants/app_constants.dart';
import '../../core/errors/failures.dart';

/// Product data source interface
abstract class ProductDataSource {
  Future<List<ProductModel>> getProducts();
  Future<ProductModel> getProductById(String id);
}

/// Mock product data source
class MockProductDataSource implements ProductDataSource {
  List<ProductModel>? _cachedProducts;

  @override
  Future<List<ProductModel>> getProducts() async {
    if (_cachedProducts != null) {
      return _cachedProducts!;
    }

    try {
      final String jsonString =
          await rootBundle.loadString(AppConstants.productsDataPath);
      final List<dynamic> jsonList = json.decode(jsonString);
      _cachedProducts = jsonList
          .map((json) => ProductModel.fromJson(json as Map<String, dynamic>))
          .toList();
      return _cachedProducts!;
    } catch (e) {
      throw ServerFailure('Failed to load products: $e');
    }
  }

  @override
  Future<ProductModel> getProductById(String id) async {
    final products = await getProducts();
    try {
      return products.firstWhere((product) => product.id == id);
    } catch (e) {
      throw ServerFailure('Product not found: $id');
    }
  }

  /// Search products
  Future<List<ProductModel>> searchProducts(String query) async {
    final products = await getProducts();
    final lowerQuery = query.toLowerCase();
    return products.where((product) {
      return product.name.toLowerCase().contains(lowerQuery) ||
          product.description.toLowerCase().contains(lowerQuery) ||
          product.tags.any((tag) => tag.toLowerCase().contains(lowerQuery));
    }).toList();
  }

  /// Filter by category
  Future<List<ProductModel>> filterByCategory(String categoryId) async {
    final products = await getProducts();
    return products
        .where((product) => product.categoryId == categoryId)
        .toList();
  }

  /// Filter by price range
  Future<List<ProductModel>> filterByPriceRange({
    double? minPrice,
    double? maxPrice,
  }) async {
    final products = await getProducts();
    return products.where((product) {
      if (minPrice != null && product.price < minPrice) return false;
      if (maxPrice != null && product.price > maxPrice) return false;
      return true;
    }).toList();
  }

  /// Get products by seller
  Future<List<ProductModel>> getProductsBySeller(String sellerId) async {
    final products = await getProducts();
    return products
        .where((product) => product.sellerId == sellerId)
        .toList();
  }
}

