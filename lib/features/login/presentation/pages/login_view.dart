import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:social_app/core/utils/app_color.dart';
import 'package:social_app/core/utils/text_style.dart';
import '../../../../core/shared_widget/custom_button.dart';
import '../../../../core/shared_widget/custom_text_form_field.dart';
import '../../../../core/shared_widget/auth_header.dart';
import '../../../../core/shared_widget/divider_with_text.dart';
import '../../../../core/shared_widget/social_login_row.dart';
import '../../../../core/shared_widget/auth_footer.dart';
import '../../../home_layout/presentation/pages/home_layout_view.dart';
import '../../../sign_up/presentation/pages/sign_up_view.dart';
import '../../data/data_sources/login_remote_data_source.dart';
import '../../../../core/utils/cache_helper.dart';
import '../../../../core/utils/constant.dart';
import '../manager/cubit.dart';
import '../manager/states.dart';

class LoginView extends StatelessWidget {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocProvider(
        create: (context) => LoginCubit( loginDataSource: LoginRemoteDataSource()),
        child: BlocConsumer<LoginCubit, LoginState>(
          listener: (context, state) {
            if (state is LoginErrorState) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(state.message),
                  backgroundColor: Colors.red,
                ),
              );

            } else if (state is LoginSuccessState) {
              CacheHelper.saveData(key: 'uId', value: state.user.user!.uid).then((value) {
                uId = state.user.user!.uid;
                 Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (context) =>  HomeLayoutView( uId: uId)),
                  (route) => false,
                );
              });
            }
          },
          builder: (context, state) {
            final cubit = LoginCubit.get(context);
            return SafeArea(
              child: AbsorbPointer(
                absorbing: state is LoginLoadingState,
                child: SingleChildScrollView(
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 20.h),
                    child: Form(
                      key: cubit.formKey,
                      autovalidateMode: cubit.autoValidateMode,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          AuthHeader(
                            title: 'Welcome Back',
                            subtitle: 'Sign In To Connection Your Community',
                          ),
                          Text('Email', style: AppTextStyle.inter16w600(context)),
                          SizedBox(height: 10.h),
                          CustomTextFormField(
                            controller: cubit.emailController,
                            validator: (value) {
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
                            controller: cubit.passwordController,
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'Please enter a password';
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
                            textInputAction: TextInputAction.done,
                            onFieldSubmitted: (_) {
                              cubit.login();
                            },
                            suffixIcon: InkWell(
                              onTap: () {
                                cubit.visibilityIcon();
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
                          Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              Text(
                                'Forgot Password?',
                                style: AppTextStyle.inter16w600Primary,
                              ),
                            ],
                          ),
                          SizedBox(height: 20.h),
                          CustomElevButton(
                            height: 50.h,
                            onPressed:  () {
                              cubit.login();
                            },
                            buttonName: state is LoginLoadingState ? 'Loading...' : 'Login',
                            textStyle: AppTextStyle.inter16w500white,
                            colorButton: AppColors.primaryColor,
                          ),
                          SizedBox(height: 10.h),
                          DividerWithText(),
                          SizedBox(height: 10.h),
                          SocialLoginRow(
                            onGooglePressed: () {
                              cubit.googleLogin();
                            },
                            onFacebookPressed: () {
                              cubit.facebookLogin();
                            },
                          ),
                          SizedBox(height: 10.h),
                          AuthFooter(
                            questionText: 'Don\'t have an account?',
                            actionText: 'Sign Up',
                            onActionTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => const SignUpView(),
                                ),
                              );
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
