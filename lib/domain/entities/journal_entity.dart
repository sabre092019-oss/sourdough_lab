import 'package:equatable/equatable.dart';

class JournalEntity extends Equatable {
  final String id;
  final String userId;
  final String? recipeId;
  final String? recipeTitle;
  final String imageUrl;
  final String notes;
  final double? roomTemperature;
  final int fermentationTime;
  final double? rating;
  final DateTime createdAt;
  final DateTime updatedAt;

  const JournalEntity({
    required this.id,
    required this.userId,
    this.recipeId,
    this.recipeTitle,
    required this.imageUrl,
    required this.notes,
    this.roomTemperature,
    required this.fermentationTime,
    this.rating,
    required this.createdAt,
    required this.updatedAt,
  });

  @override
  List<Object?> get props => [
    id,
    userId,
    recipeId,
    recipeTitle,
    imageUrl,
    notes,
    roomTemperature,
    fermentationTime,
    rating,
    createdAt,
    updatedAt,
  ];
}
