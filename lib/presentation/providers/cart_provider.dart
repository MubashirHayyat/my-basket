import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/entities/cart_item.dart';
import '../../domain/repositories/cart_repository.dart';
import 'repositories_provider.dart';

/// Cart items state notifier
class CartItemsNotifier extends StateNotifier<AsyncValue<List<CartItem>>> {
  final CartRepository _repository;

  CartItemsNotifier(this._repository) : super(const AsyncValue.loading()) {
    _loadCartItems();
  }

  Future<void> _loadCartItems() async {
    state = const AsyncValue.loading();
    try {
      final result = await _repository.getCartItems();
      state = result.fold(
        (failure) => AsyncValue.error(failure, StackTrace.current),
        (items) => AsyncValue.data(items),
      );
    } catch (e, stack) {
      state = AsyncValue.error(e, stack);
    }
  }

  Future<void> addToCart(CartItem item) async {
    try {
      final result = await _repository.addToCart(item);
      result.fold(
        (failure) => state = AsyncValue.error(failure, StackTrace.current),
        (_) => _loadCartItems(),
      );
    } catch (e, stack) {
      state = AsyncValue.error(e, stack);
    }
  }

  Future<void> removeFromCart(String productId) async {
    try {
      final result = await _repository.removeFromCart(productId);
      result.fold(
        (failure) => state = AsyncValue.error(failure, StackTrace.current),
        (_) => _loadCartItems(),
      );
    } catch (e, stack) {
      state = AsyncValue.error(e, stack);
    }
  }

  Future<void> updateQuantity(String productId, int quantity) async {
    try {
      final result = await _repository.updateCartItemQuantity(productId, quantity);
      result.fold(
        (failure) => state = AsyncValue.error(failure, StackTrace.current),
        (_) => _loadCartItems(),
      );
    } catch (e, stack) {
      state = AsyncValue.error(e, stack);
    }
  }

  Future<void> clearCart() async {
    try {
      final result = await _repository.clearCart();
      result.fold(
        (failure) => state = AsyncValue.error(failure, StackTrace.current),
        (_) => _loadCartItems(),
      );
    } catch (e, stack) {
      state = AsyncValue.error(e, stack);
    }
  }
}

/// Cart items provider
final cartItemsProvider = StateNotifierProvider<CartItemsNotifier, AsyncValue<List<CartItem>>>((ref) {
  final repository = ref.watch(cartRepositoryProvider);
  return CartItemsNotifier(repository);
});

/// Cart total provider
final cartTotalProvider = FutureProvider<double>((ref) async {
  final repository = ref.watch(cartRepositoryProvider);
  final result = await repository.getCartTotal();
  return result.fold(
    (failure) => 0.0,
    (total) => total,
  );
});

/// Cart count provider
final cartCountProvider = Provider<int>((ref) {
  final cartItems = ref.watch(cartItemsProvider);
  return cartItems.value?.length ?? 0;
});
