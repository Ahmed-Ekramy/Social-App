import 'package:dartz/dartz.dart';
import 'package:social_app/core/errors/failures.dart';
import 'package:social_app/features/post_tab/data/models/post_model.dart';
import '../repositories/home_repository.dart';

class GetPostsUseCase {
  final HomeRepository repository;

  GetPostsUseCase(this.repository);

  Future<Either<Failure, List<PostModel>>> call() {
    return repository.getPosts();
  }
}
