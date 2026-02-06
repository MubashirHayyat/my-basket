import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shimmer/shimmer.dart';
import '../../domain/entities/product.dart';
import '../../core/theme/app_colors.dart';
import '../../core/constants/app_constants.dart';
import 'eco_badge.dart';

/// Reusable product card widget with animations
class ProductCard extends StatefulWidget {
  final Product product;
  final VoidCallback? onTap;
  final VoidCallback? onFavoriteTap;
  final bool isFavorite;

  const ProductCard({super.key, required this.product, this.onTap, this.onFavoriteTap, this.isFavorite = false});

  @override
  State<ProductCard> createState() => _ProductCardState();
}

class _ProductCardState extends State<ProductCard> with SingleTickerProviderStateMixin {
  late AnimationController _favoriteController;
  bool _isFavorite = false;

  @override
  void initState() {
    super.initState();
    _isFavorite = widget.isFavorite;
    _favoriteController = AnimationController(duration: const Duration(milliseconds: 300), vsync: this);
  }

  @override
  void didUpdateWidget(ProductCard oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.isFavorite != widget.isFavorite) {
      _isFavorite = widget.isFavorite;
      if (_isFavorite) {
        _favoriteController.forward().then((_) {
          _favoriteController.reverse();
        });
      }
    }
  }

  @override
  void dispose() {
    _favoriteController.dispose();
    super.dispose();
  }

  void _handleFavoriteTap() {
    setState(() {
      _isFavorite = !_isFavorite;
    });
    if (_isFavorite) {
      _favoriteController.forward().then((_) {
        _favoriteController.reverse();
      });
    }
    widget.onFavoriteTap?.call();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      clipBehavior: Clip.antiAlias,
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppConstants.defaultBorderRadius)),
      child: InkWell(
        onTap: widget.onTap,
        borderRadius: BorderRadius.circular(AppConstants.defaultBorderRadius),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            // Product Image
            Stack(
              children: [
                Hero(
                  tag: 'product_image_${widget.product.id}',
                  child: CachedNetworkImage(
                    height: 110.h,
                    width: double.infinity,
                    imageUrl: widget.product.imageUrl,
                    fit: BoxFit.cover,
                    placeholder: (context, url) => Shimmer.fromColors(
                      baseColor: Colors.grey[300]!,
                      highlightColor: Colors.grey[100]!,
                      child: Container(color: Colors.white),
                    ),
                    errorWidget: (context, url, error) =>
                        Container(color: Colors.grey[300], child: const Icon(Icons.image_not_supported)),
                  ),
                ),
                // Eco Badge
                Positioned(top: 8, left: 8, child: EcoBadge(score: widget.product.ecoScore)),
                // Favorite Button with Pulse Animation
                if (widget.onFavoriteTap != null)
                  Positioned(
                    top: 8,
                    right: 8,
                    child: GestureDetector(
                      onTap: _handleFavoriteTap,
                      child: AnimatedBuilder(
                        animation: _favoriteController,
                        builder: (context, child) {
                          return Transform.scale(
                            scale: 1.0 + (_favoriteController.value * 0.3),
                            child: Container(
                              padding: const EdgeInsets.all(6),
                              decoration: BoxDecoration(
                                color: theme.scaffoldBackgroundColor.withOpacity(0.9),
                                shape: BoxShape.circle,
                              ),
                              child: Icon(
                                _isFavorite ? Icons.favorite : Icons.favorite_border,
                                color: _isFavorite ? Colors.red : theme.iconTheme.color,
                                size: 20,
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ),
              ],
            ),
            // Product Info
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Product Name
                  Text(
                    widget.product.name,
                    style: theme.textTheme.titleMedium?.copyWith(fontSize: 14),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  // Price
                  Text(
                    '\$${widget.product.price.toStringAsFixed(2)}',
                    style: theme.textTheme.titleMedium?.copyWith(
                      color: AppColors.primaryGreen,
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  // const SizedBox(height: 4),
                  // Rating and Stock
                  Row(
                    children: [
                      const Icon(Icons.star, size: 12, color: Colors.amber),
                      const SizedBox(width: 4),
                      Text('${widget.product.rating}', style: theme.textTheme.bodySmall?.copyWith(fontSize: 11)),
                      const SizedBox(width: 6),
                      Flexible(
                        child: Text(
                          '(${widget.product.reviewCount})',
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: theme.textTheme.bodySmall?.color?.withOpacity(0.6),
                            fontSize: 11,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      if (!widget.product.isInStock)
                        Flexible(
                          child: Text(
                            'Out',
                            style: theme.textTheme.bodySmall?.copyWith(color: AppColors.error, fontSize: 10),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
