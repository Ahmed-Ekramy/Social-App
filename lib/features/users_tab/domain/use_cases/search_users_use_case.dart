import 'package:dartz/dartz.dart';
import 'package:social_app/core/errors/failures.dart';
import 'package:social_app/core/models/user_model.dart';
import '../repositories/users_repository.dart';

class SearchUsersUseCase {
  final UsersRepository repository;

  SearchUsersUseCase(this.repository);

  Future<Either<Failure, List<UserModel>>> call(String query) {
    return repository.searchUsers(query);
  }
}
