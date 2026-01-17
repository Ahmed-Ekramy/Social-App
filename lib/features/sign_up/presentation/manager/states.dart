import 'package:firebase_auth/firebase_auth.dart';

import '../../data/models/create_user_model.dart';
abstract class SignUpState {}

class SignUpInitialState extends SignUpState {}

class SignUpLoadingState extends SignUpState {}

class SignUpSuccessState extends SignUpState {
  final UserCredential user;
  SignUpSuccessState(this.user);
}

class SignUpErrorState extends SignUpState {
  final String message;
  SignUpErrorState(this.message);
}
class CreateUserLoadingState extends SignUpState {}
class CreateUserSuccessState extends SignUpState {
}
class CreateUserErrorState extends SignUpState {
  final String message;
  CreateUserErrorState(this.message);
}


class AutovalidateModeState extends SignUpState {}

class VisibilityPasswordIconState extends SignUpState {}

class VisibilityConfirmPasswordIconState extends SignUpState {}
