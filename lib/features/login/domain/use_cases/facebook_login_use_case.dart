import 'package:dartz/dartz.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../../../../core/errors/failures.dart';
import '../repositories/login_domain_repo.dart';

class FacebookLoginUseCase {
  final LoginDomainRepo loginDomainRepo;

  FacebookLoginUseCase({required this.loginDomainRepo});

  Future<Either<Failure, UserCredential>> call() => loginDomainRepo.signInWithFacebook();
}
