import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import '../core/utils/app_logger.dart';

class FirebaseService {
  static final FirebaseService _instance = FirebaseService._internal();

  factory FirebaseService() {
    return _instance;
  }

  FirebaseService._internal();

  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseStorage _storage = FirebaseStorage.instance;
  final FirebaseMessaging _messaging = FirebaseMessaging.instance;
  final FirebaseAnalytics _analytics = FirebaseAnalytics.instance;
  final FirebaseCrashlytics _crashlytics = FirebaseCrashlytics.instance;

  // ============================================================================
  // AUTHENTICATION
  // ============================================================================

  Future<UserCredential?> signUpWithEmail(String email, String password) async {
    try {
      final userCredential = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      AppLogger.info('User registered: ${userCredential.user?.email}');
      return userCredential;
    } on FirebaseAuthException catch (e) {
      AppLogger.error('Registration error', e);
      rethrow;
    }
  }

  Future<UserCredential?> signInWithEmail(String email, String password) async {
    try {
      final userCredential = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      AppLogger.info('User signed in: ${userCredential.user?.email}');
      return userCredential;
    } on FirebaseAuthException catch (e) {
      AppLogger.error('Login error', e);
      rethrow;
    }
  }

  Future<void> signOut() async {
    try {
      await _auth.signOut();
      AppLogger.info('User signed out');
    } catch (e) {
      AppLogger.error('Signout error', e);
      rethrow;
    }
  }

  User? getCurrentUser() => _auth.currentUser;

  // ============================================================================
  // FIRESTORE
  // ============================================================================

  Future<void> createUser(String userId, Map<String, dynamic> userData) async {
    try {
      await _firestore.collection('users').doc(userId).set(userData);
      AppLogger.info('User document created: $userId');
    } catch (e) {
      AppLogger.error('Create user error', e);
      rethrow;
    }
  }

  Future<DocumentSnapshot> getUser(String userId) async {
    try {
      return await _firestore.collection('users').doc(userId).get();
    } catch (e) {
      AppLogger.error('Get user error', e);
      rethrow;
    }
  }

  Future<void> updateUser(String userId, Map<String, dynamic> data) async {
    try {
      await _firestore.collection('users').doc(userId).update(data);
      AppLogger.info('User updated: $userId');
    } catch (e) {
      AppLogger.error('Update user error', e);
      rethrow;
    }
  }

  Future<QuerySnapshot> getRecipes() async {
    try {
      return await _firestore.collection('recipes').get();
    } catch (e) {
      AppLogger.error('Get recipes error', e);
      rethrow;
    }
  }

  Future<void> createRecipe(Map<String, dynamic> recipe) async {
    try {
      await _firestore.collection('recipes').add(recipe);
      AppLogger.info('Recipe created');
    } catch (e) {
      AppLogger.error('Create recipe error', e);
      rethrow;
    }
  }

  Future<QuerySnapshot> getCommunityPosts() async {
    try {
      return await _firestore
          .collection('community_posts')
          .orderBy('created_at', descending: true)
          .get();
    } catch (e) {
      AppLogger.error('Get posts error', e);
      rethrow;
    }
  }

  Future<void> createPost(Map<String, dynamic> post) async {
    try {
      await _firestore.collection('community_posts').add(post);
      AppLogger.info('Post created');
    } catch (e) {
      AppLogger.error('Create post error', e);
      rethrow;
    }
  }

  // ============================================================================
  // STORAGE
  // ============================================================================

  Future<String> uploadImage(String path, dynamic imageFile) async {
    try {
      final ref = _storage.ref(path);
      await ref.putFile(imageFile);
      final url = await ref.getDownloadURL();
      AppLogger.info('Image uploaded: $path');
      return url;
    } catch (e) {
      AppLogger.error('Upload image error', e);
      rethrow;
    }
  }

  Future<void> deleteFile(String path) async {
    try {
      await _storage.ref(path).delete();
      AppLogger.info('File deleted: $path');
    } catch (e) {
      AppLogger.error('Delete file error', e);
      rethrow;
    }
  }

  // ============================================================================
  // MESSAGING & NOTIFICATIONS
  // ============================================================================

  Future<String?> getDeviceToken() async {
    try {
      final token = await _messaging.getToken();
      AppLogger.info('Device token: $token');
      return token;
    } catch (e) {
      AppLogger.error('Get device token error', e);
      return null;
    }
  }

  Future<void> subscribeTopic(String topic) async {
    try {
      await _messaging.subscribeToTopic(topic);
      AppLogger.info('Subscribed to topic: $topic');
    } catch (e) {
      AppLogger.error('Subscribe to topic error', e);
    }
  }

  Future<void> unsubscribeTopic(String topic) async {
    try {
      await _messaging.unsubscribeFromTopic(topic);
      AppLogger.info('Unsubscribed from topic: $topic');
    } catch (e) {
      AppLogger.error('Unsubscribe from topic error', e);
    }
  }

  // ============================================================================
  // ANALYTICS
  // ============================================================================

  Future<void> logEvent(String eventName, {Map<String, Object>? parameters}) async {
    try {
      await _analytics.logEvent(
        name: eventName,
        parameters: parameters,
      );
      AppLogger.info('Event logged: $eventName');
    } catch (e) {
      AppLogger.error('Log event error', e);
    }
  }

  Future<void> logScreenView(String screenName) async {
    try {
      await _analytics.logScreenView(screenName: screenName);
      AppLogger.info('Screen view logged: $screenName');
    } catch (e) {
      AppLogger.error('Log screen view error', e);
    }
  }

  // ============================================================================
  // CRASHLYTICS
  // ============================================================================

  void recordException(Exception exception, StackTrace stackTrace) {
    _crashlytics.recordFlutterException(
      FlutterErrorDetails(
        exception: exception,
        stack: stackTrace,
      ),
    );
  }

  void setCustomKey(String key, dynamic value) {
    _crashlytics.setCustomKey(key, value);
  }
}
