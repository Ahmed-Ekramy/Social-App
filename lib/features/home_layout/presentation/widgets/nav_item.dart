import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../core/utils/app_color.dart';
import '../../../../core/utils/text_style.dart';

class NavItem extends StatelessWidget {
 final String label;
 final String iconPath;
 final bool isSelected;
 final VoidCallback onTap;

  const NavItem({super.key,
    required this.label,
    required this.iconPath,
    required this.isSelected,

    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: InkWell(
        onTap: onTap,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SvgPicture.asset(
              iconPath,
              colorFilter: ColorFilter.mode(
                isSelected ? AppColors.primaryColor : AppColors.mediumGrayColor,
                BlendMode.srcIn,
              ),
              width: 24.w,
              height: 24.h,
            ),
            SizedBox(height: 4.h),
            Text(
              label,
              style: isSelected
                  ? AppTextStyle.inter16w600Primary.copyWith(fontSize: 12.sp)
                  : AppTextStyle.inter14w400(context).copyWith(
                      fontSize: 12.sp,
                      color: AppColors.mediumGrayColor, // Keep specific gray if needed for NavItem unselected state, or rely on theme
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
