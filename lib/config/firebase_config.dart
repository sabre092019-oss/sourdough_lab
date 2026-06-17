import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';

class FirebaseConfig {
  FirebaseConfig._();

  static FirebaseAuth get firebaseAuth => FirebaseAuth.instance;

  static FirebaseFirestore get firestore {
    FirebaseFirestore.instance.settings = const Settings(
      persistenceEnabled: true,
      cacheSizeBytes: Settings.CACHE_SIZE_UNLIMITED,
    );
    return FirebaseFirestore.instance;
  }

  static FirebaseStorage get storage => FirebaseStorage.instance;

  static FirebaseMessaging get messaging => FirebaseMessaging.instance;

  static FirebaseAnalytics get analytics => FirebaseAnalytics.instance;

  static FirebaseCrashlytics get crashlytics => FirebaseCrashlytics.instance;

  /// Initialize Firebase services
  static Future<void> initialize() async {
    // Configure Crashlytics
    await crashlytics.setCrashlyticsCollectionEnabled(true);

    // Set custom claims for analytics
    await analytics.setAnalyticsCollectionEnabled(true);

    // Request notification permissions
    final settings = await messaging.requestPermission(
      alert: true,
      announcement: false,
      badge: true,
      carPlay: false,
      criticalAlert: false,
      provisional: false,
      sound: true,
    );

    if (settings.authorizationStatus != AuthorizationStatus.authorized) {
      print('User declined or has not accepted notification permissions');
    }

    // Get FCM token
    final fcmToken = await messaging.getToken();
    print('FCM Token: $fcmToken');

    // Setup foreground message handler
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      print('Foreground message received: ${message.notification?.title}');
    });

    // Setup background message handler
    FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);

    // Setup notification tap handler
    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
      print('Message opened from background: ${message.notification?.title}');
    });
  }

  /// Configure authentication state persistence
  static Future<void> configureAuthPersistence() async {
    try {
      await firebaseAuth.setPersistenceEnabled(true);
    } catch (e) {
      print('Error configuring auth persistence: $e');
    }
  }

  /// Enable offline persistence for Firestore
  static Future<void> enableFirestorePersistence() async {
    try {
      await firestore.enableNetwork();
    } catch (e) {
      print('Error enabling Firestore network: $e');
    }
  }

  /// Disable offline persistence (for logout or cleanup)
  static Future<void> disableFirestorePersistence() async {
    try {
      await firestore.disableNetwork();
    } catch (e) {
      print('Error disabling Firestore network: $e');
    }
  }

  /// Clear all cached data
  static Future<void> clearCache() async {
    try {
      await firestore.clearPersistentCache();
    } catch (e) {
      print('Error clearing Firestore cache: $e');
    }
  }

  /// Set custom user claims for analytics
  static Future<void> setUserClaims(String userId) async {
    try {
      await analytics.setUserId(userId);
      await crashlytics.setUserIdentifier(userId);
    } catch (e) {
      print('Error setting user claims: $e');
    }
  }

  /// Clear user claims
  static Future<void> clearUserClaims() async {
    try {
      await analytics.setUserId(null);
      await crashlytics.setUserIdentifier('');
    } catch (e) {
      print('Error clearing user claims: $e');
    }
  }
}

/// Background message handler for Firebase Messaging
Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  print('Handling background message: ${message.notification?.title}');
}
