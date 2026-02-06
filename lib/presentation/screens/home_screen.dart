import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/constants/app_constants.dart';
import '../../core/utils/responsive.dart';
import '../providers/categories_provider.dart';
import '../providers/products_provider.dart';
import '../providers/favorites_provider.dart';
import '../providers/theme_provider.dart';
import '../widgets/category_chip.dart';
import '../widgets/product_card.dart';
import '../widgets/shimmer_loading.dart';
import '../widgets/responsive_widgets.dart';
import 'product_detail_screen.dart';
import 'products_list_screen.dart';

/// Home screen with categories and featured products
class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final categoriesAsync = ref.watch(categoriesProvider);
    final productsAsync = ref.watch(filteredProductsByCategoryProvider);
    final selectedCategory = ref.watch(selectedCategoryProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('MyBasket'),
        actions: [
          Consumer(
            builder: (context, ref, child) {
              final themeMode = ref.watch(themeModeProvider);
              return IconButton(
                icon: Icon(
                  themeMode == ThemeMode.dark
                      ? Icons.light_mode
                      : Icons.dark_mode,
                ),
                onPressed: () {
                  ref.read(themeModeProvider.notifier).toggleTheme();
                },
              );
            },
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          ref.invalidate(categoriesProvider);
          ref.invalidate(filteredProductsByCategoryProvider);
        },
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Categories Section
              ResponsivePadding(
                all: Responsive.getPadding(context),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ResponsiveText(
                      'Categories',
                      style: Theme.of(context).textTheme.headlineMedium,
                    ),
                    ResponsiveSizedBox(height: 16),
                    categoriesAsync.when(
                      data: (categories) => ResponsiveSizedBox(
                        height: 50,
                        child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          itemCount: categories.length,
                          itemBuilder: (context, index) {
                            final category = categories[index];
                            final isSelected = selectedCategory == category.id;
                            return ResponsivePadding(
                              right: 12,
                              child: CategoryChip(
                                category: category,
                                isSelected: isSelected,
                                onTap: () {
                                  ref.read(selectedCategoryProvider.notifier).state =
                                      isSelected ? null : category.id;
                                },
                              ),
                            );
                          },
                        ),
                      ),
                      loading: () => ResponsiveSizedBox(
                        height: 50,
                        child: const Center(child: CircularProgressIndicator()),
                      ),
                      error: (error, stack) => ResponsiveText('Error: $error'),
                    ),
                  ],
                ),
              ),
              // Products Section
              ResponsivePadding(
                all: Responsive.getPadding(context),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    ResponsiveText(
                      selectedCategory == null
                          ? 'Featured Products'
                          : 'Products',
                      style: Theme.of(context).textTheme.headlineMedium,
                    ),
                    TextButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const ProductsListScreen(),
                          ),
                        );
                      },
                      child: const Text('View All'),
                    ),
                  ],
                ),
              ),
              productsAsync.when(
                data: (products) {
                  if (products.isEmpty) {
                    return const Center(
                      child: Padding(
                        padding: EdgeInsets.all(32.0),
                        child: Text('No products found'),
                      ),
                    );
                  }
                  final displayProducts = products.take(6).toList();
                  return ResponsivePadding(
                    horizontal: Responsive.getPadding(context),
                    child: GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: Responsive.getProductsPerRow(context),
                        crossAxisSpacing: Responsive.spacing(16),
                        mainAxisSpacing: Responsive.spacing(16),
                        childAspectRatio: AppConstants.productCardAspectRatio,
                      ),
                      itemCount: displayProducts.length,
                      itemBuilder: (context, index) {
                        final product = displayProducts[index];
                        final isFavoriteAsync = ref.watch(isFavoriteProvider(product.id));
                        final isFavorite = isFavoriteAsync.value ?? false;
                        
                        return ProductCard(
                          product: product,
                          isFavorite: isFavorite,
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => ProductDetailScreen(
                                  productId: product.id,
                                ),
                              ),
                            );
                          },
                          onFavoriteTap: () {
                            ref.read(toggleFavoriteProvider(product.id));
                          },
                        );
                      },
                    ),
                  );
                },
                loading: () => Padding(
                  padding: const EdgeInsets.all(AppConstants.defaultPadding),
                  child: GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: Responsive.getProductsPerRow(context),
                      crossAxisSpacing: AppConstants.defaultPadding,
                      mainAxisSpacing: AppConstants.defaultPadding,
                      childAspectRatio: AppConstants.productCardAspectRatio,
                    ),
                    itemCount: 6,
                    itemBuilder: (context, index) => const ProductCardShimmer(),
                  ),
                ),
                error: (error, stack) => Center(
                  child: Padding(
                    padding: const EdgeInsets.all(32.0),
                    child: Text('Error: $error'),
                  ),
                ),
              ),
              const SizedBox(height: AppConstants.defaultPadding),
            ],
          ),
        ),
      ),
    );
  }
}

