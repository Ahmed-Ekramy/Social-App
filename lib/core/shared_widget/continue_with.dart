import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../utils/app_color.dart';

class ContinueWith extends StatelessWidget {
  final IconData icon;
  final VoidCallback? onTap;

  const ContinueWith({super.key, required this.icon, this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10.r),
      child: Container(
        margin:  EdgeInsets.symmetric(horizontal: 5.w),
        height: 70.h,
        width: 70.w,
          decoration: BoxDecoration(
            color: Theme.of(context).cardColor,
            borderRadius: BorderRadius.circular(16.r),
        ),
        child: Icon(icon, color: AppColors.primaryColor, size: 35.spMin),
      ),
    );
  }
}