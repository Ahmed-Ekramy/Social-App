import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/utils/app_color.dart';

class ChatInputWidget extends StatelessWidget {
  final TextEditingController controller;
  final VoidCallback onSend;

  const ChatInputWidget({
    super.key,
    required this.controller,
    required this.onSend,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding:  EdgeInsets.all(16.0.sp),
      color: Theme.of(context).scaffoldBackgroundColor,
      child: Row(
        children: [
          Expanded(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: AppColors.inputFieldColor,
                borderRadius: BorderRadius.circular(30),
              ),
              child: TextField(
                controller: controller,
                style: TextStyle(color: Colors.black, fontSize: 14.sp),
                decoration:  InputDecoration(
                  hintText: 'Message...',
                  border: InputBorder.none,
                  hintStyle: TextStyle(color: Colors.grey, fontSize: 14.sp),

                ),
                onSubmitted: (_) => onSend(),
              ),
            ),
          ),
           SizedBox(width: 8.w),
          InkWell(
            onTap: onSend,
            child: CircleAvatar(
              radius: 20,
              backgroundColor: AppColors.primaryColor,
              child: const Icon(Icons.send, color: Colors.white, size: 20),
            ),
          ),
        ],
      ),
    );
  }
}
