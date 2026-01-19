import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

import 'app_color.dart';

class AppTextStyle{
  static TextStyle inter30Bold= GoogleFonts.inter(
    fontSize: 30.sp,
    fontWeight: FontWeight.bold,
  );
  static TextStyle inter24w700Black= GoogleFonts.inter(
    fontSize: 24.sp,
    fontWeight: FontWeight.w700,
    color: Colors.black,
  );
  static TextStyle inter18w600Black= GoogleFonts.inter(
    fontSize: 18.sp,
    fontWeight: FontWeight.w600,
    color: Colors.black,
  );
  static TextStyle inter16w600= GoogleFonts.inter(
    fontSize: 16.sp,
    fontWeight: FontWeight.w600,
  );
  static TextStyle inter16w600Black= GoogleFonts.inter(
    fontSize: 16.sp,
    fontWeight: FontWeight.w600,
    color: Colors.black,
  );
  static TextStyle inter16w600Primary= GoogleFonts.inter(
    fontSize: 14.sp,
    fontWeight: FontWeight.w600,
    color: AppColors.primaryColor,
  );
  static TextStyle inter14w400mediumGrayColor= GoogleFonts.inter(
    fontSize: 14.sp,
    fontWeight: FontWeight.w400,
    color: AppColors.mediumGrayColor,
  );
  static TextStyle inter14w400Black= GoogleFonts.inter(
    fontSize: 14.sp,
    fontWeight: FontWeight.w400,
    color: Colors.black,
  );
  static TextStyle inter16w400Black= GoogleFonts.inter(
    fontSize: 16.sp,
    fontWeight: FontWeight.w400,
    color: Colors.black,
  );
  static TextStyle inter16w500mediumGray= GoogleFonts.inter(
    fontSize: 16.sp,
    fontWeight: FontWeight.w500,
    color: AppColors.mediumGrayColor,
  );
  static TextStyle inter14w500mediumGray= GoogleFonts.inter(
    fontSize: 14.sp,
    fontWeight: FontWeight.w500,
    color: AppColors.mediumGrayColor,
  );
  static TextStyle inter16w500white= GoogleFonts.inter(
    fontSize: 16.sp,
    fontWeight: FontWeight.w500,
    color: Colors.white,
  );
}