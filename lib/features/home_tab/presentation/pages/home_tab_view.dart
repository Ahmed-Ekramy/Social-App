import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:social_app/features/home_tab/data/remote/data_sources/home_remote_data_source.dart';
import 'package:social_app/features/home_tab/data/repositories/home_repository_impl.dart';
import 'package:social_app/features/home_tab/domain/use_cases/get_posts_use_case.dart';
import 'package:social_app/features/home_tab/domain/use_cases/like_post_use_case.dart';
import 'package:social_app/features/home_tab/domain/use_cases/add_comment_use_case.dart';
import 'package:social_app/features/home_tab/domain/use_cases/get_comments_use_case.dart';
import 'package:social_app/features/home_tab/domain/use_cases/get_post_likes_use_case.dart';
import 'package:social_app/features/home_tab/presentation/manager/home_cubit.dart';


import 'package:social_app/features/home_tab/presentation/manager/home_state.dart';
import 'package:social_app/features/home_tab/presentation/widgets/post_card.dart';
import 'package:social_app/features/home_tab/presentation/widgets/skeleton_post_card.dart';

class HomeTabView extends StatelessWidget {
  const HomeTabView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) {
        var homeRemoteDataSource = HomeRemoteDataSource();
        var homeRepository = HomeRepositoryImpl(homeRemoteDataSource);
        return HomeCubit(
          GetPostsUseCase(homeRepository),
          LikePostUseCase(homeRepository),
          AddCommentUseCase(homeRepository),
          GetCommentsUseCase(homeRepository),
          GetPostLikesUseCase(homeRepository),
        )..getPosts();
      },
      child: BlocConsumer<HomeCubit, HomeState>(
        listener: (context, state) {
          if (state is LikePostError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.message), backgroundColor: Colors.red),
            );
          }
        },
        builder: (context, state) {
          var cubit = HomeCubit.get(context);
          
            if (state is GetPostsLoading && cubit.posts.isEmpty) {
            return CustomScrollView(
              physics: const NeverScrollableScrollPhysics(),
              slivers: [
                SliverPadding(
                  padding: EdgeInsets.symmetric(vertical: 30.h),
                  sliver: SliverList.builder(
                    itemBuilder: (context, index) => const SkeletonPostCard(),
                    itemCount: 5,
                  ),
                ),
              ],
            );
          } else if (state is GetPostsError && cubit.posts.isEmpty) {
            return Center(child: Text(state.message));
          } else {
            if (cubit.posts.isEmpty) {
              return const Center(child: Text("No posts found"));
            }

            return CustomScrollView(
              physics: const BouncingScrollPhysics(),
              slivers: [
                SliverPadding(
                  padding: EdgeInsets.symmetric(vertical: 30.h),
                  sliver: SliverList.builder(
                    itemBuilder: (context, index) => PostCard(postModel: cubit.posts[index]),
                    itemCount: cubit.posts.length,
                  ),
                ),
              ],
            );
          }
        },
      ),
    );
  }
}
