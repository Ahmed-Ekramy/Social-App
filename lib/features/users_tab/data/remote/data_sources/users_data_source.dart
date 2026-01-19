import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dartz/dartz.dart';
import 'package:social_app/core/errors/failures.dart';
import 'package:social_app/core/errors/firebase_error_handler.dart';
import 'package:social_app/core/models/user_model.dart';

abstract class UsersDataSource {
  Future<Either<Failure, List<UserModel>>> searchUsers(String query);
}

class UsersRemoteDataSource implements UsersDataSource {
  @override
  Future<Either<Failure, List<UserModel>>> searchUsers(String query) async {
    try {
      // Simple search: check if name starts with query
      // Firestore doesn't support full text search natively without 3rd party like Algolia
      // We'll use a simple approach: fetch users properly or use a workaround.
      // Ideally, we'd store a `searchName` field as lowercase.
      // For now, let's just fetch all and filter in memory if the list is small, 
      // OR better: use >= query and <= query + '\uf8ff'
      
      var result = await FirebaseFirestore.instance
          .collection('users')
          .where('name', isGreaterThanOrEqualTo: query)
          .where('name', isLessThanOrEqualTo: '$query\uf8ff')
          .get();

      List<UserModel> users = result.docs
          .map((e) => UserModel.fromJson(e.data()))
          .toList();

      return Right(users);
    } catch (e) {
      return Left(FirebaseErrorHandler.handleGenericError(e));
    }
  }
}
