import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../../domain/entities/message_entity.dart';
import '../../domain/repositories/chat_details_repo.dart';
import '../data_sources/chat_details_remote_data_source.dart';
import '../models/message_model.dart';

class ChatDetailsRepoImpl implements ChatDetailsRepo {
  final ChatDetailsRemoteDataSource dataSource;

  ChatDetailsRepoImpl({required this.dataSource});

  @override
  Future<Either<Failure, List<MessageEntity>>> getMessages(String receiverId) async {
    final result = await dataSource.getMessages(receiverId);
    return result.fold(
      (failure) => Left(failure),
      (models) => Right(models),
    );
  }

  @override
  Future<Either<Failure, void>> sendMessage(MessageEntity message) async {
    final messageModel = MessageModel(
      id: message.id,
      senderId: message.senderId,
      receiverId: message.receiverId,
      text: message.text,
      createdAt: message.createdAt,
      isRead: message.isRead,
    );
    return await dataSource.sendMessage(messageModel);
  }
}
