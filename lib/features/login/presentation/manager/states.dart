import 'package:firebase_auth/firebase_auth.dart';

class LoginState{}
class LoginInitialState extends LoginState{}
class VisibilityIconState extends LoginState{}
class LoginLoadingState extends LoginState{}
class LoginSuccessState extends LoginState{
  final UserCredential user;
  LoginSuccessState(this.user);
}
class LoginErrorState extends LoginState {
  final String message;
  LoginErrorState(this.message);
}

class AutovalidateModeState extends LoginState {}