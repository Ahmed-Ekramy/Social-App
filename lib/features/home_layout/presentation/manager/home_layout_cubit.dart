import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:social_app/features/chat_tab/presentation/pages/chat_tab_view.dart';
import 'package:social_app/features/home_layout/data/remote/data_sources/layout_data_source.dart';
import 'package:social_app/features/home_tab/presentation/pages/home_tab_view.dart';
import 'package:social_app/features/post_tab/presentation/pages/post_tab_view.dart';
import 'package:social_app/features/setting_tab/presentation/pages/setting_tab_view.dart';
import 'package:social_app/features/users_tab/presentation/pages/users_tab_view.dart';

import 'home_layout_state.dart';

class HomeLayoutCubit extends Cubit<HomeLayoutState> {
  final LayoutDataSource layoutDataSource;
  HomeLayoutCubit( this.layoutDataSource) : super(HomeLayoutInitial());
  static HomeLayoutCubit get(context) => BlocProvider.of(context);
  int currentIndex = 0;
  void changeNavBar(int index) {
    currentIndex = index;
    emit(ChangeNavBarState());
  }
  List<Widget> screens = [
    const HomeTabView(),
    const ChatTabView(),
    const PostTabView(),
    const UsersTabView(),
    const SettingTabView(),
  ];

  List<String> titles = [
    'Home',
    'Chats',
    'Post',
    'Users',
    'Settings',
  ];
}
