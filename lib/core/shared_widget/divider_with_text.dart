import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:social_app/core/utils/app_color.dart';
import 'package:social_app/core/utils/text_style.dart';

class DividerWithText extends StatelessWidget {
  final String text;

  const DividerWithText({
    super.key,
    this.text = 'Or Continue With',
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Divider(
            color: AppColors.lightGrayColor,
            thickness: 1,
          ),
        ),
        SizedBox(width: 5.w),
        Text(
          text,
          style: AppTextStyle.inter14w400mediumGrayColor,
        ),
        SizedBox(width: 5.w),
        Expanded(
          child: Divider(
            color: AppColors.lightGrayColor,
            thickness: 1,
          ),
        ),
      ],
    );
  }
}
