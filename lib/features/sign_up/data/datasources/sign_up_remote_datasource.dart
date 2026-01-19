import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:social_app/core/models/user_model.dart';
import 'package:social_app/features/sign_up/data/datasources/sign_up_datasource.dart';

import '../../../../core/errors/firebase_error_handler.dart';

class SignUpRemoteDataSource implements SignUpDataSource {
  final FirebaseAuth firebaseAuth;

  SignUpRemoteDataSource({FirebaseAuth? firebaseAuth})
      : firebaseAuth = firebaseAuth ?? FirebaseAuth.instance;

  @override
  Future<UserCredential> signUp({
    required String email,
    required String password,
    required String name,
  }) async {
    try {
      final userCredential = await firebaseAuth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      return userCredential;
    } on FirebaseAuthException catch (e) {
      print('FirebaseAuthException code: ${e.code}');
      print('FirebaseAuthException message: ${e.message}');
      throw FirebaseErrorHandler.handleAuthError(e);
    } catch (e) {
      throw FirebaseErrorHandler.handleGenericError(e);
    }
  }

  @override
  Future<void> createUse({
    required UserModel userModel,
  }) async {
    try {
      var user = await FirebaseFirestore.instance.collection("users").doc(
          userModel.uId).set(userModel.toJson());
      return user;
    }on FirebaseAuthException catch (e) {
      print('FirebaseAuthException code: ${e.code}');
      print('FirebaseAuthException message: ${e.message}');
      throw FirebaseErrorHandler.handleAuthError(e);
    } catch (e) {
      throw FirebaseErrorHandler.handleGenericError(e);
    }
  }
}

