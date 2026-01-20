 import 'package:dartz/dartz.dart';
import 'package:social_app/features/chat_tab/domain/repositories/chat_repo.dart';

import '../../../../core/errors/failures.dart';
import '../../../../core/models/user_model.dart';

class GetUserUseCase {
  ChatRepo chatRepo;

  GetUserUseCase(this.chatRepo);
  Future<Either<Failure, List<UserModel>>> call()  {
    return  chatRepo.getUsers();
  }
}



