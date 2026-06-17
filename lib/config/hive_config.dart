import 'package:hive_flutter/hive_flutter.dart';

class HiveConfig {
  HiveConfig._();

  // Box names
  static const String userBox = 'user_box';
  static const String settingsBox = 'settings_box';
  static const String cacheBox = 'cache_box';
  static const String starterBox = 'starter_box';

  /// Register Hive adapters
  static Future<void> registerAdapters() async {
    // Register adapters here if using generated adapters
    // Example: Hive.registerAdapter(UserAdapter());
  }

  /// Open all required Hive boxes
  static Future<void> openBoxes() async {
    try {
      await Hive.openBox<dynamic>(userBox);
      await Hive.openBox<dynamic>(settingsBox);
      await Hive.openBox<dynamic>(cacheBox);
      await Hive.openBox<dynamic>(starterBox);
    } catch (e) {
      print('Error opening Hive boxes: $e');
      rethrow;
    }
  }

  /// Get user box
  static Box<dynamic> getUserBox() {
    return Hive.box<dynamic>(userBox);
  }

  /// Get settings box
  static Box<dynamic> getSettingsBox() {
    return Hive.box<dynamic>(settingsBox);
  }

  /// Get cache box
  static Box<dynamic> getCacheBox() {
    return Hive.box<dynamic>(cacheBox);
  }

  /// Get starter box
  static Box<dynamic> getStarterBox() {
    return Hive.box<dynamic>(starterBox);
  }

  /// Clear all boxes
  static Future<void> clearAll() async {
    try {
      await Hive.box<dynamic>(userBox).clear();
      await Hive.box<dynamic>(settingsBox).clear();
      await Hive.box<dynamic>(cacheBox).clear();
      await Hive.box<dynamic>(starterBox).clear();
    } catch (e) {
      print('Error clearing Hive boxes: $e');
    }
  }

  /// Close all boxes
  static Future<void> closeAllBoxes() async {
    try {
      await Hive.close();
    } catch (e) {
      print('Error closing Hive boxes: $e');
    }
  }
}
