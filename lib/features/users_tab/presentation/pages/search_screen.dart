import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:social_app/core/utils/text_style.dart';
import 'package:social_app/features/users_tab/presentation/manager/users_cubit.dart';
import 'package:social_app/features/users_tab/presentation/pages/user_profile_view.dart';

class SearchScreen extends StatelessWidget {
  final TextEditingController searchController = TextEditingController();

  SearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<UsersCubit, UsersState>(
      listener: (context, state) {},
      builder: (context, state) {
        return Scaffold(
          appBar: AppBar(
            title: Container(
              height: 40.h,
              decoration: BoxDecoration(
                color:Theme.of(context).cardColor,
                borderRadius: BorderRadius.circular(8.r),
              ),
              child: TextField(
                controller: searchController,
                autofocus: true,
                decoration: InputDecoration(
                  hintText: "Search...",
                  hintStyle: AppTextStyle.inter16w500(context),

                  border: InputBorder.none,
                  contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
                ),
                onChanged: (value) {
                  UsersCubit.get(context).searchUsers(value);
                },
              ),
            ),
          ),
          body: state is SearchUsersLoading
              ? const Center(child: CircularProgressIndicator())
              : state is SearchUsersSuccess
                  ? ListView.separated(
                      padding: EdgeInsets.all(16.w),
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
                                radius: 25.r,
                                backgroundImage: NetworkImage(
                                  user.imageUrl ?? "https://fastpng.com/images/file/default-png-lmy4k0ke9wcvs5bc.png",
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
                    )
                  : Container(),
        );
      },
    );
  }
}
