import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../core/constants/app_constants.dart';
import '../../core/theme/app_colors.dart';
import '../providers/cart_provider.dart';
import '../widgets/eco_button.dart';
import '../widgets/empty_state.dart';
import 'product_detail_screen.dart';

/// Cart screen with total calculation
class CartScreen extends ConsumerWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cartItemsAsync = ref.watch(cartItemsProvider);
    final cartTotalAsync = ref.watch(cartTotalProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Shopping Cart')),
      body: cartItemsAsync.when(
        data: (cartItems) {
          if (cartItems.isEmpty) {
            return EmptyState(
              icon: Icons.shopping_cart_outlined,
              title: 'Your cart is empty',
              message: 'Add some products to get started',
            );
          }

          return Column(
            children: [
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.all(AppConstants.defaultPadding),
                  itemCount: cartItems.length,
                  itemBuilder: (context, index) {
                    final cartItem = cartItems[index];
                    return Card(
                      margin: const EdgeInsets.only(bottom: AppConstants.defaultPadding),
                      child: ListTile(
                        contentPadding: const EdgeInsets.all(AppConstants.defaultPadding / 2),
                        leading: ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: Image.network(
                            cartItem.product.imageUrl,
                            width: 60,
                            height: 60,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) {
                              return Container(
                                width: 60,
                                height: 60,
                                color: Colors.grey[300],
                                child: const Icon(Icons.image_not_supported),
                              );
                            },
                          ),
                        ),
                        title: Text(cartItem.product.name),
                        subtitle: Text('\$${cartItem.product.price.toStringAsFixed(2)} each'),

                        trailing: Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                GestureDetector(
                                  onTap: () {
                                    if (cartItem.quantity > 1) {
                                      ref
                                          .read(cartItemsProvider.notifier)
                                          .updateQuantity(cartItem.product.id, cartItem.quantity - 1);
                                    } else {
                                      ref.read(cartItemsProvider.notifier).removeFromCart(cartItem.product.id);
                                    }
                                  },
                                  child: Icon(Icons.remove_circle_outline, size: 17.h),
                                ),

                                const SizedBox(width: 8),

                                Text('${cartItem.quantity}', style: Theme.of(context).textTheme.titleMedium),

                                const SizedBox(width: 8),

                                GestureDetector(
                                  onTap: () {
                                    ref
                                        .read(cartItemsProvider.notifier)
                                        .updateQuantity(cartItem.product.id, cartItem.quantity + 1);
                                  },
                                  child: Icon(Icons.add_circle_outline, size: 17.h),
                                ),
                              ],
                            ),
                            SizedBox(height: 4.h),
                            Text(
                              '\$${cartItem.totalPrice.toStringAsFixed(2)}',
                              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                fontSize: 14.sp,
                                color: AppColors.primaryGreen,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (_) => ProductDetailScreen(productId: cartItem.product.id)),
                          );
                        },
                      ),
                    );
                  },
                ),
              ),
              // Total Section
              Container(
                padding: const EdgeInsets.all(AppConstants.defaultPadding),
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.surface,
                  boxShadow: [
                    BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 4, offset: const Offset(0, -2)),
                  ],
                ),
                child: Column(
                  children: [
                    cartTotalAsync.when(
                      data: (total) => Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text('Total', style: Theme.of(context).textTheme.titleLarge),
                          Text(
                            '\$${total.toStringAsFixed(2)}',
                            style: Theme.of(context).textTheme.displaySmall?.copyWith(
                              color: AppColors.primaryGreen,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                      loading: () => const CircularProgressIndicator(),
                      error: (error, stack) => Text('Error: $error'),
                    ),
                    const SizedBox(height: AppConstants.defaultPadding),
                    EcoButton(
                      text: 'Checkout',
                      icon: Icons.payment,
                      onPressed: () {
                        ScaffoldMessenger.of(
                          context,
                        ).showSnackBar(const SnackBar(content: Text('Checkout feature coming soon!')));
                      },
                    ),
                  ],
                ),
              ),
            ],
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stack) => Center(
          child: Padding(padding: const EdgeInsets.all(32.0), child: Text('Error: $error')),
        ),
      ),
    );
  }
}
