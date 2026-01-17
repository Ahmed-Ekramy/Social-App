import 'package:dartz/dartz.dart';

import 'package:firebase_auth/firebase_auth.dart';

import 'package:social_app/core/errors/failures.dart';

import '../../../../core/errors/firebase_error_handler.dart';
import 'login_data_source.dart';

class LoginRemoteDataSource implements LoginDataSource {
  final FirebaseAuth firebaseAuth;
  LoginRemoteDataSource({FirebaseAuth? firebaseAuth})
      : firebaseAuth = firebaseAuth ?? FirebaseAuth.instance;
  @override
  Future<Either<Failure, UserCredential>> login(String email, String password) async{
    try {
      final userCredential = await firebaseAuth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      return Right(userCredential);
    } on FirebaseAuthException catch (e) {
      Left (FirebaseAuthFailure(code: e.code, message: e.message ?? ''));
      print('FirebaseAuthException code: ${e.code}');
      print('FirebaseAuthException message: ${e.message}');
      throw FirebaseErrorHandler.handleAuthError(e);
    } catch (e) {
      Left (UnknownFailure(e.toString()));
      throw FirebaseErrorHandler.handleGenericError(e);
    }
  }
}
