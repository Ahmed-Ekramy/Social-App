import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/services.dart';
import 'failures.dart';

class FirebaseErrorHandler {
  static Failure handleAuthError(FirebaseAuthException e) {
    switch (e.code) {
      // Email/Password Sign In Errors
      case 'user-not-found':
        return const FirebaseAuthFailure(
          code: 'user-not-found',
          message: 'No user found with this email. Please sign up first.',
        );
      case 'wrong-password':
        return const FirebaseAuthFailure(
          code: 'wrong-password',
          message: 'Wrong password. Please try again.',
        );
      case 'invalid-email':
        return const FirebaseAuthFailure(
          code: 'invalid-email',
          message: 'The email address is not valid.',
        );
      case 'user-disabled':
        return const FirebaseAuthFailure(
          code: 'user-disabled',
          message: 'This user account has been disabled.',
        );
      
      // Sign Up Errors
      case 'email-already-in-use':
        return const FirebaseAuthFailure(
          code: 'email-already-in-use',
          message: 'An account already exists with this email.',
        );
      case 'weak-password':
        return const FirebaseAuthFailure(
          code: 'weak-password',
          message: 'The password is too weak. Please use a stronger password.',
        );
      case 'operation-not-allowed':
        return const FirebaseAuthFailure(
          code: 'operation-not-allowed',
          message: 'This operation is not allowed. Please contact support.',
        );
      
      // Network Errors
      case 'network-request-failed':
        return const NetworkFailure(
          'Network error. Please check your internet connection.',
        );
      
      // Token Errors
      case 'invalid-credential':
        return const FirebaseAuthFailure(
          code: 'invalid-credential',
          message: 'The credential is invalid. Please try again.',
        );
      case 'invalid-verification-code':
        return const FirebaseAuthFailure(
          code: 'invalid-verification-code',
          message: 'The verification code is invalid.',
        );
      case 'invalid-verification-id':
        return const FirebaseAuthFailure(
          code: 'invalid-verification-id',
          message: 'The verification ID is invalid.',
        );
      
      // Session Errors
      case 'requires-recent-login':
        return const FirebaseAuthFailure(
          code: 'requires-recent-login',
          message: 'This operation requires recent authentication. Please login again.',
        );
      
      // Too Many Requests
      case 'too-many-requests':
        return const FirebaseAuthFailure(
          code: 'too-many-requests',
          message: 'Too many attempts. Please try again later.',
        );
      
      // Default
      default:
        return FirebaseAuthFailure(
          code: e.code,
          message: e.message ?? 'An unexpected error occurred. Please try again.',
        );
    }
  }

  static Failure handleGenericError(Object error) {
    if (error is FirebaseAuthException) {
      return handleAuthError(error);
    } else if (error is FirebaseException) {
      return ServerFailure(
        error.message ?? 'An error occurred with Firebase. Please try again.',
      );
    } else if (error is PlatformException) {
      return UnknownFailure(
        'Native bridge error: ${error.message ?? error.code}. This often requires a full restart (flutter run) or checking native configuration.',
      );
    } else if (error.toString().contains('dev.flutter.pigeon') || error.toString().contains('MissingPluginException')) {
      return const UnknownFailure(
        'Firebase plugin not properly registered. Please run "flutter clean", then "flutter run" to rebuild the native bridge.',
      );
    } else {
      return UnknownFailure(
        'An unexpected error occurred: ${error.toString()}',
      );
    }
  }
}
