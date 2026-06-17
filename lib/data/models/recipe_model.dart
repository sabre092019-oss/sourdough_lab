import '../../domain/entities/recipe_entity.dart';

class RecipeModel {
  final String id;
  final String title;
  final String description;
  final String coverUrl;
  final String category;
  final String difficulty;
  final double hydration;
  final int fermentationTime;
  final List<String> ingredients;
  final List<String> steps;
  final String? notes;
  final String? videoUrl;
  final String authorId;
  final String authorName;
  final String? yield;
  final int? servings;
  final int? prepTime;
  final int? bakingTime;
  final int? totalTime;
  final DateTime createdAt;
  final DateTime updatedAt;
  final int likesCount;
  final int bookmarksCount;
  final int viewsCount;

  RecipeModel({
    required this.id,
    required this.title,
    required this.description,
    required this.coverUrl,
    required this.category,
    required this.difficulty,
    required this.hydration,
    required this.fermentationTime,
    required this.ingredients,
    required this.steps,
    this.notes,
    this.videoUrl,
    required this.authorId,
    required this.authorName,
    this.yield,
    this.servings,
    this.prepTime,
    this.bakingTime,
    this.totalTime,
    required this.createdAt,
    required this.updatedAt,
    this.likesCount = 0,
    this.bookmarksCount = 0,
    this.viewsCount = 0,
  });

  factory RecipeModel.fromJson(Map<String, dynamic> json) {
    return RecipeModel(
      id: json['id'] as String,
      title: json['title'] as String,
      description: json['description'] as String,
      coverUrl: json['cover_url'] as String,
      category: json['category'] as String,
      difficulty: json['difficulty'] as String,
      hydration: (json['hydration'] as num).toDouble(),
      fermentationTime: json['fermentation_time'] as int,
      ingredients: List<String>.from(json['ingredients'] as List),
      steps: List<String>.from(json['steps'] as List),
      notes: json['notes'] as String?,
      videoUrl: json['video_url'] as String?,
      authorId: json['author_id'] as String,
      authorName: json['author_name'] as String,
      yield: json['yield'] as String?,
      servings: json['servings'] as int?,
      prepTime: json['prep_time'] as int?,
      bakingTime: json['baking_time'] as int?,
      totalTime: json['total_time'] as int?,
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
      likesCount: json['likes_count'] as int? ?? 0,
      bookmarksCount: json['bookmarks_count'] as int? ?? 0,
      viewsCount: json['views_count'] as int? ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'cover_url': coverUrl,
      'category': category,
      'difficulty': difficulty,
      'hydration': hydration,
      'fermentation_time': fermentationTime,
      'ingredients': ingredients,
      'steps': steps,
      'notes': notes,
      'video_url': videoUrl,
      'author_id': authorId,
      'author_name': authorName,
      'yield': yield,
      'servings': servings,
      'prep_time': prepTime,
      'baking_time': bakingTime,
      'total_time': totalTime,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
      'likes_count': likesCount,
      'bookmarks_count': bookmarksCount,
      'views_count': viewsCount,
    };
  }

  RecipeEntity toEntity() {
    return RecipeEntity(
      id: id,
      title: title,
      description: description,
      coverUrl: coverUrl,
      category: category,
      difficulty: difficulty,
      hydration: hydration,
      fermentationTime: fermentationTime,
      ingredients: ingredients,
      steps: steps,
      notes: notes,
      videoUrl: videoUrl,
      authorId: authorId,
      authorName: authorName,
      yield: yield,
      servings: servings,
      prepTime: prepTime,
      bakingTime: bakingTime,
      totalTime: totalTime,
      createdAt: createdAt,
      updatedAt: updatedAt,
      likesCount: likesCount,
      bookmarksCount: bookmarksCount,
      viewsCount: viewsCount,
    );
  }

  factory RecipeModel.fromEntity(RecipeEntity entity) {
    return RecipeModel(
      id: entity.id,
      title: entity.title,
      description: entity.description,
      coverUrl: entity.coverUrl,
      category: entity.category,
      difficulty: entity.difficulty,
      hydration: entity.hydration,
      fermentationTime: entity.fermentationTime,
      ingredients: entity.ingredients,
      steps: entity.steps,
      notes: entity.notes,
      videoUrl: entity.videoUrl,
      authorId: entity.authorId,
      authorName: entity.authorName,
      yield: entity.yield,
      servings: entity.servings,
      prepTime: entity.prepTime,
      bakingTime: entity.bakingTime,
      totalTime: entity.totalTime,
      createdAt: entity.createdAt,
      updatedAt: entity.updatedAt,
      likesCount: entity.likesCount,
      bookmarksCount: entity.bookmarksCount,
      viewsCount: entity.viewsCount,
    );
  }
}
