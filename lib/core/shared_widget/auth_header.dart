import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:social_app/core/utils/text_style.dart';
import 'image_auth.dart';

class AuthHeader extends StatelessWidget {
  final String title;
  final String subtitle;

  const AuthHeader({
    super.key,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ImageAuth(),
        Center(
          child: Text(
            title,
            style: AppTextStyle.inter30Bold(context),
          ),
        ),
        Center(
          child: Text(
            subtitle,
            style: AppTextStyle.inter14w400(context),
          ),
        ),
        SizedBox(height: 20.h),
      ],
    );
  }
}
