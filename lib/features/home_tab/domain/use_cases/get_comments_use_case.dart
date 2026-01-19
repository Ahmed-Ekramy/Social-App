import 'package:dartz/dartz.dart';
import 'package:social_app/core/errors/failures.dart';
import '../../data/models/comment_model.dart';
import '../repositories/home_repository.dart';

class GetCommentsUseCase {
  final HomeRepository repository;

  GetCommentsUseCase(this.repository);

  Future<Either<Failure, List<CommentModel>>> call(String postId) {
    return repository.getComments(postId);
  }
}
