import 'package:dartz/dartz.dart';
import 'package:social_app/core/errors/failures.dart';
import 'package:social_app/core/models/user_model.dart';
import '../repositories/home_repository.dart';


class LikePostUseCase {
  final HomeRepository repository;

  LikePostUseCase(this.repository);

  Future<Either<Failure, void>> call(String postId, UserModel userModel) {
    return repository.likePost(postId, userModel);
  }
}
