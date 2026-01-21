import 'dart:ui';

class AppColors {
  // Common
  static const Color primaryColor = Color(0xff3B82F6);
  static const Color successColor = Color(0xff10B981);
  static const Color errorColor = Color(0xffEF4444);

  // Light Mode
  static const Color lightBackgroundPrimary = Color(0xffFFFFFF);
  static const Color lightBackgroundSecondary = Color(0xffF3F4F6);
  static const Color lightTextPrimary = Color(0xff111827);
  static const Color lightTextSecondary = Color(0xff6B7280);
  static const Color lightBorderColor = Color(0xffE5E7EB);

  // Dark Mode
  static const Color darkBackgroundPrimary = Color(0xff0F172A);
  static const Color darkBackgroundSecondary = Color(0xff1E293B);
  static const Color darkTextPrimary = Color(0xffF9FAFB);
  static const Color darkTextSecondary = Color(0xff9CA3AF);
  static const Color darkBorderColor = Color(0xff334155);
  
  // Legacy/Specific (Keep if needed, or refactor usage)
  static const Color mediumGrayColor = Color(0xff6B7280); // Matches lightTextSecondary
  static const Color lightGrayColor = Color(0xff9CA3AF);
  static const Color chatGrayColor = Color(0xffE5E7EB); 
  static const Color inputFieldColor = Color(0xffF3F4F6);
}
