import 'package:cloud_firestore/cloud_firestore.dart';
import '../../../core/error/exception.dart';
import '../../../core/constants/firestore_constants.dart';

abstract class FirestoreDataSourceInterface {
  Future<DocumentSnapshot> getDocument(String collection, String documentId);
  Future<QuerySnapshot> getCollection(String collection);
  Future<QuerySnapshot> query(String collection, List<QueryConstraint> constraints);
  Future<void> setDocument(String collection, String documentId, Map<String, dynamic> data);
  Future<void> updateDocument(String collection, String documentId, Map<String, dynamic> data);
  Future<void> deleteDocument(String collection, String documentId);
  Future<void> addDocument(String collection, Map<String, dynamic> data);
}

class QueryConstraint {
  final String field;
  final dynamic value;
  final String operator;

  QueryConstraint({
    required this.field,
    required this.value,
    this.operator = '==',
  });
}

class FirestoreDataSource implements FirestoreDataSourceInterface {
  final FirebaseFirestore firestore;

  FirestoreDataSource({required this.firestore});

  @override
  Future<DocumentSnapshot> getDocument(String collection, String documentId) async {
    try {
      return await firestore.collection(collection).doc(documentId).get();
    } on FirebaseException catch (e) {
      throw FirestoreException.fromCode(e.code);
    } catch (e) {
      throw FirestoreException(
        message: 'Gagal mengambil dokumen',
        originalException: e as Exception?,
      );
    }
  }

  @override
  Future<QuerySnapshot> getCollection(String collection) async {
    try {
      return await firestore.collection(collection).get();
    } on FirebaseException catch (e) {
      throw FirestoreException.fromCode(e.code);
    } catch (e) {
      throw FirestoreException(
        message: 'Gagal mengambil koleksi',
        originalException: e as Exception?,
      );
    }
  }

  @override
  Future<QuerySnapshot> query(
    String collection,
    List<QueryConstraint> constraints,
  ) async {
    try {
      Query query = firestore.collection(collection);

      for (final constraint in constraints) {
        query = query.where(constraint.field, isEqualTo: constraint.value);
      }

      return await query.get();
    } on FirebaseException catch (e) {
      throw FirestoreException.fromCode(e.code);
    } catch (e) {
      throw FirestoreException(
        message: 'Gagal query dokumen',
        originalException: e as Exception?,
      );
    }
  }

  @override
  Future<void> setDocument(
    String collection,
    String documentId,
    Map<String, dynamic> data,
  ) async {
    try {
      await firestore.collection(collection).doc(documentId).set(data);
    } on FirebaseException catch (e) {
      throw FirestoreException.fromCode(e.code);
    } catch (e) {
      throw FirestoreException(
        message: 'Gagal menyimpan dokumen',
        originalException: e as Exception?,
      );
    }
  }

  @override
  Future<void> updateDocument(
    String collection,
    String documentId,
    Map<String, dynamic> data,
  ) async {
    try {
      await firestore.collection(collection).doc(documentId).update(data);
    } on FirebaseException catch (e) {
      throw FirestoreException.fromCode(e.code);
    } catch (e) {
      throw FirestoreException(
        message: 'Gagal mengupdate dokumen',
        originalException: e as Exception?,
      );
    }
  }

  @override
  Future<void> deleteDocument(String collection, String documentId) async {
    try {
      await firestore.collection(collection).doc(documentId).delete();
    } on FirebaseException catch (e) {
      throw FirestoreException.fromCode(e.code);
    } catch (e) {
      throw FirestoreException(
        message: 'Gagal menghapus dokumen',
        originalException: e as Exception?,
      );
    }
  }

  @override
  Future<void> addDocument(String collection, Map<String, dynamic> data) async {
    try {
      await firestore.collection(collection).add(data);
    } on FirebaseException catch (e) {
      throw FirestoreException.fromCode(e.code);
    } catch (e) {
      throw FirestoreException(
        message: 'Gagal menambah dokumen',
        originalException: e as Exception?,
      );
    }
  }
}
