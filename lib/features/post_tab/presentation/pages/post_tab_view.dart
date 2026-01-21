import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:social_app/core/utils/app_color.dart';
import 'package:social_app/core/utils/text_style.dart';
import 'package:social_app/features/home_layout/presentation/manager/layout_cubit.dart';
import 'package:social_app/features/home_layout/presentation/manager/layout_state.dart';
import 'package:social_app/features/home_tab/presentation/pages/home_tab_view.dart';
import 'package:social_app/features/post_tab/presentation/manager/post_cubit.dart';
import 'package:social_app/features/post_tab/presentation/manager/post_state.dart';

import '../../data/data_sources/remote/post_remote.dart';

class PostTabView extends StatelessWidget {
  const PostTabView({super.key});

  @override
  Widget build(BuildContext context) {

    return BlocProvider(
      create: (context) =>
          PostCubit(PostRemote())
            ..userModel = LayoutCubit.get(context).userModel,
      child: BlocConsumer<PostCubit, PostState>(
        listener: (context, state) {
          if (state is CreatePostSuccessState) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Post Created Successfully'),
                backgroundColor: Colors.green,
              ),
            );
            // Navigator.push(context, MaterialPageRoute(builder: (context) => const HomeTabView()));
            PostCubit.get(context).textPostController.clear();
            PostCubit.get(context).removePostImage();
          } else if (state is CreatePostErrorState) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.error), backgroundColor: Colors.red),
            );
          }
        },
        builder: (context, state) {
          var cubit = PostCubit.get(context);
          cubit.userModel ??= LayoutCubit.get(context).userModel;
          var textPost = cubit.textPostController;
          var userModel = cubit.userModel;

          return SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.all(16.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 20.h),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Create Post', style: AppTextStyle.inter18w600(context)),
                      Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: 8.w,
                          vertical: 8.h,
                        ),
                        child: ElevatedButton(
                          onPressed: (cubit.postImage == null && textPost.text.isEmpty)
                              ? null
                              : () {
                                  if (cubit.postImage != null) {
                                    cubit.uploadPostImage();
                                  } else {
                                    cubit.createPost();
                                  }
                                },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: (cubit.postImage == null && textPost.text.isEmpty)
                                ? Colors.grey[350]
                                : AppColors.primaryColor,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(20.r),
                            ),
                            elevation: 0,
                          ),
                          child: Text(
                            'Post',
                            style: AppTextStyle.inter16w500white,
                          ),
                        ),
                      ),
                    ],
                  ),
                  if (state is CreatePostLoadingState ||
                      state is PostImageUploadLoadingState)
                    LinearProgressIndicator(color: AppColors.primaryColor),
                  SizedBox(height: 20.h),
                  if (userModel != null)
                    Row(
                      children: [
                        CircleAvatar(
                          radius: 25.r,
                          backgroundImage: NetworkImage(
                            userModel.imageUrl ??
                                "https://fastpng.com/images/file/default-png-lmy4k0ke9wcvs5bc.png",
                          ),
                        ),
                        SizedBox(width: 12.w),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              userModel.name ?? "",
                              style: AppTextStyle.inter16w600(context),
                            ),
                            SizedBox(height: 4.h),
                            Container(
                              padding: EdgeInsets.symmetric(
                                horizontal: 8.w,
                                vertical: 2.h,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.grey[100],
                                borderRadius: BorderRadius.circular(4.r),
                              ),
                              child: Row(
                                children: [
                                  Icon(
                                    Icons.public,
                                    size: 14.sp,
                                    color: Colors.grey[600],
                                  ),
                                  SizedBox(width: 4.w),
                                  Text(
                                    'Public',
                                    style: AppTextStyle
                                        .inter14w400(context)
                                        .copyWith(fontSize: 12.sp, color: AppColors.mediumGrayColor),
                                  ),
                                  Icon(
                                    Icons.arrow_drop_down,
                                    size: 18.sp,
                                    color: Colors.grey[600],
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ],
                    )
                  else
                    const Text('Loading user data...'),
                  SizedBox(height: 20.h),
                  TextField(
                    controller: cubit.textPostController,
                    cursorColor: AppColors.primaryColor,
                    cursorHeight: 20.h,
                    cursorWidth: 2.w,
                    maxLines: null,
                    onChanged: (value) {
                      cubit.postUpdate();
                    },
                    decoration: InputDecoration(
                      hintText: "What's on your mind?",
                      hintStyle: AppTextStyle.inter16w500(context).copyWith(
                        color: Colors.grey[400],
                      ),
                    border: InputBorder.none,
                    ),
                    style: AppTextStyle.inter16w400(context),
                  ),
                  if (cubit.postImage != null) SizedBox(height: 20.h),
                  if (cubit.postImage != null)
                    Stack(
                      alignment: Alignment.topRight,
                      children: [
                        Container(
                          width: double.infinity,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8.r),
                            image: DecorationImage(
                              image: FileImage(cubit.postImage!),
                              fit: BoxFit.cover,
                            ),
                          ),
                          constraints: BoxConstraints(maxHeight: 300.h),
                        ),
                        Padding(
                          padding: EdgeInsets.all(8.w),
                          child: CircleAvatar(
                            radius: 15.r,
                            backgroundColor: Colors.black.withOpacity(0.5),
                            child: IconButton(
                              iconSize: 16.sp,
                              icon: const Icon(
                                Icons.close,
                                color: Colors.white,
                              ),
                              onPressed: () {
                                cubit.removePostImage();
                              },
                            ),
                          ),
                        ),
                      ],
                    ),
                  SizedBox(height: 20.h),
                  Row(
                    children: [
                      Expanded(
                        child: TextButton(
                          onPressed: () {
                            cubit.pickPostImage();
                          },
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.image, color: AppColors.primaryColor),
                              SizedBox(width: 8.w),
                              Text(
                                'Add Image',
                                style: AppTextStyle.inter16w600Primary,
                              ),
                            ],
                          ),
                        ),
                      ),
                      Expanded(child: Container()),
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
