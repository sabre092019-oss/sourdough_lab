import 'lib/data/models/user_model.dart';
import 'lib/data/models/recipe_model.dart';
import 'lib/data/models/community_post_model.dart';
import 'lib/data/models/journal_model.dart';
import 'lib/data/models/starter_model.dart';

class DummyData {
  // Dummy Users
  static final dummyUsers = [
    UserModel(
      id: 'user_1',
      email: 'sabre@sourdough.com',
      name: 'Sabre Workshop',
      bio: 'Pecinta sourdough dan artisan baker dari Bandung 🍞',
      profileImageUrl: null,
      createdAt: DateTime.now().subtract(const Duration(days: 365)),
      updatedAt: DateTime.now(),
      followersCount: 245,
      followingCount: 128,
      recipeCount: 23,
      journalCount: 87,
      isPremium: true,
    ),
    UserModel(
      id: 'user_2',
      email: 'baker@example.com',
      name: 'Master Baker',
      bio: 'Sharing sourdough tips and tricks',
      profileImageUrl: null,
      createdAt: DateTime.now().subtract(const Duration(days: 180)),
      updatedAt: DateTime.now(),
      followersCount: 512,
      followingCount: 234,
      recipeCount: 45,
      journalCount: 156,
      isPremium: true,
    ),
  ];

  // Dummy Recipes
  static final dummyRecipes = [
    RecipeModel(
      id: 'recipe_1',
      title: 'Sourdough Dasar',
      description: 'Resep sourdough klasik yang sempurna untuk pemula',
      coverUrl: 'https://via.placeholder.com/500x300',
      category: 'Basic Sourdough',
      difficulty: 'Mudah',
      hydration: 75.0,
      fermentationTime: 18,
      ingredients: [
        '500g tepung bread',
        '375g air',
        '100g starter aktif',
        '10g garam',
      ],
      steps: [
        'Mix flour dan water, rest 30 menit (autolyse)',
        'Tambahkan starter dan garam, mix hingga rata',
        'Bulk fermentation 4-5 jam dengan stretch & fold setiap 30 menit',
        'Shape dan final proof 2-4 jam atau overnight di fridge',
        'Bake di dutch oven 450°F selama 45 menit (covered) + 20 menit (uncovered)',
      ],
      notes: 'Pastikan starter dalam kondisi peak saat digunakan',
      videoUrl: 'https://youtu.be/example',
      authorId: 'user_1',
      authorName: 'Sabre Workshop',
      yield: '1 loaf',
      servings: null,
      prepTime: 30,
      bakingTime: 65,
      totalTime: 18 * 60 + 30,
      createdAt: DateTime.now().subtract(const Duration(days: 30)),
      updatedAt: DateTime.now(),
      likesCount: 234,
      bookmarksCount: 156,
      viewsCount: 1240,
    ),
    RecipeModel(
      id: 'recipe_2',
      title: 'Japanese Milk Bread',
      description: 'Roti lembut Jepang dengan tekstur yang enak',
      coverUrl: 'https://via.placeholder.com/500x300',
      category: 'Japanese Milk Bread',
      difficulty: 'Sedang',
      hydration: 65.0,
      fermentationTime: 12,
      ingredients: [
        '400g bread flour',
        '200ml milk',
        '50g butter',
        '2 eggs',
        '7g salt',
        '5g instant yeast',
      ],
      steps: [
        'Buat tangzhong dengan 20g flour dan 100ml susu',
        'Mix semua bahan dengan tangzhong',
        'Knead 10 menit hingga halus',
        'First rise 1.5 jam',
        'Shape dan second rise 1 jam',
        'Bake 375°F selama 30 menit hingga golden',
      ],
      notes: 'Tangzhong membuat roti tetap lembut lebih lama',
      videoUrl: null,
      authorId: 'user_2',
      authorName: 'Master Baker',
      yield: '2 loaves',
      servings: null,
      prepTime: 45,
      bakingTime: 30,
      totalTime: 4 * 60 + 45,
      createdAt: DateTime.now().subtract(const Duration(days: 15)),
      updatedAt: DateTime.now(),
      likesCount: 412,
      bookmarksCount: 289,
      viewsCount: 2156,
    ),
  ];

  // Dummy Community Posts
  static final dummyCommunityPosts = [
    CommunityPostModel(
      id: 'post_1',
      authorId: 'user_1',
      authorName: 'Sabre Workshop',
      authorAvatarUrl: null,
      caption: 'Hasil sourdough pagi ini dengan open crumb yang mantap! 🍞✨',
      imageUrl: 'https://via.placeholder.com/500x400',
      createdAt: DateTime.now().subtract(const Duration(hours: 2)),
      updatedAt: DateTime.now(),
      likesCount: 87,
      commentsCount: 12,
      sharesCount: 23,
      isLiked: false,
      isBookmarked: false,
    ),
    CommunityPostModel(
      id: 'post_2',
      authorId: 'user_2',
      authorName: 'Master Baker',
      authorAvatarUrl: null,
      caption: 'Tips: Jangan lupa hydrate well untuk open crumb. Berapa % hidration Anda? 💧',
      imageUrl: 'https://via.placeholder.com/500x400',
      createdAt: DateTime.now().subtract(const Duration(hours: 5)),
      updatedAt: DateTime.now(),
      likesCount: 156,
      commentsCount: 34,
      sharesCount: 45,
      isLiked: false,
      isBookmarked: false,
    ),
  ];

  // Dummy Journals
  static final dummyJournals = [
    JournalModel(
      id: 'journal_1',
      userId: 'user_1',
      recipeId: 'recipe_1',
      recipeTitle: 'Sourdough Dasar',
      imageUrl: 'https://via.placeholder.com/500x400',
      notes: 'Bulk fermentation 4.5 jam, cold proof 12 jam, hasil bagus dengan crumb open',
      roomTemperature: 28.0,
      fermentationTime: 18,
      rating: 4.5,
      createdAt: DateTime.now().subtract(const Duration(days: 2)),
      updatedAt: DateTime.now(),
    ),
    JournalModel(
      id: 'journal_2',
      userId: 'user_1',
      recipeId: 'recipe_2',
      recipeTitle: 'Japanese Milk Bread',
      imageUrl: 'https://via.placeholder.com/500x400',
      notes: 'First time baking milk bread, hasilnya lembut dan enak!',
      roomTemperature: 26.5,
      fermentationTime: 4,
      rating: 4.0,
      createdAt: DateTime.now().subtract(const Duration(days: 5)),
      updatedAt: DateTime.now(),
    ),
  ];

  // Dummy Starters
  static final dummyStarters = [
    StarterModel(
      id: 'starter_1',
      userId: 'user_1',
      name: 'Ibu',
      flourType: 'Ragi Gandum Organik',
      createdAt: DateTime.now().subtract(const Duration(days: 90)),
      lastFedAt: DateTime.now().subtract(const Duration(days: 1)),
      feedingScheduleHours: 12,
      notes: 'Starter yang sangat aktif dan stabil',
    ),
    StarterModel(
      id: 'starter_2',
      userId: 'user_1',
      name: 'Backup',
      flourType: 'Ragi Tepung Terigu Putih',
      createdAt: DateTime.now().subtract(const Duration(days: 30)),
      lastFedAt: DateTime.now().subtract(const Duration(days: 2)),
      feedingScheduleHours: 24,
      notes: 'Starter baru, masih dalam tahap adaptation',
    ),
  ];
}
