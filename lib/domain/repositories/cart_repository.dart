import '../entities/cart_item.dart';
import '../../core/utils/result.dart';

/// Cart repository interface
abstract class CartRepository {
  /// Get all cart items
  Future<Result<List<CartItem>>> getCartItems();

  /// Add item to cart
  Future<Result<void>> addToCart(CartItem item);

  /// Remove item from cart
  Future<Result<void>> removeFromCart(String productId);

  /// Update cart item quantity
  Future<Result<void>> updateCartItemQuantity(String productId, int quantity);

  /// Clear cart
  Future<Result<void>> clearCart();

  /// Get cart total
  Future<Result<double>> getCartTotal();
}

