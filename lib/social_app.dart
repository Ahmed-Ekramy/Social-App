import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'core/utils/constant.dart';
import 'features/home_layout/data/remote/data_sources/layout_remote_data_source.dart';
import 'features/home_layout/presentation/manager/layout_cubit.dart';
import 'features/home_layout/presentation/pages/home_layout_view.dart';
import 'features/login/presentation/pages/login_view.dart';
import 'core/cubit/theme_cubit.dart';
import 'core/cubit/theme_state.dart';
import 'core/style/app_theme.dart';

class MyApp extends StatelessWidget {
  final bool? isDark;
  const MyApp({super.key, this.isDark});

  @override
  Widget build(BuildContext context) {
    Widget startWidget;

    if (uId != null) {
      startWidget = const HomeLayoutView();
    } else {
      startWidget = const LoginView();
    }

    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => LayoutCubit(LayoutRemoteDataSource())..getUserData(),
        ),
        BlocProvider(
          create: (context) => ThemeCubit()..changeTheme(fromShared: isDark),
        ),
      ],
      child: BlocBuilder<ThemeCubit, ThemeState>(
        builder: (context, state) {
          return ScreenUtilInit(
            designSize: const Size(360, 690),
            minTextAdapt: true,
            splitScreenMode: true,
            builder: (context, child) =>
                MaterialApp(
                  theme: AppTheme.lightTheme,
                  darkTheme: AppTheme.darkTheme,
                  themeMode: ThemeCubit.get(context).isDark ? ThemeMode.dark : ThemeMode.light,
                  debugShowCheckedModeBanner: false,
                  home: startWidget,
                ),
          );
        },
      ),
    );
  }
}
