import '../../domain/entities/journal_entity.dart';

class JournalModel {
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

  JournalModel({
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

  factory JournalModel.fromJson(Map<String, dynamic> json) {
    return JournalModel(
      id: json['id'] as String,
      userId: json['user_id'] as String,
      recipeId: json['recipe_id'] as String?,
      recipeTitle: json['recipe_title'] as String?,
      imageUrl: json['image_url'] as String,
      notes: json['notes'] as String,
      roomTemperature: (json['room_temperature'] as num?)?.toDouble(),
      fermentationTime: json['fermentation_time'] as int,
      rating: (json['rating'] as num?)?.toDouble(),
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_id': userId,
      'recipe_id': recipeId,
      'recipe_title': recipeTitle,
      'image_url': imageUrl,
      'notes': notes,
      'room_temperature': roomTemperature,
      'fermentation_time': fermentationTime,
      'rating': rating,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
    };
  }

  JournalEntity toEntity() {
    return JournalEntity(
      id: id,
      userId: userId,
      recipeId: recipeId,
      recipeTitle: recipeTitle,
      imageUrl: imageUrl,
      notes: notes,
      roomTemperature: roomTemperature,
      fermentationTime: fermentationTime,
      rating: rating,
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }

  factory JournalModel.fromEntity(JournalEntity entity) {
    return JournalModel(
      id: entity.id,
      userId: entity.userId,
      recipeId: entity.recipeId,
      recipeTitle: entity.recipeTitle,
      imageUrl: entity.imageUrl,
      notes: entity.notes,
      roomTemperature: entity.roomTemperature,
      fermentationTime: entity.fermentationTime,
      rating: entity.rating,
      createdAt: entity.createdAt,
      updatedAt: entity.updatedAt,
    );
  }
}
