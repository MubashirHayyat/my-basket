import '../../domain/entities/seller.dart';

/// Seller model extending Seller entity
class SellerModel extends Seller {
  const SellerModel({
    required super.id,
    required super.name,
    required super.description,
    required super.avatarUrl,
    required super.rating,
    required super.reviewCount,
    required super.productCount,
    required super.location,
    required super.joinedDate,
    required super.isVerified,
  });

  /// Create SellerModel from JSON
  factory SellerModel.fromJson(Map<String, dynamic> json) {
    return SellerModel(
      id: json['id'] as String,
      name: json['name'] as String,
      description: json['description'] as String,
      avatarUrl: json['avatarUrl'] as String,
      rating: (json['rating'] as num).toDouble(),
      reviewCount: json['reviewCount'] as int,
      productCount: json['productCount'] as int,
      location: json['location'] as String,
      joinedDate: DateTime.parse(json['joinedDate'] as String),
      isVerified: json['isVerified'] as bool,
    );
  }

  /// Convert SellerModel to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'avatarUrl': avatarUrl,
      'rating': rating,
      'reviewCount': reviewCount,
      'productCount': productCount,
      'location': location,
      'joinedDate': joinedDate.toIso8601String(),
      'isVerified': isVerified,
    };
  }

  /// Create SellerModel from Seller entity
  factory SellerModel.fromEntity(Seller seller) {
    return SellerModel(
      id: seller.id,
      name: seller.name,
      description: seller.description,
      avatarUrl: seller.avatarUrl,
      rating: seller.rating,
      reviewCount: seller.reviewCount,
      productCount: seller.productCount,
      location: seller.location,
      joinedDate: seller.joinedDate,
      isVerified: seller.isVerified,
    );
  }
}
