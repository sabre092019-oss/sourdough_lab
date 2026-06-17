import 'package:firebase_auth/firebase_auth.dart';
import '../datasources/remote/firebase_auth_source.dart';
import '../datasources/local/hive_local_data_source.dart';
import '../datasources/remote/firestore_source.dart';

abstract class AuthRepositoryInterface {
  Future<User?> loginWithEmail(String email, String password);
  Future<User?> registerWithEmail(String email, String password);
  Future<void> resetPassword(String email);
  Future<User?> loginWithGoogle();
  Future<void> logout();
  User? getCurrentUser();
}

class AuthRepository implements AuthRepositoryInterface {
  final FirebaseAuthDataSource firebaseAuthSource;
  final FirestoreDataSource firestoreSource;
  final LocalDataSourceInterface localDataSource;

  AuthRepository({
    required this.firebaseAuthSource,
    required this.firestoreSource,
    required this.localDataSource,
  });

  @override
  Future<User?> loginWithEmail(String email, String password) async {
    try {
      final userCredential = await firebaseAuthSource.loginWithEmail(email, password);
      return userCredential.user;
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<User?> registerWithEmail(String email, String password) async {
    try {
      final userCredential = await firebaseAuthSource.registerWithEmail(email, password);
      return userCredential.user;
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<void> resetPassword(String email) async {
    try {
      await firebaseAuthSource.resetPassword(email);
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<User?> loginWithGoogle() async {
    try {
      final userCredential = await firebaseAuthSource.loginWithGoogle();
      return userCredential.user;
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<void> logout() async {
    try {
      await firebaseAuthSource.logout();
      await localDataSource.clearAll();
    } catch (e) {
      rethrow;
    }
  }

  @override
  User? getCurrentUser() {
    return firebaseAuthSource.getCurrentUser();
  }
}
