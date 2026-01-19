import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:readmore/readmore.dart';
import 'package:social_app/core/models/user_model.dart';
import 'package:social_app/core/utils/app_color.dart';
import 'package:social_app/core/utils/text_style.dart';
import 'package:social_app/features/setting_tab/presentation/widgets/state_item.dart';

class UserProfileView extends StatelessWidget {
  final UserModel userModel;

  const UserProfileView({super.key, required this.userModel});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(userModel.name ?? "Profile"),
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Column(
          children: [
            SizedBox(
              height: 200.h,
              child: Stack(
                alignment: Alignment.bottomCenter,
                children: [
                  Align(
                    alignment: Alignment.topCenter,
                    child: Container(
                      height: 150.h,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        image: DecorationImage(
                          fit: BoxFit.cover,
                          image: NetworkImage(
                            userModel.cover ?? "https://img.freepik.com/free-vector/blue-curve-background_53876-113112.jpg?w=1380&t=st=1704664893~exp=1704665493~hmac=a956163351368945624795493849504f76785838561110756777321689230559",
                          ),
                        ),
                        borderRadius: BorderRadius.only(
                          bottomLeft: Radius.circular(8.r),
                          bottomRight: Radius.circular(8.r),
                        ),
                      ),
                    ),
                  ),
                  CircleAvatar(
                    radius: 64.r,
                    backgroundColor: Colors.white,
                    child: CircleAvatar(
                      radius: 60.r,
                      backgroundImage: NetworkImage(
                        userModel.imageUrl ?? "https://fastpng.com/images/file/default-png-lmy4k0ke9wcvs5bc.png",
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 12.h),
            // Name
            Text(
              userModel.name ?? "",
              style: AppTextStyle.inter24w700Black,
            ),
            SizedBox(height: 5.h),
            // Bio
            if (userModel.bio != null && userModel.bio!.isNotEmpty)
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 24.w),
                child: ReadMoreText(
                  userModel.bio!,
                  trimLines: 3,
                  colorClickableText: AppColors.primaryColor,
                  trimMode: TrimMode.Line,
                  trimCollapsedText: 'Show more',
                  trimExpandedText: 'Show less',
                  style: AppTextStyle.inter14w500mediumGray,
                  moreStyle: AppTextStyle.inter14w400mediumGrayColor.copyWith(
                    color: AppColors.primaryColor,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            SizedBox(height: 15.h),
            // Stats (Static for now, as we don't have follower logic yet)
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  StatItem(value: "0", label: "Posts"),
                  StatItem(value: "0", label: "Followers"),
                  StatItem(value: "0", label: "Following"),
                ],
              ),
            ),
            SizedBox(height: 30.h),
          ],
        ),
      ),
    );
  }
}
