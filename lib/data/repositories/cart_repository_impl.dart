import 'package:dartz/dartz.dart';
import '../../domain/entities/cart_item.dart';
import '../../domain/repositories/cart_repository.dart';
import '../../core/utils/result.dart';
import '../../core/errors/failures.dart';

/// Cart repository implementation (in-memory)
class CartRepositoryImpl implements CartRepository {
  final List<CartItem> _cartItems = [];

  @override
  Future<Result<List<CartItem>>> getCartItems() async {
    return Right(List.unmodifiable(_cartItems));
  }

  @override
  Future<Result<void>> addToCart(CartItem item) async {
    try {
      final index = _cartItems.indexWhere(
        (element) => element.product.id == item.product.id,
      );
      if (index != -1) {
        _cartItems[index] = _cartItems[index].copyWith(
          quantity: _cartItems[index].quantity + item.quantity,
        );
      } else {
        _cartItems.add(item);
      }
      return const Right(null);
    } catch (e) {
      return Left(GeneralFailure(e.toString()));
    }
  }

  @override
  Future<Result<void>> removeFromCart(String productId) async {
    try {
      _cartItems.removeWhere((item) => item.product.id == productId);
      return const Right(null);
    } catch (e) {
      return Left(GeneralFailure(e.toString()));
    }
  }

  @override
  Future<Result<void>> updateCartItemQuantity(
      String productId, int quantity) async {
    try {
      final index = _cartItems.indexWhere(
        (element) => element.product.id == productId,
      );
      if (index != -1) {
        if (quantity <= 0) {
          _cartItems.removeAt(index);
        } else {
          _cartItems[index] = _cartItems[index].copyWith(quantity: quantity);
        }
      }
      return const Right(null);
    } catch (e) {
      return Left(GeneralFailure(e.toString()));
    }
  }

  @override
  Future<Result<void>> clearCart() async {
    try {
      _cartItems.clear();
      return const Right(null);
    } catch (e) {
      return Left(GeneralFailure(e.toString()));
    }
  }

  @override
  Future<Result<double>> getCartTotal() async {
    try {
      final total = _cartItems.fold<double>(
        0.0,
        (sum, item) => sum + item.totalPrice,
      );
      return Right(total);
    } catch (e) {
      return Left(GeneralFailure(e.toString()));
    }
  }
}

