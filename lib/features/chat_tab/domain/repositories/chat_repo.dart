import 'package:dartz/dartz.dart';

import '../../../../core/errors/failures.dart';
import '../../../../core/models/user_model.dart';

abstract class ChatRepo {
  Future<Either<Failure, List<UserModel>>> getUsers();
}