import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'continue_with.dart';

class SocialLoginRow extends StatelessWidget {
  const SocialLoginRow({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        ContinueWith(icon: FontAwesomeIcons.facebook),
        SizedBox(width: 10.w),
        ContinueWith(icon: FontAwesomeIcons.apple),
        SizedBox(width: 10.w),
        ContinueWith(icon: FontAwesomeIcons.google),
      ],
    );
  }
}
