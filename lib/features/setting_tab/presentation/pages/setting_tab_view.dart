import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:readmore/readmore.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:social_app/core/cubit/theme_cubit.dart';
import 'package:social_app/core/utils/app_color.dart';
import 'package:social_app/core/utils/app_images.dart';
import 'package:social_app/core/utils/text_style.dart';
import 'package:social_app/features/home_layout/presentation/manager/layout_cubit.dart';
import 'package:social_app/features/home_layout/presentation/manager/layout_state.dart';
import '../../../edit_profile/presentation/pages/edit_profile_view.dart';
import '../../../login/presentation/pages/login_view.dart';
import 'package:social_app/features/users_tab/presentation/manager/profile_cubit.dart';
import 'package:social_app/features/users_tab/presentation/manager/profile_state.dart';
class SettingTabView extends StatelessWidget {
  const SettingTabView({super.key});
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ProfileCubit(),
      child: BlocConsumer<LayoutCubit, LayoutState>(
        listener: (context, state) {},
        builder: (context, layoutState) {
          var userModel = LayoutCubit.get(context).userModel;
          if (userModel == null) {
            return const Center(child: CircularProgressIndicator());
          }

          return BlocConsumer<ProfileCubit, ProfileStates>(
            listener: (context, state) {
              if (state is ProfileLogoutSuccessState) {
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (context) => const LoginView()),
                  (route) => false,
                );
              } else if (state is ProfileLogoutErrorState) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text(state.message)),
                );
              }
            },
            builder: (context, profileState) {
              return SingleChildScrollView(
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
                                image:  DecorationImage(
                                  fit:  BoxFit.cover,
                                  image: CachedNetworkImageProvider(
                                    userModel.cover??"",
                                )),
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
                              backgroundImage: CachedNetworkImageProvider(
                                userModel.imageUrl??"",
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 12.h),
                    // Name and Handle
                    Text(
                      userModel.name ?? "",
                      style: AppTextStyle.inter24w700(context),
                    ),

                    SizedBox(height: 5.h),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 24.w),
                      child: ReadMoreText(
                        userModel.bio ?? "No bio available",
                        trimLines: 3,
                        colorClickableText: AppColors.primaryColor,
                        trimMode: TrimMode.Line,
                        trimCollapsedText: 'Show more',
                        trimExpandedText: 'Show less',
                        style: AppTextStyle.inter14w500(context),
                        moreStyle: AppTextStyle.inter14w500(context).copyWith(
                           color: AppColors.primaryColor,
                           fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    SizedBox(height: 15.h),

                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16.w),
                      child: MaterialButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => EditProfileView(userModel: userModel),
                            ),
                          ).then((value) {
                            if (value == true) {
                              LayoutCubit.get(context).getUserData();
                            }
                          });
                        },
                        color: AppColors.primaryColor,
                        minWidth: double.infinity,
                        height: 50.h,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12.r),
                        ),
                        child: Text(
                          "Edit Profile",
                          style: AppTextStyle.inter16w500white,
                        ),
                      ),
                    ),
                    SizedBox(height: 20.h),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16.w),
                      child: Row(
                        children: [
                          const Icon(Icons.brightness_4_outlined),
                          SizedBox(width: 10.w),
                          Text(
                            "Dark Mode",
                            style: Theme.of(context).textTheme.bodyLarge,
                          ),
                          const Spacer(),
                          Switch(
                            value: ThemeCubit.get(context).isDark,
                            onChanged: (value) {
                              ThemeCubit.get(context).changeTheme();
                            },
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 10.h),
                    
                    // Logout Content
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
                      child: profileState is ProfileLogoutLoadingState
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

                    SizedBox(height: 30.h),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }
}
