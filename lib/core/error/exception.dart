class AppException implements Exception {
  final String message;
  final String? code;
  final Exception? originalException;

  AppException({
    required this.message,
    this.code,
    this.originalException,
  });

  @override
  String toString() => message;
}

class FirebaseAuthException extends AppException {
  FirebaseAuthException({
    required String message,
    String? code,
    Exception? originalException,
  }) : super(
    message: message,
    code: code,
    originalException: originalException,
  );

  factory FirebaseAuthException.fromCode(String code, {String? customMessage}) {
    String message = _getFirebaseAuthMessage(code);
    if (customMessage != null) message = customMessage;
    return FirebaseAuthException(message: message, code: code);
  }

  static String _getFirebaseAuthMessage(String code) {
    switch (code) {
      case 'weak-password':
        return 'Password terlalu lemah. Gunakan kombinasi huruf, angka, dan karakter khusus.';
      case 'email-already-in-use':
        return 'Email sudah terdaftar. Silakan gunakan email lain.';
      case 'invalid-email':
        return 'Email tidak valid.';
      case 'user-disabled':
        return 'Akun pengguna telah dinonaktifkan.';
      case 'user-not-found':
        return 'Pengguna tidak ditemukan.';
      case 'wrong-password':
        return 'Password salah.';
      case 'too-many-requests':
        return 'Terlalu banyak percobaan. Silakan coba lagi nanti.';
      case 'network-request-failed':
        return 'Koneksi internet tidak tersedia.';
      case 'invalid-credential':
        return 'Kredensial tidak valid.';
      default:
        return 'Terjadi kesalahan autentikasi. Silakan coba lagi.';
    }
  }
}

class FirestoreException extends AppException {
  FirestoreException({
    required String message,
    String? code,
    Exception? originalException,
  }) : super(
    message: message,
    code: code,
    originalException: originalException,
  );

  factory FirestoreException.fromCode(String code, {String? customMessage}) {
    String message = _getFirestoreMessage(code);
    if (customMessage != null) message = customMessage;
    return FirestoreException(message: message, code: code);
  }

  static String _getFirestoreMessage(String code) {
    switch (code) {
      case 'permission-denied':
        return 'Anda tidak memiliki izin untuk mengakses data ini.';
      case 'not-found':
        return 'Data tidak ditemukan.';
      case 'already-exists':
        return 'Data sudah ada.';
      case 'invalid-argument':
        return 'Argument tidak valid.';
      case 'resource-exhausted':
        return 'Batasan Firestore tercapai. Silakan coba lagi nanti.';
      case 'failed-precondition':
        return 'Kondisi awal tidak terpenuhi.';
      case 'aborted':
        return 'Operasi dibatalkan.';
      case 'unavailable':
        return 'Layanan tidak tersedia. Silakan coba lagi nanti.';
      default:
        return 'Terjadi kesalahan database. Silakan coba lagi.';
    }
  }
}

class StorageException extends AppException {
  StorageException({
    required String message,
    String? code,
    Exception? originalException,
  }) : super(
    message: message,
    code: code,
    originalException: originalException,
  );

  factory StorageException.fromCode(String code, {String? customMessage}) {
    String message = _getStorageMessage(code);
    if (customMessage != null) message = customMessage;
    return StorageException(message: message, code: code);
  }

  static String _getStorageMessage(String code) {
    switch (code) {
      case 'object-not-found':
        return 'File tidak ditemukan.';
      case 'bucket-not-found':
        return 'Bucket tidak ditemukan.';
      case 'project-not-found':
        return 'Project tidak ditemukan.';
      case 'quota-exceeded':
        return 'Kuota penyimpanan sudah habis.';
      case 'unauthenticated':
        return 'Anda harus login untuk melakukan operasi ini.';
      case 'unauthorized':
        return 'Anda tidak memiliki izin untuk operasi ini.';
      default:
        return 'Terjadi kesalahan saat mengunggah file. Silakan coba lagi.';
    }
  }
}

class NetworkException extends AppException {
  NetworkException({
    required String message,
    String? code,
    Exception? originalException,
  }) : super(
    message: message,
    code: code,
    originalException: originalException,
  );

  factory NetworkException.noInternet() {
    return NetworkException(
      message: 'Tidak ada koneksi internet. Periksa koneksi Anda.',
      code: 'no-internet',
    );
  }

  factory NetworkException.timeout() {
    return NetworkException(
      message: 'Waktu tunggu koneksi habis. Silakan coba lagi.',
      code: 'timeout',
    );
  }

  factory NetworkException.unknown() {
    return NetworkException(
      message: 'Terjadi kesalahan jaringan. Silakan coba lagi.',
      code: 'unknown',
    );
  }
}

class ValidationException extends AppException {
  ValidationException({
    required String message,
    String? code,
  }) : super(
    message: message,
    code: code,
  );
}

class CacheException extends AppException {
  CacheException({
    required String message,
    String? code,
    Exception? originalException,
  }) : super(
    message: message,
    code: code,
    originalException: originalException,
  );
}
