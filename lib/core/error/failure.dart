import 'package:equatable/equatable.dart';

abstract class Failure extends Equatable {
  final String message;
  final String? code;

  const Failure({
    required this.message,
    this.code,
  });

  @override
  List<Object?> get props => [message, code];
}

class AuthFailure extends Failure {
  const AuthFailure({
    required String message,
    String? code,
  }) : super(message: message, code: code);
}

class FirestoreFailure extends Failure {
  const FirestoreFailure({
    required String message,
    String? code,
  }) : super(message: message, code: code);
}

class StorageFailure extends Failure {
  const StorageFailure({
    required String message,
    String? code,
  }) : super(message: message, code: code);
}

class NetworkFailure extends Failure {
  const NetworkFailure({
    required String message,
    String? code,
  }) : super(message: message, code: code);

  const NetworkFailure.noInternet()
      : super(
    message: 'Tidak ada koneksi internet',
    code: 'no-internet',
  );

  const NetworkFailure.timeout()
      : super(
    message: 'Waktu tunggu koneksi habis',
    code: 'timeout',
  );
}

class ValidationFailure extends Failure {
  const ValidationFailure({
    required String message,
    String? code,
  }) : super(message: message, code: code);
}

class CacheFailure extends Failure {
  const CacheFailure({
    required String message,
    String? code,
  }) : super(message: message, code: code);
}

class UnknownFailure extends Failure {
  const UnknownFailure({
    required String message,
    String? code,
  }) : super(message: message, code: code);

  const UnknownFailure.generic()
      : super(
    message: 'Terjadi kesalahan. Silakan coba lagi.',
    code: 'unknown',
  );
}
