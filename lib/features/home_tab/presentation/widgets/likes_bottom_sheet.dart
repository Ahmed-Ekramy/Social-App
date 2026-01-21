import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:social_app/core/utils/text_style.dart';
import 'package:social_app/features/home_tab/presentation/manager/home_cubit.dart';
import 'package:social_app/features/home_tab/presentation/manager/home_state.dart';
import '../../../../features/users_tab/presentation/pages/user_profile_view.dart';


class LikesBottomSheet extends StatelessWidget {
  final String postId;
  final HomeCubit homeCubit;

  const LikesBottomSheet({super.key, required this.postId, required this.homeCubit});

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: homeCubit..getPostLikes(postId),
      child: BlocBuilder<HomeCubit, HomeState>(
        builder: (context, state) {
          if (state is GetPostLikesLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is GetPostLikesSuccess) {
            if (state.users.isEmpty) {
              return SizedBox(
                height: 400.h,
                child: const Center(child: Text("No likes yet")),
              );
            }
            return Container(
              height: 400.h,
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
              child: Column(
                children: [
                   Text("Likes", style: AppTextStyle.inter18w600(context)),
                   SizedBox(height: 16.h),
                  Expanded(
                    child: ListView.separated(
                      itemBuilder: (context, index) {
                        final user = state.users[index];
                        return InkWell(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => UserProfileView(userModel: user),
                              ),
                            );
                          },
                          child: Row(
                            children: [
                              CircleAvatar(
                                radius: 20.r,
                                backgroundImage: NetworkImage(
                                  user.imageUrl != null && user.imageUrl!.isNotEmpty 
                                  ? user.imageUrl! 
                                  : "https://fastpng.com/images/file/default-png-lmy4k0ke9wcvs5bc.png"
                                ),
                              ),
                              SizedBox(width: 12.w),
                              Text(user.name ?? "Unknown", style: AppTextStyle.inter16w600(context)),
                            ],
                          ),
                        );
                      },
                      separatorBuilder: (context, index) => SizedBox(height: 16.h),
                      itemCount: state.users.length,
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
}
