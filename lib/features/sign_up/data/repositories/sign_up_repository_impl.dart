import 'package:dartz/dartz.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:social_app/features/sign_up/data/models/create_user_model.dart';
import '../../../../core/errors/failures.dart';
import '../../domain/repositories/sign_up_repository.dart';
import '../datasources/sign_up_datasource.dart';

class SignUpRepositoryImpl implements SignUpRepository {
  final SignUpDataSource dataSource;

  SignUpRepositoryImpl(this.dataSource);

  @override
  Future<Either<Failure, UserCredential>> signUp({
    required String email,
    required String password,
    required String name,
  }) async {
    try {
      final result = await dataSource.signUp(
        email: email,
        password: password,
        name: name,
      );
      return Right(result);
    } on Failure catch (failure) {
      return Left(failure);
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> createUse({
    required CreateUserModel userModel,
  })async {
    try {
      final result = await dataSource.createUse(userModel: userModel);
      return Right(result);
    } on Failure catch (failure) {
      return Left(failure);
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }
}
