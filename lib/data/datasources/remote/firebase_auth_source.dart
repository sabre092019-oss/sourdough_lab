import 'package:firebase_auth/firebase_auth.dart';
import '../../../core/error/exception.dart';

abstract class FirebaseAuthDataSourceInterface {
  Future<UserCredential> loginWithEmail(String email, String password);
  Future<UserCredential> registerWithEmail(String email, String password);
  Future<void> resetPassword(String email);
  Future<UserCredential> loginWithGoogle();
  Future<void> logout();
  User? getCurrentUser();
}

class FirebaseAuthDataSource implements FirebaseAuthDataSourceInterface {
  final FirebaseAuth firebaseAuth;

  FirebaseAuthDataSource({required this.firebaseAuth});

  @override
  Future<UserCredential> loginWithEmail(String email, String password) async {
    try {
      final result = await firebaseAuth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      return result;
    } on FirebaseAuthException catch (e) {
      throw FirebaseAuthException.fromCode(e.code);
    } catch (e) {
      throw FirebaseAuthException(
        message: 'Login gagal. Silakan coba lagi.',
        originalException: e as Exception?,
      );
    }
  }

  @override
  Future<UserCredential> registerWithEmail(String email, String password) async {
    try {
      final result = await firebaseAuth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      return result;
    } on FirebaseAuthException catch (e) {
      throw FirebaseAuthException.fromCode(e.code);
    } catch (e) {
      throw FirebaseAuthException(
        message: 'Registrasi gagal. Silakan coba lagi.',
        originalException: e as Exception?,
      );
    }
  }

  @override
  Future<void> resetPassword(String email) async {
    try {
      await firebaseAuth.sendPasswordResetEmail(email: email);
    } on FirebaseAuthException catch (e) {
      throw FirebaseAuthException.fromCode(e.code);
    } catch (e) {
      throw FirebaseAuthException(
        message: 'Gagal mengirim email reset password.',
        originalException: e as Exception?,
      );
    }
  }

  @override
  Future<UserCredential> loginWithGoogle() async {
    try {
      // Implementation for Google sign-in
      // This requires google_sign_in package setup
      throw UnimplementedError('Google sign-in will be implemented in Phase 2');
    } catch (e) {
      throw FirebaseAuthException(
        message: 'Login Google gagal. Silakan coba lagi.',
        originalException: e as Exception?,
      );
    }
  }

  @override
  Future<void> logout() async {
    try {
      await firebaseAuth.signOut();
    } catch (e) {
      throw FirebaseAuthException(
        message: 'Logout gagal. Silakan coba lagi.',
        originalException: e as Exception?,
      );
    }
  }

  @override
  User? getCurrentUser() {
    return firebaseAuth.currentUser;
  }
}
