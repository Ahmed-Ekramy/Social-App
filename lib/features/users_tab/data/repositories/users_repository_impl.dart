import 'package:dartz/dartz.dart';
import 'package:social_app/core/errors/failures.dart';
import 'package:social_app/core/models/user_model.dart';
import '../../data/remote/data_sources/users_data_source.dart';
import '../../domain/repositories/users_repository.dart';

class UsersRepositoryImpl implements UsersRepository {
  final UsersDataSource dataSource;

  UsersRepositoryImpl(this.dataSource);

  @override
  Future<Either<Failure, List<UserModel>>> searchUsers(String query) {
    return dataSource.searchUsers(query);
  }
}
