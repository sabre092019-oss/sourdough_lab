import '../datasources/remote/firestore_source.dart';
import '../datasources/local/hive_local_data_source.dart';

abstract class StarterRepositoryInterface {
  // Will be implemented in Phase 2
}

class StarterRepository implements StarterRepositoryInterface {
  final FirestoreDataSource firestoreSource;
  final LocalDataSourceInterface localDataSource;

  StarterRepository({
    required this.firestoreSource,
    required this.localDataSource,
  });

  // Implementation will be added in Phase 2
}
