import 'package:dartz/dartz.dart';
import 'package:social_app/core/errors/failures.dart';
import '../../data/models/comment_model.dart';
import '../repositories/home_repository.dart';

class AddCommentUseCase {
  final HomeRepository repository;

  AddCommentUseCase(this.repository);

  Future<Either<Failure, void>> call(String postId, CommentModel commentModel) {
    return repository.addComment(postId, commentModel);
  }
}
