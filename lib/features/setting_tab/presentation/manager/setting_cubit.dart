import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:social_app/core/models/user_model.dart';
import 'package:social_app/features/setting_tab/presentation/manager/setting_state.dart';

import '../../../home_layout/data/remote/data_sources/layout_data_source.dart';
import '../../../home_layout/data/repositories/layout_data_repo.dart';
import '../../../home_layout/domain/repositories/layout_domain_repo.dart';
import '../../../home_layout/domain/use_cases/get_user_use_case.dart';

class SettingCubit extends Cubit<SettingState> {
  final LayoutDataSource layoutDataSource;
  SettingCubit(this.layoutDataSource) : super(SettingInitial());

  static SettingCubit get(context) => BlocProvider.of(context);

  UserModel? userModel;


  void getUserData(String uId) async {
    emit(GetUserLoadingState());
    LayoutDataRepo layoutDomainRepo = LayoutDataRepo(layoutDataSource);
    GetUserUseCase getUserUseCase = GetUserUseCase(layoutDomainRepo);
    var result = await getUserUseCase.call(uId);
    result.fold(
      (failure) {
        emit(GetUserErrorState(failure.message));
      },
      (user) {
        userModel = user;
        emit(GetUserSuccessState(user));
      },
    );
  }
}
