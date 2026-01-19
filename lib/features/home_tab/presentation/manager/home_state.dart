import 'package:social_app/core/models/user_model.dart';
import 'package:social_app/features/post_tab/data/models/post_model.dart';
import '../../data/models/comment_model.dart';



abstract class HomeState {}

class HomeInitial extends HomeState {}

class GetPostsLoading extends HomeState {}

class GetPostsSuccess extends HomeState {
  final List<PostModel> posts;
  GetPostsSuccess(this.posts);
}

class GetPostsError extends HomeState {
  final String message;
  GetPostsError(this.message);
}

class LikePostLoading extends HomeState {}
class LikePostSuccess extends HomeState {}
class LikePostError extends HomeState {
  final String message;
  LikePostError(this.message);
}

class AddCommentLoading extends HomeState {}
class AddCommentSuccess extends HomeState {}
class AddCommentError extends HomeState {
  final String message;
  AddCommentError(this.message);
}

class GetCommentsLoading extends HomeState {}
class GetCommentsSuccess extends HomeState {
  final List<CommentModel> comments;
  GetCommentsSuccess(this.comments);
}
class GetPostLikesLoading extends HomeState {}
class GetPostLikesSuccess extends HomeState {
  final List<UserModel> users;
  GetPostLikesSuccess(this.users);
}
class GetPostLikesError extends HomeState {
  final String message;
  GetPostLikesError(this.message);
}


