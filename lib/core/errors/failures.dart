import 'package:equatable/equatable.dart';

abstract class Failure extends Equatable {
  final String message;

  const Failure(this.message);

  @override
  List<Object?> get props => [message];
}

// Server Failure
class ServerFailure extends Failure {
  const ServerFailure(super.message);
}

// Cache Failure
class CacheFailure extends Failure {
  const CacheFailure(super.message);
}

// Network Failure
class NetworkFailure extends Failure {
  const NetworkFailure(super.message);
}

// Firebase Auth Failures
class FirebaseAuthFailure extends Failure {
  final String code;
  
  const FirebaseAuthFailure({
    required this.code,
    required String message,
  }) : super(message);

  @override
  List<Object?> get props => [code, message];
}

// Validation Failure
class ValidationFailure extends Failure {
  const ValidationFailure(super.message);
}

// Unknown Failure
class UnknownFailure extends Failure {
  const UnknownFailure(super.message);
}
