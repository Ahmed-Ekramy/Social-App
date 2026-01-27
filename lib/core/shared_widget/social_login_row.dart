import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'continue_with.dart';

class SocialLoginRow extends StatelessWidget {
  final VoidCallback? onFacebookPressed;
  final VoidCallback? onGooglePressed;
  final VoidCallback? onApplePressed;

  const SocialLoginRow({
    super.key, 
    this.onFacebookPressed, 
    this.onGooglePressed, 
    this.onApplePressed
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        ContinueWith(
          icon: FontAwesomeIcons.google,
          onTap: onGooglePressed,
        ),
      ],
    );
  }
}
