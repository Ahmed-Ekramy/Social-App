
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../utils/app_images.dart';

class ImageAuth extends StatelessWidget {
  const ImageAuth({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        margin: EdgeInsets.symmetric(vertical: 20.h),
        height: 100.h,
        width: 100.w,
        decoration: BoxDecoration(
          shape: BoxShape.rectangle,
          borderRadius: BorderRadius.circular(30.r),
          color: Colors.blue.shade50,
        ),
        child: Image.asset(AppImages.authImage),
      ),
    );
  }
}