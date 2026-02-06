import 'package:dartz/dartz.dart';
import '../../domain/entities/product.dart';
import '../../domain/repositories/product_repository.dart';
import '../../core/utils/result.dart';
import '../../core/errors/failures.dart';
import '../datasources/product_data_source.dart';

/// Product repository implementation
class ProductRepositoryImpl implements ProductRepository {
  final ProductDataSource dataSource;

  ProductRepositoryImpl(this.dataSource);

  @override
  Future<Result<List<Product>>> getProducts() async {
    try {
      final products = await dataSource.getProducts();
      return Right(products);
    } on Failure catch (failure) {
      return Left(failure);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Result<Product>> getProductById(String id) async {
    try {
      final product = await dataSource.getProductById(id);
      return Right(product);
    } on Failure catch (failure) {
      return Left(failure);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Result<List<Product>>> searchProducts(String query) async {
    try {
      final dataSourceImpl = dataSource as MockProductDataSource;
      final products = await dataSourceImpl.searchProducts(query);
      return Right(products);
    } on Failure catch (failure) {
      return Left(failure);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Result<List<Product>>> filterProductsByCategory(
      String categoryId) async {
    try {
      final dataSourceImpl = dataSource as MockProductDataSource;
      final products = await dataSourceImpl.filterByCategory(categoryId);
      return Right(products);
    } on Failure catch (failure) {
      return Left(failure);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Result<List<Product>>> filterProductsByPriceRange({
    double? minPrice,
    double? maxPrice,
  }) async {
    try {
      final dataSourceImpl = dataSource as MockProductDataSource;
      final products = await dataSourceImpl.filterByPriceRange(
        minPrice: minPrice,
        maxPrice: maxPrice,
      );
      return Right(products);
    } on Failure catch (failure) {
      return Left(failure);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Result<List<Product>>> getProductsBySeller(String sellerId) async {
    try {
      final dataSourceImpl = dataSource as MockProductDataSource;
      final products = await dataSourceImpl.getProductsBySeller(sellerId);
      return Right(products);
    } on Failure catch (failure) {
      return Left(failure);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}

