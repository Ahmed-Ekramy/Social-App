import 'package:dartz/dartz.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:social_app/core/errors/failures.dart';
import 'package:social_app/features/login/data/data_sources/login_data_source.dart';
import 'package:social_app/features/login/domain/repositories/login_domain_repo.dart';

class LoginDataRepo implements LoginDomainRepo{
  LoginDataSource loginDataSource;
  LoginDataRepo({required this.loginDataSource});
  @override
  Future<Either<Failure, UserCredential>> login(String email, String password) => loginDataSource.login(email, password);

  @override
  Future<Either<Failure, UserCredential>> signInWithGoogle() => loginDataSource.signInWithGoogle();

  @override
  Future<Either<Failure, UserCredential>> signInWithFacebook() => loginDataSource.signInWithFacebook();

  @override
  Future<Either<Failure, void>> logout() => loginDataSource.logout();

}