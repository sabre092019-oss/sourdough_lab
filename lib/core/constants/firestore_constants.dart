class FirestoreConstants {
  FirestoreConstants._();

  // Collections
  static const String usersCollection = 'users';
  static const String recipesCollection = 'recipes';
  static const String recipeCategoriesCollection = 'recipe_categories';
  static const String communityPostsCollection = 'community_posts';
  static const String commentsCollection = 'comments';
  static const String likesCollection = 'likes';
  static const String bookmarksCollection = 'bookmarks';
  static const String journalsCollection = 'journals';
  static const String starterLogsCollection = 'starter_logs';
  static const String notificationsCollection = 'notifications';
  static const String followersCollection = 'followers';
  static const String premiumUsersCollection = 'premium_users';

  // User Fields
  static const String userId = 'id';
  static const String userEmail = 'email';
  static const String userName = 'name';
  static const String userBio = 'bio';
  static const String userProfileImageUrl = 'profile_image_url';
  static const String userCreatedAt = 'created_at';
  static const String userUpdatedAt = 'updated_at';
  static const String userFollowersCount = 'followers_count';
  static const String userFollowingCount = 'following_count';
  static const String userRecipeCount = 'recipe_count';
  static const String userJournalCount = 'journal_count';
  static const String userPremium = 'is_premium';

  // Recipe Fields
  static const String recipeId = 'id';
  static const String recipeTitle = 'title';
  static const String recipeDescription = 'description';
  static const String recipeCoverUrl = 'cover_url';
  static const String recipeCategory = 'category';
  static const String recipeDifficulty = 'difficulty';
  static const String recipeHydration = 'hydration';
  static const String recipeFermentationTime = 'fermentation_time';
  static const String recipeIngredients = 'ingredients';
  static const String recipeSteps = 'steps';
  static const String recipeNotes = 'notes';
  static const String recipeVideoUrl = 'video_url';
  static const String recipeAuthorId = 'author_id';
  static const String recipeAuthorName = 'author_name';
  static const String recipeYield = 'yield';
  static const String recipeServings = 'servings';
  static const String recipePrepTime = 'prep_time';
  static const String recipeBakingTime = 'baking_time';
  static const String recipeTotalTime = 'total_time';
  static const String recipeCreatedAt = 'created_at';
  static const String recipeUpdatedAt = 'updated_at';
  static const String recipeLikesCount = 'likes_count';
  static const String recipeBookmarksCount = 'bookmarks_count';
  static const String recipeViewsCount = 'views_count';

  // Community Post Fields
  static const String postId = 'id';
  static const String postAuthorId = 'author_id';
  static const String postAuthorName = 'author_name';
  static const String postAuthorAvatarUrl = 'author_avatar_url';
  static const String postCaption = 'caption';
  static const String postImageUrl = 'image_url';
  static const String postCreatedAt = 'created_at';
  static const String postUpdatedAt = 'updated_at';
  static const String postLikesCount = 'likes_count';
  static const String postCommentsCount = 'comments_count';
  static const String postSharesCount = 'shares_count';

  // Comment Fields
  static const String commentId = 'id';
  static const String commentPostId = 'post_id';
  static const String commentAuthorId = 'author_id';
  static const String commentAuthorName = 'author_name';
  static const String commentAuthorAvatarUrl = 'author_avatar_url';
  static const String commentText = 'text';
  static const String commentCreatedAt = 'created_at';
  static const String commentUpdatedAt = 'updated_at';
  static const String commentLikesCount = 'likes_count';

  // Journal Fields
  static const String journalId = 'id';
  static const String journalUserId = 'user_id';
  static const String journalRecipeId = 'recipe_id';
  static const String journalRecipeTitle = 'recipe_title';
  static const String journalImageUrl = 'image_url';
  static const String journalNotes = 'notes';
  static const String journalRoomTemperature = 'room_temperature';
  static const String journalFermentationTime = 'fermentation_time';
  static const String journalRating = 'rating';
  static const String journalCreatedAt = 'created_at';
  static const String journalUpdatedAt = 'updated_at';

  // Starter Fields
  static const String starterId = 'id';
  static const String starterUserId = 'user_id';
  static const String starterName = 'name';
  static const String starterFlourType = 'flour_type';
  static const String starterCreatedAt = 'created_at';
  static const String starterLastFedAt = 'last_fed_at';
  static const String starterFeedingSchedule = 'feeding_schedule';
  static const String starterNotes = 'notes';

  // Starter Log Fields
  static const String starterLogId = 'id';
  static const String starterLogStarterId = 'starter_id';
  static const String starterLogType = 'type';
  static const String starterLogNotes = 'notes';
  static const String starterLogCreatedAt = 'created_at';

  // Notification Fields
  static const String notificationId = 'id';
  static const String notificationUserId = 'user_id';
  static const String notificationType = 'type';
  static const String notificationTitle = 'title';
  static const String notificationBody = 'body';
  static const String notificationData = 'data';
  static const String notificationRead = 'is_read';
  static const String notificationCreatedAt = 'created_at';

  // Follower Fields
  static const String followerUserId = 'user_id';
  static const String followerFollowerId = 'follower_id';
  static const String followerCreatedAt = 'created_at';

  // Common Fields
  static const String id = 'id';
  static const String createdAt = 'created_at';
  static const String updatedAt = 'updated_at';
  static const String deletedAt = 'deleted_at';
}
