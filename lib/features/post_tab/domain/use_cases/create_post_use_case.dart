import 'package:dartz/dartz.dart';

import '../../../../core/errors/failures.dart';
import '../../data/models/post_model.dart';
import '../repositories/post_domain_repo.dart';

class CreatePostUseCase {
  PostDomainRepo postDomainRepo;
  CreatePostUseCase(this.postDomainRepo);

Future<Either<Failure, void>> call(PostModel postModel) async {
  return await postDomainRepo.createPost(postModel);
}
}
