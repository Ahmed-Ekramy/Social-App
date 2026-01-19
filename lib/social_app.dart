import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'core/utils/constant.dart';
import 'features/home_layout/data/remote/data_sources/layout_remote_data_source.dart';
import 'features/home_layout/presentation/manager/layout_cubit.dart';
import 'features/home_layout/presentation/pages/home_layout_view.dart';
import 'features/login/presentation/pages/login_view.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    Widget startWidget;

    if (uId != null) {
      startWidget = const HomeLayoutView();
    } else {
      startWidget = const LoginView();
    }

    return BlocProvider(
      create: (context) => LayoutCubit(LayoutRemoteDataSource())..getUserData(),
      child: ScreenUtilInit(
        designSize: const Size(360, 690),
        minTextAdapt: true,
        splitScreenMode: true,
        builder: (context, child) =>
            MaterialApp(
              theme: ThemeData(
                scaffoldBackgroundColor: Colors.white,
              ),
              debugShowCheckedModeBanner: false,
              home: startWidget,
            ),
      ),
    );
  }
}
