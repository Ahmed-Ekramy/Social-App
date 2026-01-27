import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:social_app/core/utils/app_color.dart';
import 'package:social_app/core/utils/text_style.dart';
import 'package:social_app/features/edit_profile/presentation/manager/edit_profile_cubit.dart';
import 'package:social_app/features/edit_profile/presentation/manager/edit_profile_state.dart';
import 'package:social_app/core/models/user_model.dart';
import 'package:social_app/core/shared_widget/custom_text_form_field.dart';

class EditProfileView extends StatelessWidget {
  final UserModel userModel;

  EditProfileView({super.key, required this.userModel});


  final nameController = TextEditingController();
  final bioController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    nameController.text = userModel.name ?? "";
    bioController.text = userModel.bio ?? "";

    return BlocProvider(
      create: (context) => EditProfileCubit(),
      child: BlocConsumer<EditProfileCubit, EditProfileState>(
        listener: (context, state) {
          if (state is UserUpdateSuccessState) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Profile updated successfully') ),
            );
            Navigator.pop(context, true);
          }
        },
        builder: (context, state) {
          var cubit = EditProfileCubit.get(context);
          var profileImage = cubit.profileImage;
          var coverImage = cubit.coverImage;

          return Scaffold(
            appBar: AppBar(
              title: const Text('Edit Profile'),
              actions: [
                TextButton(
                  onPressed: () {
                    cubit.updateProfile(
                      name: nameController.text,
                      bio: bioController.text,
                      uId: userModel.uId!,
                    );
                  },
                  child: Text(
                    'Update',
                    style: AppTextStyle.inter16w600Primary,
                  ),
                ),
                SizedBox(width: 15.w),
              ],
            ),
            body: SingleChildScrollView(
              child: Padding(
                padding: EdgeInsets.all(8.0.r),
                child: Column(
                  children: [
                    if (state is UserUpdateLoadingState || state is ProfileImageUploadLoadingState || state is CoverImageUploadLoadingState)
                       LinearProgressIndicator( color: AppColors.primaryColor,),
                    if (state is UserUpdateLoadingState || state is ProfileImageUploadLoadingState || state is CoverImageUploadLoadingState)
                      SizedBox(height: 10.h),
                    SizedBox(
                      height: 200.h,
                      child: Stack(
                        alignment: Alignment.bottomCenter,
                        children: [
                          Align(
                            alignment: Alignment.topCenter,
                            child: Stack(
                              alignment: Alignment.topRight,
                              children: [
                                Container(
                                  height: 150.h,
                                  width: double.infinity,
                                  decoration: BoxDecoration(
                                    image: DecorationImage(
                                      image: coverImage == null
                                          ? NetworkImage(userModel.cover ?? "")
                                          : FileImage(coverImage),
                                      fit: BoxFit.cover,
                                    ),
                                    borderRadius: BorderRadius.only(
                                      bottomLeft: Radius.circular(8.r),
                                      bottomRight: Radius.circular(8.r),
                                    ),
                                  ),
                                ),
                                IconButton(
                                  onPressed: () {
                                    cubit.getCoverImage();
                                  },
                                  icon: CircleAvatar(
                                    radius: 20.r,
                                    backgroundColor: AppColors.primaryColor,
                                    child: const Icon(
                                      Icons.camera_alt_outlined,
                                      color: Colors.white,
                                      size: 16,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Stack(
                            alignment: Alignment.bottomRight,
                            children: [
                              CircleAvatar(
                                radius: 64.r,
                                backgroundColor: Colors.white,
                                child: CircleAvatar(
                                  radius: 60.r,
                                  backgroundImage: profileImage == null
                                      ? NetworkImage(userModel.imageUrl ?? "")
                                      : FileImage(profileImage) as ImageProvider,
                                ),
                              ),
                              IconButton(
                                onPressed: () {
                                  cubit.getProfileImage();
                                },
                                icon: CircleAvatar(
                                  radius: 20.r,
                                  backgroundColor: AppColors.primaryColor,
                                  child: const Icon(
                                    Icons.camera_alt_outlined,
                                    color: Colors.white,
                                    size: 16,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 20.h),
                    CustomTextFormField(
                      controller: nameController,
                      keyboardType: TextInputType.name,
                      hintText: userModel.name,
                      labelText: 'Name',
                      backgroundColor:  Theme.of(context).cardColor,
                      textColor: Theme.of(context).textTheme.bodyLarge!.color as Color ,
                      prefixIcon: const Icon(Icons.person),
                      textInputAction: TextInputAction.next,
                      onFieldSubmitted: (value) {},
                    ),
                    SizedBox(height: 20.h),
                    CustomTextFormField(
                      controller: bioController,
                      keyboardType: TextInputType.text,
                      hintText: userModel.bio,
                      backgroundColor:  Theme.of(context).cardColor,
                      textColor: Theme.of(context).textTheme.bodyLarge!.color as Color ,
                      labelText: 'Bio',
                      prefixIcon: const Icon(Icons.info_outline),
                      textInputAction: TextInputAction.done,
                      onFieldSubmitted: (value) {},
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
