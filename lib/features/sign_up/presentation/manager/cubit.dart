import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:social_app/features/sign_up/domain/repositories/sign_up_repository.dart';
import '../../data/datasources/sign_up_remote_datasource.dart';
import '../../data/models/create_user_model.dart';
import '../../data/repositories/sign_up_repository_impl.dart';
import '../../domain/usecases/create_user_use_case.dart';
import '../../domain/usecases/sign_up_usecase.dart';
import 'states.dart';

class SignUpCubit extends Cubit<SignUpState> {
  SignUpRemoteDataSource dataSource;

  SignUpCubit(this.dataSource) : super(SignUpInitialState());

  static SignUpCubit get(context) => BlocProvider.of(context);

  // Form and Controllers
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  AutovalidateMode autovalidateMode = AutovalidateMode.disabled;
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();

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
    if (!isClosed) emit(VisibilityPasswordIconState());
  }

  void toggleConfirmPasswordVisibility() {
    isConfirmPassword = !isConfirmPassword;
    if (!isClosed) emit(VisibilityConfirmPasswordIconState());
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
      if (!isClosed) emit(SignUpLoadingState());
      SignUpRepository signUpRepository = SignUpRepositoryImpl(dataSource);
      SignUpUseCase signUpUseCase = SignUpUseCase(signUpRepository);
      final result = await signUpUseCase.call(
        email: emailController.text.trim(),
        password: passwordController.text,
        name: nameController.text.trim(),
      );
      print(" emailController.text.trim()${emailController.text.trim()}");
      print(" passwordController.text${passwordController.text}");
      
      if (isClosed) return;

      result.fold((failure) {
        print(failure.message);
        if (!isClosed) emit(SignUpErrorState(failure.message));
      }, (user) async {
        // Await user creation in database before emitting success
        await createUse(
          name: nameController.text.trim(),
          email: emailController.text.trim(),
          password: passwordController.text,
          confirmPassword: confirmPasswordController.text,
          id: user.user!.uid,
        );
        
        if (!isClosed) {
          emit(SignUpSuccessState(user));
        }
      });
    } else {
      autovalidateMode = AutovalidateMode.always;
      if (!isClosed) emit(AutovalidateModeState());
    }
  }

  Future<void> createUse({
    required String name,
    required String email,
    required String password,
    required String confirmPassword,
    required String id,
  }) async {
    CreateUserModel userModel = CreateUserModel(
      name: name,
      email: email,
      password: password,
      confirmPassword: confirmPassword,
      id: id,
    );
    SignUpRepository signUpUseCase = SignUpRepositoryImpl(dataSource);
    CreateUseCase createUseCase = CreateUseCase(signUpUseCase);
    final result = await createUseCase.call(userModel: userModel);
    
    if (isClosed) return;

    result.fold((failure) {
      print(failure.message);
      if (!isClosed) emit(CreateUserErrorState(failure.message));
    }, (user) {
      if (!isClosed) emit(CreateUserSuccessState());
    });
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
