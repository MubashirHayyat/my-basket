import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/datasources/product_data_source.dart';
import '../../data/datasources/category_data_source.dart';
import '../../data/datasources/seller_data_source.dart';
import '../../data/repositories/product_repository_impl.dart';
import '../../data/repositories/category_repository_impl.dart';
import '../../data/repositories/cart_repository_impl.dart';
import '../../data/repositories/favorites_repository_impl.dart';
import '../../data/repositories/seller_repository_impl.dart';
import '../../domain/repositories/product_repository.dart';
import '../../domain/repositories/category_repository.dart';
import '../../domain/repositories/cart_repository.dart';
import '../../domain/repositories/favorites_repository.dart';
import '../../domain/repositories/seller_repository.dart';

/// Product data source provider
final productDataSourceProvider = Provider<ProductDataSource>((ref) {
  return MockProductDataSource();
});

/// Category data source provider
final categoryDataSourceProvider = Provider<CategoryDataSource>((ref) {
  return MockCategoryDataSource();
});

/// Seller data source provider
final sellerDataSourceProvider = Provider<SellerDataSource>((ref) {
  return MockSellerDataSource();
});

/// Product repository provider
final productRepositoryProvider = Provider<ProductRepository>((ref) {
  final dataSource = ref.watch(productDataSourceProvider);
  return ProductRepositoryImpl(dataSource);
});

/// Category repository provider
final categoryRepositoryProvider = Provider<CategoryRepository>((ref) {
  final dataSource = ref.watch(categoryDataSourceProvider);
  return CategoryRepositoryImpl(dataSource);
});

/// Cart repository provider
final cartRepositoryProvider = Provider<CartRepository>((ref) {
  return CartRepositoryImpl();
});

/// Favorites repository provider
final favoritesRepositoryProvider = Provider<FavoritesRepository>((ref) {
  final productDataSource = ref.watch(productDataSourceProvider);
  return FavoritesRepositoryImpl(productDataSource);
});

/// Seller repository provider
final sellerRepositoryProvider = Provider<SellerRepository>((ref) {
  final dataSource = ref.watch(sellerDataSourceProvider);
  return SellerRepositoryImpl(dataSource);
});

