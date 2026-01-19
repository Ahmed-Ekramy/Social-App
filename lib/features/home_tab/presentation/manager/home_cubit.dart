import 'package:flutter/cupertino.dart';
import 'package:social_app/core/models/user_model.dart';
import 'package:social_app/features/home_tab/data/models/comment_model.dart';
import '../../domain/use_cases/add_comment_use_case.dart';
import '../../domain/use_cases/get_comments_use_case.dart';
import '../../domain/use_cases/get_post_likes_use_case.dart';
import 'package:flutter_bloc/flutter_bloc.dart';


import 'package:social_app/features/post_tab/data/models/post_model.dart';
import '../../domain/use_cases/get_posts_use_case.dart';
import '../../domain/use_cases/like_post_use_case.dart';
import 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  final GetPostsUseCase getPostsUseCase;
  final LikePostUseCase likePostUseCase;
  final AddCommentUseCase addCommentUseCase;
  final GetCommentsUseCase getCommentsUseCase;
  final GetPostLikesUseCase getPostLikesUseCase;
  final TextEditingController textCommentController = TextEditingController();


  HomeCubit(
    this.getPostsUseCase, 
    this.likePostUseCase,
    this.addCommentUseCase,
    this.getCommentsUseCase,
    this.getPostLikesUseCase,
  ) : super(HomeInitial());

  static HomeCubit get(context) => BlocProvider.of(context);

  List<PostModel> posts = [];
  
  void getPosts() async {
    emit(GetPostsLoading());
    var result = await getPostsUseCase.call();
    result.fold(
      (failure) => emit(GetPostsError(failure.message)),
      (postsList) {
        posts = postsList;
        emit(GetPostsSuccess(posts));
      },
    );
  }

  void likePost(String postId, UserModel userModel) async {
    int postIndex = posts.indexWhere((element) => element.postId == postId);
    if (postIndex != -1) {
      bool isLiked = posts[postIndex].isLiked ?? false;
      int likesCount = posts[postIndex].likesCount ?? 0;
      posts[postIndex].isLiked = !isLiked;
      posts[postIndex].likesCount = isLiked ? (likesCount - 1) : (likesCount + 1);
      emit(GetPostsSuccess(posts)); 
    }

    var result = await likePostUseCase.call(postId, userModel);
    result.fold(
      (failure) {
        emit(LikePostError(failure.message));
      },
      (success) {
        emit(LikePostSuccess());
      },
    );
  }

  void addComment(String postId, String text, UserModel userModel) async {
    // 1. Optimistic Update for Post Card (Comment Count)
    int postIndex = posts.indexWhere((element) => element.postId == postId);
    if (postIndex != -1) {
      int commentsCount = posts[postIndex].commentsCount ?? 0;
      posts[postIndex].commentsCount = commentsCount + 1;
      emit(GetPostsSuccess(posts));
    }

    emit(AddCommentLoading());
    CommentModel comment = CommentModel(
      commentId: '', // Will be generated or handled
      postId: postId,
      uId: userModel.uId!,
      name: userModel.name!,
      userImage: userModel.imageUrl!,
      text: text,
      dateTime: DateTime.now().toString(),
    );

    var result = await addCommentUseCase.call(postId, comment);
    result.fold(
      (failure) {
        // Rollback optimistic update on error
        if (postIndex != -1) {
           posts[postIndex].commentsCount = (posts[postIndex].commentsCount ?? 1) - 1;
           emit(GetPostsSuccess(posts));
        }
        emit(AddCommentError(failure.message));
      },
      (success) {
        emit(AddCommentSuccess());
        // Refresh comments list for the bottom sheet
        getComments(postId); 
      },
    );
  }

  void getComments(String postId) async {
    emit(GetCommentsLoading());
    var result = await getCommentsUseCase.call(postId);
    result.fold(
      (failure) => emit(GetPostLikesError(failure.message)),
      (comments) => emit(GetCommentsSuccess(comments)),
    );
  }

  void getPostLikes(String postId) async {
    emit(GetPostLikesLoading());
    var result = await getPostLikesUseCase.call(postId);
    result.fold(
      (failure) => emit(GetPostLikesError(failure.message)),
      (users) => emit(GetPostLikesSuccess(users)),
    );
  }
}
