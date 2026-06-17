import 'package:equatable/equatable.dart';

class UserEntity extends Equatable {
  final String id;
  final String email;
  final String name;
  final String? bio;
  final String? profileImageUrl;
  final DateTime createdAt;
  final DateTime updatedAt;
  final int followersCount;
  final int followingCount;
  final int recipeCount;
  final int journalCount;
  final bool isPremium;

  const UserEntity({
    required this.id,
    required this.email,
    required this.name,
    this.bio,
    this.profileImageUrl,
    required this.createdAt,
    required this.updatedAt,
    this.followersCount = 0,
    this.followingCount = 0,
    this.recipeCount = 0,
    this.journalCount = 0,
    this.isPremium = false,
  });

  @override
  List<Object?> get props => [
    id,
    email,
    name,
    bio,
    profileImageUrl,
    createdAt,
    updatedAt,
    followersCount,
    followingCount,
    recipeCount,
    journalCount,
    isPremium,
  ];
}
