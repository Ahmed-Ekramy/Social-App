import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dartz/dartz.dart';
import 'package:firebase_auth/firebase_auth.dart';

import 'package:social_app/core/errors/failures.dart';
import 'package:social_app/core/models/user_model.dart';

import '../../../../../core/errors/firebase_error_handler.dart';
import 'layout_data_source.dart';

class LayoutRemoteDataSource implements LayoutDataSource {
  @override
  Future<Either<Failure, UserModel>> getUser(String uId)async {
    try {
      var user =await FirebaseFirestore.instance.collection("users").doc(uId).get();
      UserModel userModel = UserModel.fromJson(user.data()! );
      print(userModel.toJson());
      print(userModel.name);
      print(user.data);
      return Right(userModel);
    }on FirebaseAuthException catch (e) {
  print('FirebaseAuthException code: ${e.code}');
  print('FirebaseAuthException message: ${e.message}');
  throw FirebaseErrorHandler.handleAuthError(e);
  } catch (e) {
  throw FirebaseErrorHandler.handleGenericError(e);
  }
  }
}
