import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:social_app/core/models/user_model.dart';

import '../../../../core/utils/text_style.dart';

class UserChatCard extends StatelessWidget {
  final UserModel user;
  const UserChatCard( this.user, {super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding:  EdgeInsets.symmetric( vertical: 10.h , horizontal: 10.w),
      decoration:  BoxDecoration(
        color:Theme.of(context).scaffoldBackgroundColor,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
        CircleAvatar(
          radius:  30.r,
          backgroundColor:  Colors.green[300],
          child: CircleAvatar(
            radius: 25.r,
            backgroundImage: NetworkImage ( user.imageUrl??"https://images.pexels.com/photos/220453/pexels-photo-220453.jpeg")

          ),
        ),
        const SizedBox(width: 10,),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(user.name??"",style: AppTextStyle.inter16w600(context),),
          ],
        )
      ],)
    );
  }
}
