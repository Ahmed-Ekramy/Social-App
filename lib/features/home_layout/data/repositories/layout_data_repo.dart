import 'package:dartz/dartz.dart';
import 'package:social_app/core/models/user_model.dart';

import '../../../../core/errors/failures.dart';
import '../../domain/repositories/layout_domain_repo.dart';
import '../remote/data_sources/layout_data_source.dart';

class LayoutDataRepo implements LayoutDomainRepo {
  LayoutDataSource layoutDataSource;

  LayoutDataRepo(this.layoutDataSource);

  @override
  Future<Either<Failure, UserModel>> getUser( String uId) =>layoutDataSource.getUser(uId);
}
