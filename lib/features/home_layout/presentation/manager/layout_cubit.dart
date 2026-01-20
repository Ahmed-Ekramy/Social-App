import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:social_app/core/models/user_model.dart';
import 'package:social_app/core/utils/constant.dart';
import 'package:social_app/features/chat_tab/presentation/pages/chat_tab_view.dart';
import 'package:social_app/features/home_layout/data/remote/data_sources/layout_data_source.dart';
import 'package:social_app/features/home_tab/presentation/pages/home_tab_view.dart';
import 'package:social_app/features/post_tab/presentation/pages/post_tab_view.dart';
import 'package:social_app/features/setting_tab/presentation/pages/setting_tab_view.dart';


import '../../../users_tab/presentation/pages/search_screen.dart';
import 'layout_state.dart';

class LayoutCubit extends Cubit<LayoutState> {
  final LayoutDataSource layoutDataSource;
  LayoutCubit(this.layoutDataSource) : super(LayoutInitial());

  static LayoutCubit get(context) => BlocProvider.of(context);

  int currentIndex = 0;
  void changeNavBar(int index) {
    currentIndex = index;
    emit(ChangeNavBarState());
  }

  List<Widget> screens = [
    const HomeTabView(),
    const ChatTabView(),
    const PostTabView(),
    SearchScreen(),
    const SettingTabView(),
  ];

  List<String> titles = [
    'Home',
    'Chats',
    'Post',
    'Post',
    'Search',
    'Settings',
  ];

  UserModel? userModel;
  void getUserData() async {
    if (uId == null) return;
    emit(GetUserLoading());
    var result = await layoutDataSource.getUser(uId!);

    result.fold(
      (failure) {
        emit(GetUserError(failure.message));
      },
      (user) {
        userModel = user;
        emit(GetUserSuccess(user));
      },
    );
  }

}
