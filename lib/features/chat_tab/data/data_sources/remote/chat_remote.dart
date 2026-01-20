import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dartz/dartz.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:social_app/core/errors/failures.dart';
import 'package:social_app/core/models/user_model.dart';
import 'package:social_app/features/chat_tab/data/data_sources/chat_data_source.dart';

import '../../../../../core/errors/firebase_error_handler.dart';
import '../../../../../core/utils/constant.dart';

class ChatRemote implements ChatDataSource{
  List<UserModel> users = [];
  @override
  Future<Either<Failure, List<UserModel>>> getUsers() async{
    try {
      var user =await FirebaseFirestore.instance.collection("users").get();

      for (var user in user.docs) {
        users.add(UserModel.fromJson(user.data()));
      }
      return Right(users);
    }on FirebaseAuthException catch (e) {
      throw FirebaseErrorHandler.handleAuthError(e);
    } catch (e) {
      throw FirebaseErrorHandler.handleGenericError(e);
    }
  }
}