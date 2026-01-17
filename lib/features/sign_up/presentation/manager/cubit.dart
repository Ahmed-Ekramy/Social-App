import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecases/sign_up_usecase.dart';
import 'states.dart';

class SignUpCubit extends Cubit<SignUpState> {
  final SignUpUseCase signUpUseCase;

  SignUpCubit(this.signUpUseCase) : super(SignUpInitialState());

  static SignUpCubit get(context) => BlocProvider.of(context);

  // Form and Controllers
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  AutovalidateMode autovalidateMode = AutovalidateMode.disabled;
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController = TextEditingController();

  // Focus Nodes
  final FocusNode nameFocusNode = FocusNode();
  final FocusNode emailFocusNode = FocusNode();
  final FocusNode passwordFocusNode = FocusNode();
  final FocusNode confirmPasswordFocusNode = FocusNode();

  // Password Visibility
  bool isPassword = true;
  bool isConfirmPassword = true;

  void togglePasswordVisibility() {
    isPassword = !isPassword;
    emit(VisibilityPasswordIconState());
  }

  void toggleConfirmPasswordVisibility() {
    isConfirmPassword = !isConfirmPassword;
    emit(VisibilityConfirmPasswordIconState());
  }

  // Focus Management
  void requestEmailFocus() {
    emailFocusNode.requestFocus();
  }

  void requestPasswordFocus() {
    passwordFocusNode.requestFocus();
  }

  void requestConfirmPasswordFocus() {
    confirmPasswordFocusNode.requestFocus();
  }

  // Sign Up Method
  Future<void> signUp() async {
    if (formKey.currentState?.validate() ?? false) {
      emit(SignUpLoadingState());

      final result = await signUpUseCase.call(
        email: emailController.text.trim(),
        password: passwordController.text,
        name: nameController.text.trim(),
      );
      print(" emailController.text.trim()${emailController.text.trim()}");
      print(" passwordController.text${passwordController.text}");
      result.fold(
        (failure) {
          print(failure.message);
          emit(SignUpErrorState(failure.message));
        },
        (user) => emit(SignUpSuccessState(user)),
      );
    } else {
      autovalidateMode = AutovalidateMode.always;
      emit(AutovalidateModeState());
    }
  }

  @override
  Future<void> close() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    nameFocusNode.dispose();
    emailFocusNode.dispose();
    passwordFocusNode.dispose();
    confirmPasswordFocusNode.dispose();
    return super.close();
  }
}
