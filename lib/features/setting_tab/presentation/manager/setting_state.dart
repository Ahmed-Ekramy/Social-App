import 'package:social_app/core/models/user_model.dart';

abstract class SettingState {}

class SettingInitial extends SettingState {}

class GetUserLoadingState extends SettingState {}

class GetUserSuccessState extends SettingState {
  final UserModel userModel;

  GetUserSuccessState(this.userModel);
}


class GetUserErrorState extends SettingState {
  final String message;
  GetUserErrorState(this.message);
}
