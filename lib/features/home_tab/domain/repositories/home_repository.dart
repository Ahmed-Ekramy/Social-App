import 'package:dartz/dartz.dart';
import 'package:social_app/core/errors/failures.dart';
import 'package:social_app/core/models/user_model.dart';
import 'package:social_app/features/post_tab/data/models/post_model.dart';

import '../../data/models/comment_model.dart';


abstract class HomeRepository {
  Future<Either<Failure, List<PostModel>>> getPosts();
  Future<Either<Failure, void>> likePost(String postId, UserModel userModel);
  Future<Either<Failure, void>> addComment(String postId, CommentModel commentModel);
  Future<Either<Failure, List<CommentModel>>> getComments(String postId);
  Future<Either<Failure, List<UserModel>>> getPostLikes(String postId);
}
