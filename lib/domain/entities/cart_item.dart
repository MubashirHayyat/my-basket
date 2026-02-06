import 'package:equatable/equatable.dart';
import 'product.dart';

/// Cart item entity
class CartItem extends Equatable {
  final Product product;
  final int quantity;

  const CartItem({
    required this.product,
    required this.quantity,
  });

  /// Get total price for this cart item
  double get totalPrice => product.price * quantity;

  /// Copy with method
  CartItem copyWith({
    Product? product,
    int? quantity,
  }) {
    return CartItem(
      product: product ?? this.product,
      quantity: quantity ?? this.quantity,
    );
  }

  @override
  List<Object?> get props => [product, quantity];
}

