import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:readmore/readmore.dart';
import 'package:social_app/core/models/user_model.dart';
import 'package:social_app/core/utils/app_color.dart';
import 'package:social_app/core/utils/text_style.dart';
import 'package:social_app/features/setting_tab/presentation/widgets/state_item.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:social_app/features/users_tab/presentation/manager/profile_cubit.dart';
import 'package:social_app/features/users_tab/presentation/manager/profile_state.dart';

class UserProfileView extends StatelessWidget {
  final UserModel userModel;

  const UserProfileView({super.key, required this.userModel});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ProfileCubit(),
      child: BlocConsumer<ProfileCubit, ProfileStates>(
        listener: (context, state) {
          if (state is ProfileLogoutSuccessState) {
            Navigator.pushNamedAndRemoveUntil(context, '/login', (route) => false);
          } else if (state is ProfileLogoutErrorState) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.message)),
            );
          }
        },
        builder: (context, state) {
          return Scaffold(
             appBar: AppBar(
              title: Text(userModel.name ?? "Profile", style: AppTextStyle.inter18w600(context)),
            ),
            body: SafeArea(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                child: Column(
                  children: [
                    SizedBox(
                      height: 300.h,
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
                      style: AppTextStyle.inter24w700(context),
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
                          style: AppTextStyle.inter14w500(context),
                          moreStyle: AppTextStyle.inter14w400(context).copyWith(
                            color: AppColors.primaryColor,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    SizedBox(height: 15.h),
                    // Stats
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
                    
                    // Logout Content
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 20.h),
                      child: state is ProfileLogoutLoadingState
                          ? const Center(child: CircularProgressIndicator())
                          : Container(
                              width: double.infinity,
                              decoration: BoxDecoration(
                                color: Colors.red.withOpacity(0.1),
                                borderRadius: BorderRadius.circular(12.r),
                                border: Border.all(color: Colors.red, width: 1),
                              ),
                              child: Material(
                                color: Colors.transparent,
                                child: InkWell(
                                  onTap: () {
                                     ProfileCubit.get(context).logout();
                                  },
                                  borderRadius: BorderRadius.circular(12.r),
                                  child: Padding(
                                    padding: EdgeInsets.symmetric(vertical: 12.h),
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        Icon(Icons.logout, color: Colors.red, size: 24.sp),
                                        SizedBox(width: 8.w),
                                        Text(
                                          "Log Out",
                                          style: AppTextStyle.inter16w600(context).copyWith(
                                            color: Colors.red,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ),
                    ),
                    SizedBox(height: 20.h),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
