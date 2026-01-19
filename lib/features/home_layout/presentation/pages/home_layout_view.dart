import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:social_app/core/utils/app_color.dart';
import 'package:social_app/core/utils/app_images.dart';
import 'package:social_app/core/utils/text_style.dart';
import 'package:social_app/features/home_layout/data/remote/data_sources/layout_remote_data_source.dart';
import 'package:social_app/features/home_layout/presentation/manager/layout_cubit.dart';
import 'package:social_app/features/users_tab/data/remote/data_sources/users_data_source.dart';
import 'package:social_app/features/users_tab/data/repositories/users_repository_impl.dart';
import 'package:social_app/features/users_tab/domain/use_cases/search_users_use_case.dart';
import 'package:social_app/features/users_tab/presentation/manager/users_cubit.dart';
import 'package:social_app/features/users_tab/presentation/pages/search_screen.dart';
import 'package:social_app/features/home_layout/presentation/manager/layout_state.dart';


import '../widgets/nav_item.dart';

class HomeLayoutView extends StatelessWidget {
final String ?uId;
  const HomeLayoutView({super.key,  this.uId});


  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => LayoutCubit(
            LayoutRemoteDataSource(),
          )..getUserData(),
        ),
        BlocProvider(
          create: (context) => UsersCubit(
            SearchUsersUseCase(UsersRepositoryImpl(UsersRemoteDataSource())),
          ),
        ),
      ],
      child: BlocConsumer<LayoutCubit, LayoutState>(
        listener: (context, state) {},
        builder: (context, state) {
          var cubit = LayoutCubit.get(context);

        return PopScope(
          canPop: cubit.currentIndex == 0,
          onPopInvoked: (didPop) {
            if (!didPop) {
              cubit.changeNavBar(0);
            }
          },
          child: Scaffold(
            appBar: cubit.currentIndex == 2 || cubit.currentIndex == 3
                ? null
                : AppBar(
              actions: [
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
              height: 50.h,
              width: 50.w,
              child: FloatingActionButton(
                onPressed: () {
                  cubit.changeNavBar(2);
                },
                backgroundColor: AppColors.primaryColor,
                shape: const CircleBorder(),
                elevation: 3,
                child: SvgPicture.asset(
                  AppImages.upload,
                  colorFilter:const ColorFilter.mode(
                    Colors.white,
                    BlendMode.srcIn,
                  ) ,
                  height: 25.h,
                ),
              ),
            ),
          ),
            floatingActionButtonLocation:
                FloatingActionButtonLocation.centerDocked,
            bottomNavigationBar: BottomAppBar(
              shape: const CircularNotchedRectangle(),
              notchMargin: 8.0.sp,
              elevation: 10,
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
                        padding: EdgeInsets.only(top: 20.h),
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
                      label: 'Search',
                      iconPath: AppImages.search,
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
    ));
  }
}
