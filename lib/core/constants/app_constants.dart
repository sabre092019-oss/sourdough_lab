class AppConstants {
  AppConstants._();

  // App Info
  static const String appName = 'Sourdough Lab';
  static const String appTagline = 'Bake • Ferment • Share • Learn';
  static const String appVersion = '1.0.0';

  // API
  static const String baseUrl = 'https://sourdough-lab-api.com';
  static const Duration connectionTimeout = Duration(seconds: 30);
  static const Duration receiveTimeout = Duration(seconds: 30);

  // Firebase
  static const String firebaseProjectId = 'sourdough-lab';

  // Pagination
  static const int pageSize = 20;
  static const int initialPage = 1;

  // Timing
  static const Duration debounceDelay = Duration(milliseconds: 500);
  static const Duration throttleDelay = Duration(milliseconds: 300);
  static const Duration animationDuration = Duration(milliseconds: 300);
  static const Duration shortAnimationDuration = Duration(milliseconds: 150);

  // Constraints
  static const int maxImageUploadSize = 5 * 1024 * 1024; // 5 MB
  static const int maxNameLength = 50;
  static const int maxBioLength = 500;
  static const int maxPostLength = 2000;
  static const int maxCommentLength = 500;

  // Cache
  static const Duration cacheExpiration = Duration(hours: 24);
  static const Duration shortCacheExpiration = Duration(minutes: 5);

  // Retry
  static const int maxRetries = 3;
  static const Duration retryDelay = Duration(seconds: 2);

  // Numeric Defaults
  static const double defaultHydration = 75.0;
  static const double defaultStarter = 20.0;
  static const double defaultSalt = 2.0;

  // Fermentation Presets (in seconds)
  static const int bulkFermentationPreset = 4 * 3600; // 4 hours
  static const int coldProofPreset = 12 * 3600; // 12 hours
  static const int finalProofPreset = 3600; // 1 hour

  // Localization
  static const String defaultLanguage = 'id';
  static const List<String> supportedLanguages = ['id', 'en'];
}
