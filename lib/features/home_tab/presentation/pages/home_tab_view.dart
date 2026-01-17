import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:social_app/features/home_tab/presentation/widgets/post_card.dart';

class HomeTabView extends StatelessWidget {
  const HomeTabView({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      physics: const BouncingScrollPhysics(),
      slivers: [
        SliverPadding(
          padding: EdgeInsets.only(bottom: 30.h),
          sliver: SliverList.builder(
            itemBuilder: (context, index) => const PostCard(),
            itemCount: 10,
          ),
        ),
      ],
    );
  }
}
