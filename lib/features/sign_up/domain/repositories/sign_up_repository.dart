import 'package:dartz/dartz.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../../../../core/errors/failures.dart';
import '../../data/models/create_user_model.dart';

abstract class SignUpRepository {
  Future<Either<Failure, UserCredential>> signUp({
    required String email,
    required String password,
    required String name,
  });
  Future<Either<Failure, void>> createUse({
    required CreateUserModel userModel,
  });
}
