import '../entities/cart_item.dart';
import '../repositories/cart_repository.dart';
import '../../core/utils/result.dart';

/// Use case to get cart items
class GetCartItems {
  final CartRepository repository;

  GetCartItems(this.repository);

  Future<Result<List<CartItem>>> call() async {
    return await repository.getCartItems();
  }
}

