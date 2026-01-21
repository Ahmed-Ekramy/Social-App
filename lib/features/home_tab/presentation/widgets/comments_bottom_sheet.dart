import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:social_app/core/utils/text_style.dart';
import 'package:social_app/core/models/user_model.dart';
import 'package:social_app/features/home_tab/data/models/comment_model.dart';
import 'package:social_app/features/home_tab/presentation/manager/home_cubit.dart';
import 'package:social_app/features/home_tab/presentation/manager/home_state.dart';
import '../../../../features/users_tab/presentation/pages/user_profile_view.dart';


class CommentsBottomSheet extends StatelessWidget {
  final String postId;
  final HomeCubit homeCubit;

  const CommentsBottomSheet({super.key, required this.postId, required this.homeCubit});

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: homeCubit..getComments(postId),
      child: BlocBuilder<HomeCubit, HomeState>(
        builder: (context, state) {
          if (state is GetCommentsLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is GetCommentsSuccess) {
            if (state.comments.isEmpty) {
              return SizedBox(
                height: 400.h,
                child: const Center(child: Text("No comments yet")),
              );
            }
            return Container(
              height: 400.h,
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
              child: Column(
                children: [
                   Text("Comments", style: AppTextStyle.inter18w600(context)),
                   SizedBox(height: 16.h),
                  Expanded(
                    child: ListView.separated(
                      itemBuilder: (context, index) => _buildCommentItem(state.comments[index], context),
                      separatorBuilder: (context, index) => SizedBox(height: 16.h),
                      itemCount: state.comments.length,
                    ),
                  ),
                ],
              ),
            );
          } else if (state is GetPostLikesError) {
             return Center(child: Text(state.message));
          }
          return const SizedBox();
        },
      ),
    );
  }

  Widget _buildCommentItem(CommentModel comment, BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        InkWell(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => UserProfileView(
                  userModel: UserModel(
                    uId: comment.uId,
                    name: comment.name,
                    imageUrl: comment.userImage,
                  )
                ),
              ),
            );
          },
          child: CircleAvatar(
            radius: 20.r,
            backgroundImage: NetworkImage(comment.userImage ?? ""),
          ),
        ),
        SizedBox(width: 12.w),
        Expanded(
          child: Container(
            padding: EdgeInsets.all(12.w),
            decoration: BoxDecoration(
              color: Colors.grey[200],
              borderRadius: BorderRadius.circular(16.r),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(comment.name ?? "Unknown", style: AppTextStyle.inter16w600(context)),
                SizedBox(height: 4.h),
                Text(comment.text ?? "", style: AppTextStyle.inter14w400(context)),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
