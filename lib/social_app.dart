import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'features/login/presentation/pages/login_view.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
        designSize: const Size(360, 690),
        minTextAdapt: true,
        splitScreenMode: true,
        builder: (context, child) =>
            MaterialApp(
              theme:  ThemeData(
                scaffoldBackgroundColor:  Colors.white,
              ),
              debugShowCheckedModeBanner: false,
              home: LoginView(),
            ),
    );
  }
}