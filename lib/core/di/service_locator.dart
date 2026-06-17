import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../config/firebase_config.dart';
import '../data/datasources/remote/firebase_auth_source.dart';
import '../data/datasources/remote/firestore_source.dart';
import '../data/datasources/remote/firebase_storage_source.dart';
import '../data/datasources/local/hive_local_data_source.dart';
import '../data/repositories/auth_repository.dart';
import '../data/repositories/recipe_repository.dart';
import '../data/repositories/community_repository.dart';
import '../data/repositories/journal_repository.dart';
import '../data/repositories/starter_repository.dart';
import '../data/repositories/user_repository.dart';

// ============================================================================
// FIREBASE CONFIG
// ============================================================================

final firebaseConfigProvider = Provider((ref) => FirebaseConfig());

// ============================================================================
// REMOTE DATA SOURCES
// ============================================================================

final firebaseAuthSourceProvider = Provider((ref) {
  return FirebaseAuthDataSource(
    firebaseAuth: FirebaseConfig.firebaseAuth,
  );
});

final firestoreSourceProvider = Provider((ref) {
  return FirestoreDataSource(
    firestore: FirebaseConfig.firestore,
  );
});

final firebaseStorageSourceProvider = Provider((ref) {
  return FirebaseStorageDataSource(
    storage: FirebaseConfig.storage,
  );
});

// ============================================================================
// LOCAL DATA SOURCES
// ============================================================================

final hiveLocalDataSourceProvider = Provider((ref) {
  return HiveLocalDataSource();
});

// ============================================================================
// REPOSITORIES
// ============================================================================

final authRepositoryProvider = Provider((ref) {
  return AuthRepository(
    firebaseAuthSource: ref.watch(firebaseAuthSourceProvider),
    firestoreSource: ref.watch(firestoreSourceProvider),
    localDataSource: ref.watch(hiveLocalDataSourceProvider),
  );
});

final recipeRepositoryProvider = Provider((ref) {
  return RecipeRepository(
    firestoreSource: ref.watch(firestoreSourceProvider),
    storageSource: ref.watch(firebaseStorageSourceProvider),
    localDataSource: ref.watch(hiveLocalDataSourceProvider),
  );
});

final communityRepositoryProvider = Provider((ref) {
  return CommunityRepository(
    firestoreSource: ref.watch(firestoreSourceProvider),
    storageSource: ref.watch(firebaseStorageSourceProvider),
    localDataSource: ref.watch(hiveLocalDataSourceProvider),
  );
});

final journalRepositoryProvider = Provider((ref) {
  return JournalRepository(
    firestoreSource: ref.watch(firestoreSourceProvider),
    storageSource: ref.watch(firebaseStorageSourceProvider),
    localDataSource: ref.watch(hiveLocalDataSourceProvider),
  );
});

final starterRepositoryProvider = Provider((ref) {
  return StarterRepository(
    firestoreSource: ref.watch(firestoreSourceProvider),
    localDataSource: ref.watch(hiveLocalDataSourceProvider),
  );
});

final userRepositoryProvider = Provider((ref) {
  return UserRepository(
    firestoreSource: ref.watch(firestoreSourceProvider),
    storageSource: ref.watch(firebaseStorageSourceProvider),
    localDataSource: ref.watch(hiveLocalDataSourceProvider),
  );
});

// ============================================================================
// SERVICE LOCATOR SETUP FUNCTION
// ============================================================================

void setupServiceLocator() {
  // Initialize Firebase
  FirebaseConfig.initialize();
}
