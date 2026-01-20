import 'package:dartz/dartz.dart';

import 'package:social_app/core/errors/failures.dart';

import 'package:social_app/core/models/user_model.dart';
import 'package:social_app/features/chat_tab/data/data_sources/chat_data_source.dart';

import '../../domain/repositories/chat_repo.dart';

class ChatRepoImp implements ChatRepo{
  ChatDataSource chatDataSource;

  ChatRepoImp(this.chatDataSource);
  @override
  Future<Either<Failure, List<UserModel>>> getUsers() {
 return chatDataSource.getUsers();
  }
}