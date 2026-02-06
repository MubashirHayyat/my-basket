import 'package:equatable/equatable.dart';

/// Category entity
class Category extends Equatable {
  final String id;
  final String name;
  final String description;
  final String icon;
  final int productCount;

  const Category({
    required this.id,
    required this.name,
    required this.description,
    required this.icon,
    required this.productCount,
  });

  @override
  List<Object?> get props => [id, name, description, icon, productCount];
}

