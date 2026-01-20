import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:social_app/features/chat_tab/data/data_sources/chat_data_source.dart';
import 'package:social_app/features/chat_tab/domain/repositories/chat_repo.dart';
import 'package:social_app/features/chat_tab/domain/use_cases/get_users_use_case.dart';

import '../../data/repositories/chat_repo_imp.dart';
import 'chat_state.dart';

class ChatCubit extends Cubit<ChatState> {
  ChatDataSource chatDataSource;

  ChatCubit(this.chatDataSource) : super(ChatInitial());

  static ChatCubit get(context) => BlocProvider.of(context);

  void getUsers()async {
    emit(GetUsersLoading());
    ChatRepo chatRepo = ChatRepoImp(chatDataSource);
    GetUserUseCase getUserUseCase = GetUserUseCase(chatRepo);
    var result = await getUserUseCase.call();
    result.fold(
      (failure) => emit(GetUsersError()),
      (users) => emit(GetUsersSuccess( users)),
    );
  }
}
