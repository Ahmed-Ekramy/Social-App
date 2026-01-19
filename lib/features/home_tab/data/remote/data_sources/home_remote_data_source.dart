import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dartz/dartz.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:social_app/core/errors/failures.dart';
import 'package:social_app/core/errors/firebase_error_handler.dart';
import 'package:social_app/core/models/user_model.dart';
import 'package:social_app/features/post_tab/data/models/post_model.dart';

import '../../models/comment_model.dart';


abstract class HomeDataSource {
  Future<Either<Failure, List<PostModel>>> getPosts();
  Future<Either<Failure, void>> likePost(String postId, UserModel userModel);
  Future<Either<Failure, void>> addComment(String postId, CommentModel commentModel);
  Future<Either<Failure, List<CommentModel>>> getComments(String postId);
  Future<Either<Failure, List<UserModel>>> getPostLikes(String postId);
}

class HomeRemoteDataSource implements HomeDataSource {
  @override
  Future<Either<Failure, List<PostModel>>> getPosts() async {
    try {
      var result = await FirebaseFirestore.instance.collection("posts").get();
      List<PostModel> posts = [];
      
      String uId = FirebaseAuth.instance.currentUser!.uid;

      for (var doc in result.docs) {
        var likesResult = await doc.reference.collection("likes").get();
        var commentsResult = await doc.reference.collection("comments").get();
        int likesCount = likesResult.docs.length;
        int commentsCount = commentsResult.docs.length;
        bool isLiked = likesResult.docs.any((element) => element.id == uId);
        
        posts.add(PostModel.fromJson(
          doc.data(), 
          postId: doc.id, 
          likesCount: likesCount, 
          commentsCount: commentsCount,
          isLiked: isLiked
        ));
      }
      return Right(posts);
    } catch (e) {
      return Left(FirebaseErrorHandler.handleGenericError(e));
    }
  }

  @override
  Future<Either<Failure, void>> likePost(String postId, UserModel userModel) async {
    try {
      String uId = FirebaseAuth.instance.currentUser!.uid;
      var likeDoc = await FirebaseFirestore.instance
          .collection("posts")
          .doc(postId)
          .collection("likes")
          .doc(uId)
          .get();

      if (likeDoc.exists) {
        await likeDoc.reference.delete();
      } else {
        await likeDoc.reference.set({
          'like': true,
          'uId': userModel.uId,
          'name': userModel.name,
          'image': userModel.imageUrl,
        });
      }
      return const Right(null);
    } catch (e) {
      return Left(FirebaseErrorHandler.handleGenericError(e));
    }
  }

  @override
  Future<Either<Failure, void>> addComment(String postId, CommentModel commentModel) async {
    try {
      await FirebaseFirestore.instance
          .collection("posts")
          .doc(postId)
          .collection("comments")
          .add(commentModel.toJson());
      return const Right(null);
    } catch (e) {
      return Left(FirebaseErrorHandler.handleGenericError(e));
    }
  }

  @override
  Future<Either<Failure, List<CommentModel>>> getComments(String postId) async {
    try {
      var result = await FirebaseFirestore.instance
          .collection("posts")
          .doc(postId)
          .collection("comments")
          .orderBy('dateTime', descending: true)
          .get();

      List<CommentModel> comments = result.docs
          .map((e) => CommentModel.fromJson(e.data(), id: e.id))
          .toList();

      return Right(comments);
    } catch (e) {
      return Left(FirebaseErrorHandler.handleGenericError(e));
    }
  }

      @override
  Future<Either<Failure, List<UserModel>>> getPostLikes(String postId) async {
    try {
      var result = await FirebaseFirestore.instance
          .collection("posts")
          .doc(postId)
          .collection("likes")
          .get();

      List<UserModel> users = result.docs.map((e) {
        var data = e.data();
        if (data.containsKey('name')) {
             return UserModel(
               uId: data['uId'],
               name: data['name'],
               imageUrl: data['image'],
               email: '', bio: '', cover: '',
             );
        } else {
            // For legacy likes only containing 'like': true
             return UserModel(
               uId: e.id,
               name: "Unknown User",
               imageUrl: "", // logic to handle missing image or use placeholder
                email: '', bio: '', cover: '',
             );
        }
       
      }).toList();

      return Right(users);
    } catch (e) {
      return Left(FirebaseErrorHandler.handleGenericError(e));
    }
  }
}


