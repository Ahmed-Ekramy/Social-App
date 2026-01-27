import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../repositories/login_domain_repo.dart';

class LogoutUseCase {
  final LoginDomainRepo loginDomainRepo;

  LogoutUseCase({required this.loginDomainRepo});

  Future<Either<Failure, void>> call() => loginDomainRepo.logout();
}
