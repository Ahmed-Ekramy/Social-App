import 'package:dartz/dartz.dart';
import 'package:social_app/core/errors/failures.dart';
import 'package:social_app/core/models/user_model.dart';

abstract class UsersRepository {
  Future<Either<Failure, List<UserModel>>> searchUsers(String query);
}
