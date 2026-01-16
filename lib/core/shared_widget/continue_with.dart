import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../utils/app_color.dart';

class ContinueWith extends StatelessWidget {
  final IconData icon;

  const ContinueWith({super.key, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin:  EdgeInsets.symmetric(horizontal: 10.w),
      height: 50.h,
      width: 50.w,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10.r),
        border: Border.all(color: AppColors.lightGrayColor, width: 0.5.w),
      ),
      child: Icon(icon, color: AppColors.primaryColor, size: 35.spMin),
    );
  }
}