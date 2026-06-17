import 'dart:io';
import 'package:firebase_storage/firebase_storage.dart';
import '../../../core/error/exception.dart';

abstract class FirebaseStorageDataSourceInterface {
  Future<String> uploadFile(String path, File file);
  Future<String> uploadProfileImage(String userId, File file);
  Future<String> uploadRecipeImage(String recipeId, File file);
  Future<String> uploadCommunityImage(String postId, File file);
  Future<String> uploadJournalImage(String journalId, File file);
  Future<void> deleteFile(String path);
  Future<String> getDownloadUrl(String path);
}

class FirebaseStorageDataSource implements FirebaseStorageDataSourceInterface {
  final FirebaseStorage storage;

  FirebaseStorageDataSource({required this.storage});

  @override
  Future<String> uploadFile(String path, File file) async {
    try {
      final ref = storage.ref(path);
      await ref.putFile(file);
      return await ref.getDownloadURL();
    } on FirebaseException catch (e) {
      throw StorageException.fromCode(e.code);
    } catch (e) {
      throw StorageException(
        message: 'Gagal mengunggah file',
        originalException: e as Exception?,
      );
    }
  }

  @override
  Future<String> uploadProfileImage(String userId, File file) async {
    try {
      final path = 'profile_images/$userId/${DateTime.now().millisecondsSinceEpoch}.jpg';
      return await uploadFile(path, file);
    } catch (e) {
      throw StorageException(
        message: 'Gagal mengunggah foto profil',
        originalException: e as Exception?,
      );
    }
  }

  @override
  Future<String> uploadRecipeImage(String recipeId, File file) async {
    try {
      final path = 'recipe_images/$recipeId/${DateTime.now().millisecondsSinceEpoch}.jpg';
      return await uploadFile(path, file);
    } catch (e) {
      throw StorageException(
        message: 'Gagal mengunggah foto resep',
        originalException: e as Exception?,
      );
    }
  }

  @override
  Future<String> uploadCommunityImage(String postId, File file) async {
    try {
      final path = 'community_images/$postId/${DateTime.now().millisecondsSinceEpoch}.jpg';
      return await uploadFile(path, file);
    } catch (e) {
      throw StorageException(
        message: 'Gagal mengunggah foto komunitas',
        originalException: e as Exception?,
      );
    }
  }

  @override
  Future<String> uploadJournalImage(String journalId, File file) async {
    try {
      final path = 'journal_images/$journalId/${DateTime.now().millisecondsSinceEpoch}.jpg';
      return await uploadFile(path, file);
    } catch (e) {
      throw StorageException(
        message: 'Gagal mengunggah foto jurnal',
        originalException: e as Exception?,
      );
    }
  }

  @override
  Future<void> deleteFile(String path) async {
    try {
      await storage.ref(path).delete();
    } on FirebaseException catch (e) {
      throw StorageException.fromCode(e.code);
    } catch (e) {
      throw StorageException(
        message: 'Gagal menghapus file',
        originalException: e as Exception?,
      );
    }
  }

  @override
  Future<String> getDownloadUrl(String path) async {
    try {
      return await storage.ref(path).getDownloadURL();
    } on FirebaseException catch (e) {
      throw StorageException.fromCode(e.code);
    } catch (e) {
      throw StorageException(
        message: 'Gagal mendapatkan URL file',
        originalException: e as Exception?,
      );
    }
  }
}
