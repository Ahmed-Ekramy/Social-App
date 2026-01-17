import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:social_app/core/utils/app_color.dart';
import 'package:social_app/core/utils/app_images.dart';
import 'package:social_app/core/utils/text_style.dart';
import 'package:social_app/features/home_layout/presentation/manager/home_layout_cubit.dart';
import 'package:social_app/features/home_layout/presentation/manager/home_layout_state.dart';

import '../widgets/nav_item.dart';

class HomeLayoutView extends StatelessWidget {
  const HomeLayoutView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => HomeLayoutCubit(),
      child: BlocConsumer<HomeLayoutCubit, HomeLayoutState>(
        listener: (context, state) {},
        builder: (context, state) {
          var cubit = HomeLayoutCubit.get(context);
          return PopScope(
            canPop: cubit.currentIndex == 0,
            onPopInvoked: (didPop) {
              if (!didPop) {
                cubit.changeNavBar(0);
              }
            },
            child: Scaffold(
              appBar: AppBar(
                actions: [
                  Padding(
                    padding:  EdgeInsets.symmetric( horizontal: 10.0.w),
                    child: SvgPicture.asset(AppImages.search),
                  ),
                  Padding(
                    padding:  EdgeInsets.only(right: 10.0.w),
                    child: SvgPicture.asset(AppImages.notification),
                  ),
                ],
                backgroundColor: Colors.transparent,
                elevation: 0,
                centerTitle: true,
                title: Text(cubit.titles[cubit.currentIndex]),
              ),
              body: cubit.screens[cubit.currentIndex],
              floatingActionButton: Visibility(
              visible: MediaQuery.of(context).viewInsets.bottom == 0,
              child: SizedBox(
                height: 60.h,
                width: 60.w,
                child: FloatingActionButton(
                  onPressed: () {
                    cubit.changeNavBar(2);
                  },
                  backgroundColor: AppColors.primaryColor,
                  shape: const CircleBorder(),
                  elevation: 3,
                  child: SvgPicture.asset(
                    AppImages.upload,
                    color: Colors.white,
                    height: 30.h,
                  ),
                ),
              ),
            ),
              floatingActionButtonLocation:
                  FloatingActionButtonLocation.centerDocked,
              bottomNavigationBar: BottomAppBar(
                shape: const CircularNotchedRectangle(),
                notchMargin: 8.0,
                elevation: 20,
                padding: EdgeInsets.zero,
                clipBehavior: Clip.antiAlias,
                child: Container(
                  height: 75.h,
                  decoration: const BoxDecoration(color: Colors.white),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      NavItem(
                        label: 'Home',
                        iconPath: AppImages.home,
                        isSelected: cubit.currentIndex == 0,
                        onTap: () => cubit.changeNavBar(0),
                      ),
                      NavItem(
                        label: 'Chats',
                        iconPath: AppImages.chat,
                        isSelected: cubit.currentIndex == 1,
                        onTap: () => cubit.changeNavBar(1),
                      ),
                      Expanded(
                        child: Padding(
                          padding: EdgeInsets.only(top: 35.h),
                          child: Text(
                            'Post',
                            textAlign: TextAlign.center,
                            style: cubit.currentIndex == 2
                                ? AppTextStyle.inter16w600Primary.copyWith(
                                    fontSize: 12.sp,
                                  )
                                : AppTextStyle.inter14w400mediumGrayColor
                                      .copyWith(fontSize: 12.sp),
                          ),
                        ),
                      ),
                      NavItem(
                        label: 'Users',
                        iconPath: AppImages.location,
                        isSelected: cubit.currentIndex == 3,
                        onTap: () => cubit.changeNavBar(3),
                      ),
                      NavItem(
                        label: 'Settings',
                        iconPath: AppImages.settings,
                        isSelected: cubit.currentIndex == 4,
                        onTap: () => cubit.changeNavBar(4),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
