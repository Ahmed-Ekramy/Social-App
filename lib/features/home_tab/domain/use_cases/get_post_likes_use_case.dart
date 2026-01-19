import 'package:dartz/dartz.dart';
import 'package:social_app/core/errors/failures.dart';
import 'package:social_app/core/models/user_model.dart';
import '../repositories/home_repository.dart';

class GetPostLikesUseCase {
  final HomeRepository repository;

  GetPostLikesUseCase(this.repository);

  Future<Either<Failure, List<UserModel>>> call(String postId) {
    return repository.getPostLikes(postId);
  }
}
