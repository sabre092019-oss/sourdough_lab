import '../datasources/remote/firestore_source.dart';
import '../datasources/remote/firebase_storage_source.dart';
import '../datasources/local/hive_local_data_source.dart';

abstract class CommunityRepositoryInterface {
  // Will be implemented in Phase 2
}

class CommunityRepository implements CommunityRepositoryInterface {
  final FirestoreDataSource firestoreSource;
  final FirebaseStorageDataSource storageSource;
  final LocalDataSourceInterface localDataSource;

  CommunityRepository({
    required this.firestoreSource,
    required this.storageSource,
    required this.localDataSource,
  });

  // Implementation will be added in Phase 2
}
