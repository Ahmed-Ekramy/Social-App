import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:social_app/core/models/user_model.dart';
import '../../domain/use_cases/search_users_use_case.dart';

abstract class UsersState {}

class UsersInitial extends UsersState {}

class SearchUsersLoading extends UsersState {}
class SearchUsersSuccess extends UsersState {
  final List<UserModel> users;
  SearchUsersSuccess(this.users);
}
class SearchUsersError extends UsersState {
  final String message;
  SearchUsersError(this.message);
}

class UsersCubit extends Cubit<UsersState> {
  final SearchUsersUseCase searchUsersUseCase;

  UsersCubit(this.searchUsersUseCase) : super(UsersInitial());

  static UsersCubit get(context) => BlocProvider.of(context);

  void searchUsers(String query) async {
    if (query.isEmpty) {
      emit(UsersInitial());
      return;
    }
    emit(SearchUsersLoading());
    var result = await searchUsersUseCase.call(query);
    result.fold(
      (failure) => emit(SearchUsersError(failure.message)),
      (users) => emit(SearchUsersSuccess(users)),
    );
  }
}
