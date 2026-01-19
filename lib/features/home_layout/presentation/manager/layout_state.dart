import 'package:social_app/core/models/user_model.dart';

class LayoutState {}

final class LayoutInitial extends LayoutState {}
final class ChangeNavBarState extends LayoutState {}

final class GetUserLoading extends LayoutState {}
final class GetUserSuccess extends LayoutState {
  final UserModel userModel;
  GetUserSuccess(this.userModel);
}
final class GetUserError extends LayoutState {
  final String error;
  GetUserError(this.error);
}
