import 'package:dartz/dartz.dart';
import 'package:social_app/core/errors/failures.dart';
import 'package:social_app/core/models/user_model.dart';
import 'package:social_app/features/post_tab/data/models/post_model.dart';
import '../../data/models/comment_model.dart';

import '../../data/remote/data_sources/home_remote_data_source.dart';

import '../../domain/repositories/home_repository.dart';

class HomeRepositoryImpl implements HomeRepository {
  final HomeDataSource dataSource;

  HomeRepositoryImpl(this.dataSource);

  @override
  Future<Either<Failure, List<PostModel>>> getPosts() {
    return dataSource.getPosts();
  }

  @override
  Future<Either<Failure, void>> likePost(String postId, UserModel userModel) {
    return dataSource.likePost(postId, userModel);
  }

  @override
  Future<Either<Failure, void>> addComment(String postId, CommentModel commentModel) {
    return dataSource.addComment(postId, commentModel);
  }

  @override
  Future<Either<Failure, List<CommentModel>>> getComments(String postId) {
    return dataSource.getComments(postId);
  }

  @override
  Future<Either<Failure, List<UserModel>>> getPostLikes(String postId) {
    return dataSource.getPostLikes(postId);
  }
}


