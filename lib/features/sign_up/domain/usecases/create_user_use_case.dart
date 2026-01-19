import 'package:dartz/dartz.dart';
import 'package:social_app/core/models/user_model.dart';

import '../../../../core/errors/failures.dart';
import '../repositories/sign_up_repository.dart';

class CreateUseCase {
  SignUpRepository signUpRepository;

  CreateUseCase(this.signUpRepository);

  Future<Either<Failure, void>> call({
    required UserModel userModel,
  }) => signUpRepository.createUse(userModel: userModel,
  );
}

