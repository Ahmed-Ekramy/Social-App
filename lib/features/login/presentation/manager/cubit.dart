import 'package:flutter/material.dart';
 import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:social_app/features/login/data/data_sources/login_data_source.dart';
import 'package:social_app/features/login/domain/repositories/login_domain_repo.dart';
import 'package:social_app/features/login/domain/use_cases/login_use_case.dart';
import 'package:social_app/features/login/domain/use_cases/google_login_use_case.dart';
import 'package:social_app/features/login/domain/use_cases/facebook_login_use_case.dart';
import 'package:social_app/features/login/presentation/manager/states.dart';
import 'package:social_app/features/sign_up/domain/usecases/sign_up_usecase.dart';

import '../../data/repositories/login_data_repo.dart';

class LoginCubit extends Cubit<LoginState>{
  LoginDataSource loginDataSource;
  LoginCubit( {required this.loginDataSource}) : super(LoginInitialState());
  static LoginCubit get(context)=> BlocProvider.of(context);

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  AutovalidateMode autoValidateMode = AutovalidateMode.disabled;
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  bool isPassword=true;
  void visibilityIcon(){
    isPassword=!isPassword;
    if (!isClosed) emit(VisibilityIconState());
  }

  final FocusNode emailFocusNode = FocusNode();
  final FocusNode passwordFocusNode = FocusNode();
  
  void requestPasswordFocus() {
    passwordFocusNode.requestFocus();
  }

  void login() async {
    if (formKey.currentState?.validate() ?? false) {
      if (!isClosed) emit(LoginLoadingState());
      LoginDomainRepo loginDomainRepo =
          LoginDataRepo(loginDataSource: loginDataSource);
      LoginUseCase loginUseCase = LoginUseCase(loginDomainRepo);
      var result =
          await loginUseCase.call(emailController.text, passwordController.text);
      print(" emailController.text.trim()${emailController.text.trim()}");
      print(" passwordController.text${passwordController.text}");

      if (isClosed) return;

      result.fold((failure) {
        if (!isClosed) emit(LoginErrorState(failure.message));
      }, (user) {
        if (!isClosed) emit(LoginSuccessState(user));
      });
    } else {
      autoValidateMode = AutovalidateMode.always;
      if (!isClosed) emit(AutovalidateModeState());
    }
  }

  void googleLogin() async {
    emit(LoginLoadingState());
    LoginDomainRepo loginDomainRepo = LoginDataRepo(loginDataSource: loginDataSource);
    GoogleLoginUseCase googleLoginUseCase = GoogleLoginUseCase(loginDomainRepo: loginDomainRepo);
    var result = await googleLoginUseCase.call();
    
    if (isClosed) return;
    
    result.fold((failure) {
      if (!isClosed) emit(LoginErrorState(failure.message));
    }, (user) {
      if (!isClosed) emit(LoginSuccessState(user));
    });
  }

  void facebookLogin() async {
    emit(LoginLoadingState());
    LoginDomainRepo loginDomainRepo = LoginDataRepo(loginDataSource: loginDataSource);
    FacebookLoginUseCase facebookLoginUseCase = FacebookLoginUseCase(loginDomainRepo: loginDomainRepo);
    var result = await facebookLoginUseCase.call();
    if (isClosed) return;
    result.fold((failure) {
      if (!isClosed) emit(LoginErrorState(failure.message));
    }, (user) {
      if (!isClosed) emit(LoginSuccessState(user));
    });
  }
  
  @override
  Future<void> close() {
    emailController.dispose();
    passwordController.dispose();
    emailFocusNode.dispose();
    passwordFocusNode.dispose();
    return super.close();
  }
}