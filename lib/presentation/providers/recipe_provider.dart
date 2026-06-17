import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/models/recipe_model.dart';

// Recipe State
class RecipeState {
  final List<RecipeModel> recipes;
  final RecipeModel? selectedRecipe;
  final bool isLoading;
  final String? error;
  final String? selectedCategory;

  RecipeState({
    this.recipes = const [],
    this.selectedRecipe,
    this.isLoading = false,
    this.error,
    this.selectedCategory,
  });

  RecipeState copyWith({
    List<RecipeModel>? recipes,
    RecipeModel? selectedRecipe,
    bool? isLoading,
    String? error,
    String? selectedCategory,
  }) {
    return RecipeState(
      recipes: recipes ?? this.recipes,
      selectedRecipe: selectedRecipe ?? this.selectedRecipe,
      isLoading: isLoading ?? this.isLoading,
      error: error,
      selectedCategory: selectedCategory ?? this.selectedCategory,
    );
  }
}

class RecipeNotifier extends StateNotifier<RecipeState> {
  RecipeNotifier() : super(RecipeState());

  // Fetch Recipes
  Future<void> fetchRecipes() async {
    state = state.copyWith(isLoading: true, error: null);
    try {
      // TODO: Implement Firestore fetch
      await Future.delayed(const Duration(seconds: 1));
      
      // Dummy data
      final recipes = [
        RecipeModel(
          id: 'recipe_1',
          title: 'Sourdough Dasar',
          description: 'Resep sourdough klasik',
          coverUrl: '',
          category: 'Basic Sourdough',
          difficulty: 'Mudah',
          hydration: 75,
          fermentationTime: 18,
          ingredients: [],
          steps: [],
          authorId: 'user_1',
          authorName: 'Sabre',
          createdAt: DateTime.now(),
          updatedAt: DateTime.now(),
        ),
      ];

      state = state.copyWith(recipes: recipes, isLoading: false);
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: 'Gagal memuat resep: $e',
      );
    }
  }

  // Get Recipe Detail
  Future<void> getRecipeDetail(String id) async {
    state = state.copyWith(isLoading: true, error: null);
    try {
      // TODO: Implement Firestore fetch single recipe
      await Future.delayed(const Duration(milliseconds: 500));
      
      final recipe = state.recipes.firstWhere(
        (r) => r.id == id,
        orElse: () => RecipeModel(
          id: id,
          title: 'Recipe',
          description: '',
          coverUrl: '',
          category: '',
          difficulty: '',
          hydration: 0,
          fermentationTime: 0,
          ingredients: [],
          steps: [],
          authorId: '',
          authorName: '',
          createdAt: DateTime.now(),
          updatedAt: DateTime.now(),
        ),
      );

      state = state.copyWith(selectedRecipe: recipe, isLoading: false);
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: 'Gagal memuat detail resep: $e',
      );
    }
  }

  // Filter by Category
  void filterByCategory(String category) {
    state = state.copyWith(selectedCategory: category);
  }

  // Search Recipes
  void searchRecipes(String query) {
    if (query.isEmpty) {
      fetchRecipes();
      return;
    }

    final filtered = state.recipes
        .where((r) =>
            r.title.toLowerCase().contains(query.toLowerCase()) ||
            r.description.toLowerCase().contains(query.toLowerCase()))
        .toList();

    state = state.copyWith(recipes: filtered);
  }

  // Like Recipe
  Future<void> likeRecipe(String recipeId) async {
    try {
      // TODO: Implement Firestore like
      final updatedRecipes = state.recipes.map((r) {
        if (r.id == recipeId) {
          return r;
          // Update likesCount
        }
        return r;
      }).toList();

      state = state.copyWith(recipes: updatedRecipes);
    } catch (e) {
      state = state.copyWith(error: 'Gagal like resep: $e');
    }
  }

  // Bookmark Recipe
  Future<void> bookmarkRecipe(String recipeId) async {
    try {
      // TODO: Implement Firestore bookmark
      state = state;
    } catch (e) {
      state = state.copyWith(error: 'Gagal bookmark resep: $e');
    }
  }
}

final recipeProvider = StateNotifierProvider<RecipeNotifier, RecipeState>((ref) {
  return RecipeNotifier();
});

// All Recipes Provider
final allRecipesProvider = Provider((ref) {
  final state = ref.watch(recipeProvider);
  return state.recipes;
});

// Selected Recipe Provider
final selectedRecipeProvider = Provider((ref) {
  final state = ref.watch(recipeProvider);
  return state.selectedRecipe;
});

// Recipes by Category Provider
final recipesByCategoryProvider = Provider.family<List<RecipeModel>, String>(
  (ref, category) {
    final recipes = ref.watch(allRecipesProvider);
    if (category == 'Semua') return recipes;
    return recipes.where((r) => r.category == category).toList();
  },
);

// Trending Recipes Provider
final trendingRecipesProvider = Provider((ref) {
  final recipes = ref.watch(allRecipesProvider);
  return recipes..sort((a, b) => b.likesCount.compareTo(a.likesCount));
});
