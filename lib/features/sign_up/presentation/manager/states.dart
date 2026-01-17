import 'package:firebase_auth/firebase_auth.dart';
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

class AutovalidateModeState extends SignUpState {}

class VisibilityPasswordIconState extends SignUpState {}

class VisibilityConfirmPasswordIconState extends SignUpState {}
