import '../entities/seller.dart';
import '../../core/utils/result.dart';

/// Seller repository interface
abstract class SellerRepository {
  /// Get seller by ID
  Future<Result<Seller>> getSellerById(String id);
}

