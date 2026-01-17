import 'package:dartz/dartz.dart';
import 'package:social_app/features/sign_up/domain/repositories/sign_up_repository.dart';

import '../../../../core/errors/failures.dart';
import '../../data/models/create_user_model.dart';

class CreateUseCase {
  SignUpRepository signUpRepository;

  CreateUseCase(this.signUpRepository);

  Future<Either<Failure, void>> call({
    required CreateUserModel userModel,
  }) => signUpRepository.createUse(userModel: userModel,
  );
}
