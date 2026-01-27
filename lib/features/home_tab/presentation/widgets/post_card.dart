import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:readmore/readmore.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:social_app/core/shared_widget/cached_image_widget.dart';
import 'package:social_app/core/utils/app_color.dart';
import 'package:social_app/core/utils/app_images.dart';
import 'package:social_app/core/utils/text_style.dart';
import 'package:social_app/features/post_tab/data/models/post_model.dart';
import 'package:social_app/features/home_tab/presentation/widgets/comments_bottom_sheet.dart';
import 'package:social_app/features/home_tab/presentation/widgets/likes_bottom_sheet.dart';
import '../../../../features/home_layout/presentation/manager/layout_cubit.dart';
import '../../../../features/users_tab/presentation/pages/user_profile_view.dart';
import 'package:social_app/core/models/user_model.dart';

import '../manager/home_cubit.dart';
import '../../../../features/home_layout/presentation/manager/layout_cubit.dart';


class PostCard extends StatelessWidget {
  final PostModel postModel;
  const PostCard({super.key, required this.postModel});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Theme.of(context).cardColor,
      elevation: 0,
      margin: EdgeInsets.symmetric(vertical: 8.h, horizontal: 8.w),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8.r),
        side: BorderSide(color: Theme.of(context).dividerColor, width: 0.5),
      ),
      child: Padding(
        padding: EdgeInsets.all(12.r),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              crossAxisAlignment:  CrossAxisAlignment.start,
              children: [
                InkWell(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => UserProfileView(
                          userModel: UserModel(
                            uId: postModel.id,
                            name: postModel.name,
                            imageUrl: postModel.userImage,
                          )
                        ),
                      ),
                    );
                  },
                  child: CircleAvatar(
                    radius: 24.r,
                    backgroundImage: CachedNetworkImageProvider(
                      postModel.userImage ?? "https://fastpng.com/images/file/default-png-lmy4k0ke9wcvs5bc.png",
                    ),
                  ),
                ),
                SizedBox(width: 12.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text(
                            postModel.name ?? "Unknown User",
                            style: AppTextStyle.inter16w600(context),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          SizedBox(width: 4.w),
                          SvgPicture.asset(
                            AppImages.checkCircle,
                            colorFilter: ColorFilter.mode(
                              AppColors.primaryColor,
                              BlendMode.srcIn,
                            ),
                            height: 18.h,
                          ),
                        ],
                      ),
                      Text(
                       postModel.dateTime?.substring(0,10)?? "Just now",
                        style: AppTextStyle.inter14w400(context),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            SizedBox(height: 12.h),
            if (postModel.textPost != null && postModel.textPost!.isNotEmpty)
              ReadMoreText(
                postModel.textPost!,
                trimLines: 3,
                colorClickableText: AppColors.primaryColor,
                trimMode: TrimMode.Line,
                trimCollapsedText: 'Show more',
                trimExpandedText: 'Show less',
                style: AppTextStyle.inter16w400(context),
                moreStyle: AppTextStyle.inter14w400(context).copyWith(
                  color: AppColors.primaryColor,
                  fontWeight: FontWeight.bold,
                ),
              ),
            if (postModel.postImage != null && postModel.postImage!.isNotEmpty)
              Column(
                children: [
                  SizedBox(height: 12.h),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8.r),
                    child: CachedImageWidget(
                      imageUrl: postModel.postImage??"https://fastpng.com/images/file/default-png-lmy4k0ke9wcvs5bc.png",
                      width: double.infinity,
                      height: 200.h,
                      fit: BoxFit.cover,
                    ),
                  ),
                ],
              ),
            SizedBox(height: 12.h),
            // Stats: Likes, Comments
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                InkWell(
                  onTap: () {
                    showModalBottomSheet(
                      context: context, 
                      builder: (_) => LikesBottomSheet(
                        postId: postModel.postId!, 
                        homeCubit: HomeCubit.get(context),
                      )
                    );
                  },
                  child: Row(
                    children: [
                      Icon(
                         FontAwesomeIcons.heart,
                        color: Colors.red,
                        size: 18,
                      ),
                      SizedBox(width: 6.w),
                      Text("${postModel.likesCount ?? 0}", 
                        style: AppTextStyle.inter14w400(context)
                      ),
                    ],
                  ),
                ),
                InkWell(
                  onTap: () {
                     showModalBottomSheet(
                      context: context,
                      builder: (_) => CommentsBottomSheet(
                        postId: postModel.postId!,
                        homeCubit: HomeCubit.get(context),
                      ),
                    );
                  },
                  child: Row(
                    children: [
                      const Icon(FontAwesomeIcons.comment, color: Colors.amber, size: 18),
                      SizedBox(width: 6.w),
                      Text("${postModel.commentsCount ?? 0} comments", 
                        style: AppTextStyle.inter14w400(context)
                      ),
                    ],
                  ),
                ),
              ],
            ),
            Padding(
              padding: EdgeInsets.symmetric(vertical: 8.h),
              child: Divider(color: Theme.of(context).dividerColor),
            ),
            // Footer: Comment Input
            Row(
              children: [
                CircleAvatar(
                  radius: 16.r,
                  backgroundImage:  CachedNetworkImageProvider(
                    postModel.userImage ?? "https://fastpng.com/images/file/default-png-lmy4k0ke9wcvs5bc.png" ,
                  ),
                ),
                SizedBox(width: 10.w),
                Expanded(
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 12.w),
                    decoration: BoxDecoration(
                      color: Theme.of(context).inputDecorationTheme.fillColor ?? Theme.of(context).scaffoldBackgroundColor, // Use scaffold background or specific input color
                      borderRadius: BorderRadius.circular(20.r),
                      border: Border.all(color: Theme.of(context).dividerColor)
                    ),
                    child: TextField(
                      controller: HomeCubit.get(context).textCommentController,
                      cursorColor: AppColors.primaryColor,
                      style: TextStyle(color: Theme.of(context).textTheme.bodyMedium?.color),
                      decoration: InputDecoration(
                        hintText: "Write a comment...",
                        hintStyle: AppTextStyle.inter14w400(context),
                        border: InputBorder.none,
                        contentPadding: EdgeInsets.symmetric(vertical: 8.h),
                      ),
                      onSubmitted: (value) {
                        if (value.isNotEmpty && postModel.postId != null) {
                          HomeCubit.get(context).addComment(
                              postModel.postId!, 
                              value, 
                              LayoutCubit.get(context).userModel!);
                          HomeCubit.get(context).textCommentController.clear();
                        }
                      },
                    ),
                  ),
                ),
                SizedBox(width: 10.w),
                  InkWell(
                   onTap: () {
                     if (postModel.postId != null) {
                       HomeCubit.get(context).likePost(
                         postModel.postId!,
                         LayoutCubit.get(context).userModel!
                       );
                     }
                   },
                   child: Icon(
                     (postModel.isLiked ?? false) ? FontAwesomeIcons.solidHeart : FontAwesomeIcons.heart,
                    color: Colors.red,
                    size: 20.sp,
                                   ),
                 ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
