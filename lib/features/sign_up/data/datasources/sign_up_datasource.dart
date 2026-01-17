import 'package:dartz/dartz.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../../../../core/errors/failures.dart';
import '../models/create_user_model.dart';
import '../models/sign_up_model.dart';

abstract class SignUpDataSource {
  Future<UserCredential> signUp({
    required String email,
    required String password,
    required String name,
  });
  Future<void> createUse({
    required CreateUserModel userModel,
  });
}
