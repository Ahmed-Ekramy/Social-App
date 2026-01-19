import 'package:dartz/dartz.dart';

import '../../../../core/errors/failures.dart';
import '../models/post_model.dart';

abstract class PostDataSource {
  Future<Either<Failure, void>> createPost(PostModel postModel);
}