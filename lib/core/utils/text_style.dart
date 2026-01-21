import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

import 'app_color.dart';

class AppTextStyle{
  static TextStyle inter30Bold(BuildContext context) => GoogleFonts.inter(
    fontSize: 30.sp,
    fontWeight: FontWeight.bold,
    color: Theme.of(context).textTheme.bodyLarge?.color,
  );

  static TextStyle inter24w700(BuildContext context) => GoogleFonts.inter(
    fontSize: 24.sp,
    fontWeight: FontWeight.w700,
    color: Theme.of(context).textTheme.bodyLarge?.color,
  );

  static TextStyle inter18w600(BuildContext context) => GoogleFonts.inter(
    fontSize: 18.sp,
    fontWeight: FontWeight.w600,
    color: Theme.of(context).textTheme.bodyLarge?.color,
  );

  static TextStyle inter16w600(BuildContext context) => GoogleFonts.inter(
    fontSize: 16.sp,
    fontWeight: FontWeight.w600,
    color: Theme.of(context).textTheme.bodyLarge?.color,
  );

  static TextStyle inter16w500(BuildContext context) => GoogleFonts.inter(
    fontSize: 16.sp,
    fontWeight: FontWeight.w500,
    color: Theme.of(context).textTheme.bodyLarge?.color,
  );
  
  static TextStyle inter16w400(BuildContext context) => GoogleFonts.inter(
    fontSize: 16.sp,
    fontWeight: FontWeight.w400,
    color: Theme.of(context).textTheme.bodyMedium?.color,
  );

  static TextStyle inter14w500(BuildContext context) => GoogleFonts.inter(
    fontSize: 14.sp,
    fontWeight: FontWeight.w500,
    color: Theme.of(context).textTheme.titleMedium?.color,
  );

  static TextStyle inter14w400(BuildContext context) => GoogleFonts.inter(
    fontSize: 14.sp,
    fontWeight: FontWeight.w400,
    color: Theme.of(context).textTheme.titleMedium?.color,
  );

  // Legacy / Specific Colors (Optional: can also be methods or kept as fields if constant)
  static TextStyle inter16w600Primary = GoogleFonts.inter(
    fontSize: 14.sp,
    fontWeight: FontWeight.w600,
    color: AppColors.primaryColor,
  );

  static TextStyle inter16w500white = GoogleFonts.inter(
    fontSize: 16.sp,
    fontWeight: FontWeight.w500,
    color: Colors.white,
  );
  
  // Deprecated / Hardcoded Black (Keep for temporary compatibility if needed, or remove)
  // static TextStyle inter16w600Black ...
}