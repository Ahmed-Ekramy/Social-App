 import '../../../../core/models/user_model.dart';

class ChatState {}

final class ChatInitial extends ChatState {}
final class GetUsersLoading extends ChatState {}
final class GetUsersSuccess extends ChatState {
  final List<UserModel> users;

  GetUsersSuccess(this.users);
}
final class GetUsersError extends ChatState {}

