import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:social_app/features/login/data/data_sources/login_data_source.dart';
import 'package:social_app/features/login/data/repositories/login_data_repo.dart';
import 'package:social_app/features/login/domain/repositories/login_domain_repo.dart';
import 'package:social_app/features/login/domain/use_cases/logout_use_case.dart';
import 'package:social_app/features/users_tab/presentation/manager/profile_state.dart';
import 'package:social_app/features/login/data/data_sources/login_remote_data_source.dart';
import '../../../../core/utils/cache_helper.dart';

class ProfileCubit extends Cubit<ProfileStates> {
  ProfileCubit() : super(ProfileInitialState());

  static ProfileCubit get(context) => BlocProvider.of(context);

  void logout() async {
    emit(ProfileLogoutLoadingState());
    LoginDataSource loginDataSource = LoginRemoteDataSource(); 
    LoginDomainRepo loginDomainRepo = LoginDataRepo(loginDataSource: loginDataSource);
    LogoutUseCase logoutUseCase = LogoutUseCase(loginDomainRepo: loginDomainRepo);

    var result = await logoutUseCase.call();

    result.fold(
      (failure) => emit(ProfileLogoutErrorState(failure.message)),
      (_) {
        CacheHelper.removeData(key: 'uId');
        emit(ProfileLogoutSuccessState());
      }
    );
  }
}
