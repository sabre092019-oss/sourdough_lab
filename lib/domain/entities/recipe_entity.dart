import 'package:equatable/equatable.dart';

class RecipeEntity extends Equatable {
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

  const RecipeEntity({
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

  @override
  List<Object?> get props => [
    id,
    title,
    description,
    coverUrl,
    category,
    difficulty,
    hydration,
    fermentationTime,
    ingredients,
    steps,
    notes,
    videoUrl,
    authorId,
    authorName,
    yield,
    servings,
    prepTime,
    bakingTime,
    totalTime,
    createdAt,
    updatedAt,
    likesCount,
    bookmarksCount,
    viewsCount,
  ];
}
