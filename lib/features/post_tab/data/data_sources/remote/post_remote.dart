import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dartz/dartz.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:social_app/core/errors/failures.dart';
import 'package:social_app/features/post_tab/data/data_sources/post_data_source.dart';
import 'package:social_app/features/post_tab/data/models/post_model.dart';
import '../../../../../core/errors/firebase_error_handler.dart';

class PostRemote implements PostDataSource {
  @override
  Future<Either<Failure, void>> createPost(PostModel postModel) async {
    try {
      await FirebaseFirestore.instance.collection("posts").add(postModel.toJson());
      return const Right(null);
    } on FirebaseAuthException catch (e) {
      return Left(FirebaseErrorHandler.handleAuthError(e));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}
