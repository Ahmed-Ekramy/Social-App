import 'package:dartz/dartz.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:social_app/features/login/domain/repositories/login_domain_repo.dart';

import '../../../../core/errors/failures.dart';

class LoginUseCase {
  LoginDomainRepo loginDomainRepo;

  LoginUseCase(this.loginDomainRepo);

  Future<Either<Failure, UserCredential>> call(String email, String password) =>
      loginDomainRepo.login(email, password);

}