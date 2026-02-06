import '../../domain/entities/product.dart';

/// Product model extending Product entity
class ProductModel extends Product {
  const ProductModel({
    required super.id,
    required super.name,
    required super.description,
    required super.price,
    required super.imageUrl,
    required super.categoryId,
    required super.categoryName,
    required super.ecoScore,
    required super.material,
    required super.sellerId,
    required super.sellerName,
    required super.stock,
    required super.rating,
    required super.reviewCount,
    required super.tags,
    required super.createdAt,
  });

  /// Create ProductModel from JSON
  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['id'] as String,
      name: json['name'] as String,
      description: json['description'] as String,
      price: (json['price'] as num).toDouble(),
      imageUrl: json['imageUrl'] as String,
      categoryId: json['categoryId'] as String,
      categoryName: json['categoryName'] as String,
      ecoScore: (json['ecoScore'] as num).toDouble(),
      material: json['material'] as String,
      sellerId: json['sellerId'] as String,
      sellerName: json['sellerName'] as String,
      stock: json['stock'] as int,
      rating: (json['rating'] as num).toDouble(),
      reviewCount: json['reviewCount'] as int,
      tags: List<String>.from(json['tags'] as List),
      createdAt: DateTime.parse(json['createdAt'] as String),
    );
  }

  /// Convert ProductModel to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'price': price,
      'imageUrl': imageUrl,
      'categoryId': categoryId,
      'categoryName': categoryName,
      'ecoScore': ecoScore,
      'material': material,
      'sellerId': sellerId,
      'sellerName': sellerName,
      'stock': stock,
      'rating': rating,
      'reviewCount': reviewCount,
      'tags': tags,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  /// Create ProductModel from Product entity
  factory ProductModel.fromEntity(Product product) {
    return ProductModel(
      id: product.id,
      name: product.name,
      description: product.description,
      price: product.price,
      imageUrl: product.imageUrl,
      categoryId: product.categoryId,
      categoryName: product.categoryName,
      ecoScore: product.ecoScore,
      material: product.material,
      sellerId: product.sellerId,
      sellerName: product.sellerName,
      stock: product.stock,
      rating: product.rating,
      reviewCount: product.reviewCount,
      tags: product.tags,
      createdAt: product.createdAt,
    );
  }
}
