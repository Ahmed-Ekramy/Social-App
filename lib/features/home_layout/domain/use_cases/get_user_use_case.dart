import 'package:dartz/dartz.dart';
import 'package:social_app/core/models/user_model.dart';

import '../../../../core/errors/failures.dart';
import '../repositories/layout_domain_repo.dart';

class GetUserUseCase{
  LayoutDomainRepo layoutDomainRepo;
  GetUserUseCase(this.layoutDomainRepo);
  Future<Either<Failure, UserModel>> call(String uId)  {
    return  layoutDomainRepo.getUser(uId);
  }
}
