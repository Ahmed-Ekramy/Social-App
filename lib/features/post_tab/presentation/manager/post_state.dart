import 'package:social_app/core/models/user_model.dart';

abstract class PostState {}

class PostInitial extends PostState {}

class GetUserDataLoadingState extends PostState {}

class GetUserDataSuccessState extends PostState {
  final UserModel userModel;
  GetUserDataSuccessState(this.userModel);
}


class GetUserDataErrorState extends PostState {
  final String error;
  GetUserDataErrorState(this.error);
}

class CreatePostLoadingState extends PostState {}
class CreatePostSuccessState extends PostState {}
class CreatePostErrorState extends PostState {
  final String error;
  CreatePostErrorState(this.error);
}

 class PostImageUploadLoadingState extends PostState {}
 class PostImageUploadSuccessState extends PostState {}
 class PostImageUploadErrorState extends PostState {
   final String message;
   PostImageUploadErrorState(this.message);
 }

class PostImagePickedSuccessState extends PostState {}

class PostImagePickedErrorState extends PostState {}

class RemovePostImageState extends PostState {}

class PostUpdateState extends PostState {}

