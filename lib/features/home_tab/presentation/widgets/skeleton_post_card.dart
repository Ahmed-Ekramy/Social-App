import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shimmer/shimmer.dart';

class SkeletonPostCard extends StatelessWidget {
  const SkeletonPostCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      margin: EdgeInsets.symmetric(vertical: 8.h, horizontal: 8.w),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8.r),
        side: BorderSide(color: Colors.grey.withOpacity(0.2), width: 0.5),
      ),
      child: Padding(
        padding: EdgeInsets.all(12.r),
        child: Shimmer.fromColors(
          baseColor: Colors.grey[300]!,
          highlightColor: Colors.grey[100]!,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              // Header: Avatar + Name + Date
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CircleAvatar(
                    radius: 24.r,
                    backgroundColor: Colors.white,
                  ),
                  SizedBox(width: 12.w),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: 120.w,
                          height: 16.h,
                          color: Colors.white,
                        ),
                        SizedBox(height: 8.h),
                        Container(
                          width: 80.w,
                          height: 12.h,
                          color: Colors.white,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(height: 12.h),
              // Text Content Lines
              Container(width: double.infinity, height: 14.h, color: Colors.white),
              SizedBox(height: 6.h),
              Container(width: double.infinity, height: 14.h, color: Colors.white),
              SizedBox(height: 6.h),
              Container(width: 200.w, height: 14.h, color: Colors.white),
              
              SizedBox(height: 12.h),
              // Image Placeholder
              Container(
                width: double.infinity,
                height: 200.h,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(8.r),
                ),
              ),
              
              SizedBox(height: 12.h),
              // Actions Line
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                   Container(width: 60.w, height: 20.h, color: Colors.white),
                   Container(width: 80.w, height: 20.h, color: Colors.white),
                ],
              ),
              Padding(
                padding: EdgeInsets.symmetric(vertical: 8.h),
                 child: Container(width: double.infinity, height: 1.h, color: Colors.white),
              ),
              // Footer
              Row(
                children: [
                   CircleAvatar(radius: 16.r, backgroundColor: Colors.white),
                   SizedBox(width: 10.w),
                   Expanded(
                     child: Container(
                       height: 40.h,
                       decoration: BoxDecoration(
                         color: Colors.white,
                         borderRadius: BorderRadius.circular(20.r),
                       ),
                     ),
                   ),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}
