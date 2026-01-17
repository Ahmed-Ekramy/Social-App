import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:readmore/readmore.dart';
import 'package:social_app/core/shared_widget/custom_text_form_field.dart';
import 'package:social_app/core/utils/app_color.dart';
import 'package:social_app/core/utils/app_images.dart';
import 'package:social_app/core/utils/text_style.dart';

class PostCard extends StatelessWidget {
  const PostCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      elevation: 0,
      margin: EdgeInsets.symmetric(vertical: 8.h, horizontal: 12.w),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8.r),
        side: BorderSide(color: Colors.grey.shade300, width: 0.5),
      ),
      child: Padding(
        padding: EdgeInsets.all(12.r),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            // Header: Avatar, Name, Verified, Date
            Row(
              children: [
                CircleAvatar(
                  radius: 24.r,
                  backgroundImage: const AssetImage(
                    'assets/images/cherry-731.png',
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
                            "Ahmed Ekramy",
                            style: AppTextStyle.inter16w600Black,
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
                        "Yesterday at 1:09 PM",
                        style: AppTextStyle.inter14w400mediumGrayColor,
                      ),
                    ],
                  ),
                ),
                IconButton(
                  onPressed: () {},
                  icon: const Icon(Icons.more_horiz),
                ),
              ],
            ),
            SizedBox(height: 12.h),
            // Post Content with ReadMore
            ReadMoreText(
              "This is a sample post content. It should show up to three lines and then have a read more option if it's longer than that. This is to test the multi-line truncation and expansion logic. " * 3,
              trimLines: 3,
              colorClickableText: AppColors.primaryColor,
              trimMode: TrimMode.Line,
              trimCollapsedText: 'Show more',
              trimExpandedText: 'Show less',
              style: AppTextStyle.inter16w400Black,
              moreStyle: AppTextStyle.inter14w400mediumGrayColor.copyWith(
                color: AppColors.primaryColor,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 12.h),
            // Post Image
            ClipRRect(
              borderRadius: BorderRadius.circular(8.r),
              child: Image.asset(
                "assets/images/WhatsApp Image 2025-12-17 at 1.09.18 PM.jpeg",
                width: double.infinity,
                height: 200.h,
                fit: BoxFit.cover,
              ),
            ),
            SizedBox(height: 12.h),
            // Stats: Likes, Comments
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    const Icon(FontAwesomeIcons.heart, color: Colors.red, size: 18),
                    SizedBox(width: 6.w),
                    Text("12", style: AppTextStyle.inter14w400Black),
                  ],
                ),
                Row(
                  children: [
                    const Icon(FontAwesomeIcons.comment, color: Colors.amber, size: 18),
                    SizedBox(width: 6.w),
                    Text("12 comments", style: AppTextStyle.inter14w400Black),
                  ],
                ),
              ],
            ),
            Padding(
              padding: EdgeInsets.symmetric(vertical: 8.h),
              child: Divider(color: Colors.grey.shade200),
            ),
            // Footer: Comment Input
            Row(
              children: [
                CircleAvatar(
                  radius: 16.r,
                  backgroundImage: const AssetImage(
                    'assets/images/cherry-731.png',
                  ),
                ),
                SizedBox(width: 10.w),
                Expanded(
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 12.w),
                    decoration: BoxDecoration(
                      color: Colors.grey.shade100,
                      borderRadius: BorderRadius.circular(20.r),
                    ),
                    child: TextField(
                      decoration: InputDecoration(
                        hintText: "Write a comment...",
                        hintStyle: AppTextStyle.inter14w400mediumGrayColor,
                        border: InputBorder.none,
                        contentPadding: EdgeInsets.symmetric(vertical: 8.h),
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 10.w),
                 Icon(
                  FontAwesomeIcons.solidHeart,
                  color: Colors.red,
                  size: 20.sp,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
