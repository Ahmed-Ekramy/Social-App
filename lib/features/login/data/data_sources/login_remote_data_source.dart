import 'package:dartz/dartz.dart';

import 'package:firebase_auth/firebase_auth.dart';

import 'package:social_app/core/errors/failures.dart';

import '../../../../core/errors/firebase_error_handler.dart';
import 'login_data_source.dart';

import 'package:google_sign_in/google_sign_in.dart';
import 'package:flutter_facebook_auth/flutter_facebook_auth.dart';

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
      throw FirebaseErrorHandler.handleAuthError(e);
    } catch (e) {
      throw FirebaseErrorHandler.handleGenericError(e);
    }
  }

  @override
  Future<Either<Failure, UserCredential>> signInWithGoogle() async {
    try {
      final GoogleSignInAccount? googleUser = await GoogleSignIn().signIn();
      if (googleUser == null) {
         return Left(UnknownFailure('Google Sign-In canceled'));
      }
      final GoogleSignInAuthentication googleAuth = await googleUser.authentication;
      final AuthCredential credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );
      final UserCredential userCredential = await firebaseAuth.signInWithCredential(credential);
      return Right(userCredential);
    } on FirebaseAuthException catch (e) {
       throw FirebaseErrorHandler.handleAuthError(e);
    } catch (e) {
      print( e.toString());
       throw FirebaseErrorHandler.handleGenericError(e);
    }
  }

  @override
  Future<Either<Failure, UserCredential>> signInWithFacebook() async {
    try {
      final LoginResult result = await FacebookAuth.instance.login();
      if (result.status == LoginStatus.success) {
        final AccessToken accessToken = result.accessToken!;
        final AuthCredential credential = FacebookAuthProvider.credential(accessToken.token);
        final UserCredential userCredential = await firebaseAuth.signInWithCredential(credential);
        return Right(userCredential);
      } else {
         return Left(UnknownFailure('Facebook Sign-In failed: ${result.message}'));
      }
    } on FirebaseAuthException catch (e) {
      throw FirebaseErrorHandler.handleAuthError(e);
    } catch (e) {
      throw FirebaseErrorHandler.handleGenericError(e);
    }
  }

  @override
  Future<Either<Failure, void>> logout() async {
    try {
      try {
        await GoogleSignIn().signOut();
      } catch (e) {
      }
      
      try {
        await FacebookAuth.instance.logOut();
      } catch (e) {
      }
      
      await firebaseAuth.signOut();
      return const Right(null);
    } catch (e) {
       throw FirebaseErrorHandler.handleGenericError(e);
    }
  }
}

