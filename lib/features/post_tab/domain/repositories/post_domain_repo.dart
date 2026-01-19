import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../../data/models/post_model.dart';

abstract class PostDomainRepo {
  Future<Either<Failure, void>> createPost(PostModel postModel);
}