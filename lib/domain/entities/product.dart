import 'package:equatable/equatable.dart';

/// Product entity
class Product extends Equatable {
  final String id;
  final String name;
  final String description;
  final double price;
  final String imageUrl;
  final String categoryId;
  final String categoryName;
  final double ecoScore; // 0-100
  final String material;
  final String sellerId;
  final String sellerName;
  final int stock;
  final double rating;
  final int reviewCount;
  final List<String> tags;
  final DateTime createdAt;

  const Product({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.imageUrl,
    required this.categoryId,
    required this.categoryName,
    required this.ecoScore,
    required this.material,
    required this.sellerId,
    required this.sellerName,
    required this.stock,
    required this.rating,
    required this.reviewCount,
    required this.tags,
    required this.createdAt,
  });

  /// Get eco score level
  String get ecoScoreLevel {
    if (ecoScore >= 80) return 'Excellent';
    if (ecoScore >= 60) return 'Good';
    if (ecoScore >= 40) return 'Fair';
    return 'Poor';
  }

  /// Check if product is in stock
  bool get isInStock => stock > 0;

  @override
  List<Object?> get props => [
        id,
        name,
        description,
        price,
        imageUrl,
        categoryId,
        categoryName,
        ecoScore,
        material,
        sellerId,
        sellerName,
        stock,
        rating,
        reviewCount,
        tags,
        createdAt,
      ];
}

