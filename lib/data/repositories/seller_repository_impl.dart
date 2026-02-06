import 'package:dartz/dartz.dart';
import '../../domain/entities/seller.dart';
import '../../domain/repositories/seller_repository.dart';
import '../../core/utils/result.dart';
import '../../core/errors/failures.dart';
import '../datasources/seller_data_source.dart';

/// Seller repository implementation
class SellerRepositoryImpl implements SellerRepository {
  final SellerDataSource dataSource;

  SellerRepositoryImpl(this.dataSource);

  @override
  Future<Result<Seller>> getSellerById(String id) async {
    try {
      final seller = await dataSource.getSellerById(id);
      return Right(seller);
    } on Failure catch (failure) {
      return Left(failure);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}

