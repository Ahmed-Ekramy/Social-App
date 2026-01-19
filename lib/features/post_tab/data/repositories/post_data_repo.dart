import 'package:dartz/dartz.dart';
import 'package:social_app/core/errors/failures.dart';
import 'package:social_app/features/post_tab/data/data_sources/post_data_source.dart';
import 'package:social_app/features/post_tab/data/models/post_model.dart';
import 'package:social_app/features/post_tab/domain/repositories/post_domain_repo.dart';

class PostDataRepo implements PostDomainRepo {
  PostDataSource  postDataSource;
  PostDataRepo(this.postDataSource);
  @override
  Future<Either<Failure, void>> createPost(PostModel postModel) => postDataSource.createPost(postModel);

}