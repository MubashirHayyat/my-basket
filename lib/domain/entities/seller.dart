import 'package:equatable/equatable.dart';

/// Seller entity
class Seller extends Equatable {
  final String id;
  final String name;
  final String description;
  final String avatarUrl;
  final double rating;
  final int reviewCount;
  final int productCount;
  final String location;
  final DateTime joinedDate;
  final bool isVerified;

  const Seller({
    required this.id,
    required this.name,
    required this.description,
    required this.avatarUrl,
    required this.rating,
    required this.reviewCount,
    required this.productCount,
    required this.location,
    required this.joinedDate,
    required this.isVerified,
  });

  @override
  List<Object?> get props => [
        id,
        name,
        description,
        avatarUrl,
        rating,
        reviewCount,
        productCount,
        location,
        joinedDate,
        isVerified,
      ];
}

