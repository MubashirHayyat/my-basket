import 'package:equatable/equatable.dart';

/// User entity
class User extends Equatable {
  final String id;
  final String name;
  final String email;
  final String? avatarUrl;
  final DateTime createdAt;
  final int plasticSaved; // in grams
  final int itemsReused;
  final int carbonFootprintReduced; // in kg CO2

  const User({
    required this.id,
    required this.name,
    required this.email,
    this.avatarUrl,
    required this.createdAt,
    this.plasticSaved = 0,
    this.itemsReused = 0,
    this.carbonFootprintReduced = 0,
  });

  /// Create a copy with updated values
  User copyWith({
    String? id,
    String? name,
    String? email,
    String? avatarUrl,
    DateTime? createdAt,
    int? plasticSaved,
    int? itemsReused,
    int? carbonFootprintReduced,
  }) {
    return User(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      avatarUrl: avatarUrl ?? this.avatarUrl,
      createdAt: createdAt ?? this.createdAt,
      plasticSaved: plasticSaved ?? this.plasticSaved,
      itemsReused: itemsReused ?? this.itemsReused,
      carbonFootprintReduced: carbonFootprintReduced ?? this.carbonFootprintReduced,
    );
  }

  @override
  List<Object?> get props => [
        id,
        name,
        email,
        avatarUrl,
        createdAt,
        plasticSaved,
        itemsReused,
        carbonFootprintReduced,
      ];
}

