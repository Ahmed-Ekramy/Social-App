import 'package:firebase_auth/firebase_auth.dart';
import 'package:social_app/core/models/user_model.dart';

abstract class SignUpDataSource {
  Future<UserCredential> signUp({
    required String email,
    required String password,
    required String name,
  });
  Future<void> createUse({
    required UserModel userModel,
  });
}

