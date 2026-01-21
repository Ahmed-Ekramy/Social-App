import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:social_app/core/utils/app_color.dart';
import 'package:social_app/core/utils/text_style.dart';
import '../../../../core/shared_widget/custom_button.dart';
import '../../../../core/shared_widget/custom_text_form_field.dart';
import '../../../../core/shared_widget/auth_header.dart';
import '../../../../core/shared_widget/divider_with_text.dart';
import '../../../../core/shared_widget/social_login_row.dart';
import '../../../../core/shared_widget/auth_footer.dart';
import '../../../../core/utils/cache_helper.dart';
import '../../../../core/utils/constant.dart';
import '../../data/datasources/sign_up_remote_datasource.dart';
import '../../../home_layout/presentation/pages/home_layout_view.dart';
import '../../data/repositories/sign_up_repository_impl.dart';
import '../../domain/usecases/sign_up_usecase.dart';
import '../manager/cubit.dart';
import '../manager/states.dart';

class SignUpView extends StatelessWidget {
  const SignUpView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocProvider(
        create: (context) => SignUpCubit(
          SignUpRemoteDataSource(),
        ),
        child: BlocConsumer<SignUpCubit, SignUpState>(
          listener: (context, state) {
            if (state is SignUpSuccessState) {
              CacheHelper.saveData(key: 'uId', value: state.user.user!.uid).then((value) {
                 uId = state.user.user!.uid;
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (context) =>  HomeLayoutView( uId: uId)),
                  (route) => false,
                );
              });
            }
 else if (state is SignUpErrorState) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(state.message),
                  backgroundColor: Colors.red,
                ),
              );
            }
          },
          builder: (context, state) {
            final cubit = SignUpCubit.get(context);
            return SafeArea(
              child: AbsorbPointer(
                absorbing: state is SignUpLoadingState,
                child: SingleChildScrollView(
                  child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 20.h),
                  child: Form(
                    key: cubit.formKey,
                    autovalidateMode: cubit.autovalidateMode,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        AuthHeader(
                          title: 'Create Account',
                          subtitle: 'Sign Up To Join Our Community',
                        ),
                        Text('Name', style: AppTextStyle.inter16w600(context)),
                        SizedBox(height: 10.h),
                        CustomTextFormField(
                          controller: cubit.nameController,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Please enter your name';
                            }
                            return null;
                          },
                          focusNode: cubit.nameFocusNode,
                          keyboardType: TextInputType.name,
                          hintText: 'Enter your name',
                          hintColor: AppColors.lightGrayColor,
                          enabledBorderColor: AppColors.lightGrayColor,
                          focusedBorderColor: AppColors.primaryColor,
                          textInputAction: TextInputAction.next,
                          onFieldSubmitted: (_) {
                            cubit.requestEmailFocus();
                          },
                        ),
                        SizedBox(height: 10.h),
                        Text('Email', style: AppTextStyle.inter16w600(context)),
                        SizedBox(height: 10.h),
                        CustomTextFormField(
                          controller: cubit.emailController,
                          validator: (value){
                            if (value == null || value.isEmpty) {
                              return 'Please enter your email';
                            }
                            if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(value)) {
                              return 'Please enter a valid email address';
                            }
                            return null;
                    
                          },
                          focusNode: cubit.emailFocusNode,
                          keyboardType: TextInputType.emailAddress,
                          hintText: 'Name@gmail.com',
                          hintColor: AppColors.lightGrayColor,
                          enabledBorderColor: AppColors.lightGrayColor,
                          focusedBorderColor: AppColors.primaryColor,
                          textInputAction: TextInputAction.next,
                          onFieldSubmitted: (_) {
                            cubit.requestPasswordFocus();
                          },
                        ),
                        SizedBox(height: 10.h),
                        Text('Password', style: AppTextStyle.inter16w600(context)),
                        SizedBox(height: 10.h),
                        CustomTextFormField(
                            controller:  cubit.passwordController,
                          onSaved: (value) {
                            cubit.passwordController.text = value!;
                          },
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Please enter a password';
                            }
                            if (value.length < 8) {
                              return 'Password must be at least 8 characters';
                            }
                            if (!RegExp(r'[a-zA-Z]').hasMatch(value)) {
                              return 'Password must contain at least one letter';
                            }
                            if (!RegExp(r'[@#$]').hasMatch(value)) {
                              return 'Password must contain @, #, or \$';
                            }
                            return null;
                          },
                          focusNode: cubit.passwordFocusNode,
                          obscureText: cubit.isPassword,
                          maxLines: 1,
                          keyboardType: TextInputType.visiblePassword,
                          hintText: ' **************',
                          hintColor: AppColors.lightGrayColor,
                          enabledBorderColor: AppColors.lightGrayColor,
                          focusedBorderColor: AppColors.primaryColor,
                          textInputAction: TextInputAction.next,
                          onFieldSubmitted: (_) {
                            cubit.requestConfirmPasswordFocus();
                          },
                          suffixIcon: InkWell(
                            onTap: () {
                              cubit.togglePasswordVisibility();
                            },
                            child: Icon(
                              cubit.isPassword
                                  ? FontAwesomeIcons.eyeSlash
                                  : FontAwesomeIcons.eye,
                              color: AppColors.lightGrayColor,
                            ),
                          ),
                        ),
                        SizedBox(height: 10.h),
                        Text('Confirm Password', style: AppTextStyle.inter16w600(context)),
                        SizedBox(height: 10.h),
                        CustomTextFormField(
                          controller:  cubit.confirmPasswordController,
                          onSaved: (value) {
                            cubit.confirmPasswordController.text = value!;
                          },
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Please confirm your password';
                            }
                            if (value != cubit.passwordController.text) {
                              return 'Passwords do not match';
                            }
                            return null;
                          },
                          focusNode: cubit.confirmPasswordFocusNode,
                          obscureText: cubit.isConfirmPassword,
                          maxLines: 1,
                          keyboardType: TextInputType.visiblePassword,
                          hintText: ' **************',
                          hintColor: AppColors.lightGrayColor,
                          enabledBorderColor: AppColors.lightGrayColor,
                          focusedBorderColor: AppColors.primaryColor,
                          textInputAction: TextInputAction.done,
                          onFieldSubmitted: (_) {
                            cubit.signUp();
                          },
                          suffixIcon: InkWell(
                            onTap: () {
                              cubit.toggleConfirmPasswordVisibility();
                            },
                            child: Icon(
                              cubit.isConfirmPassword
                                  ? FontAwesomeIcons.eyeSlash
                                  : FontAwesomeIcons.eye,
                              color: AppColors.lightGrayColor,
                            ),
                          ),
                        ),
                        SizedBox(height: 20.h),
                        CustomElevButton(
                          height: 50.h,
                          onPressed:  () {
                            cubit.signUp( );
                          },
                          buttonName: state is SignUpLoadingState ? 'Loading...' : 'Sign Up',
                          textStyle: AppTextStyle.inter16w500white,
                          colorButton: AppColors.primaryColor,
                        ),
                        SizedBox(height: 10.h),
                        DividerWithText(),
                        SizedBox(height: 10.h),
                        SocialLoginRow(),
                        SizedBox(height: 10.h),
                        AuthFooter(
                          questionText: 'Already have an account?',
                          actionText: 'Sign In',
                          onActionTap: () {
                            Navigator.pop(context);
                          },
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ));
          },
        ),
      ),
    );
  }
}
