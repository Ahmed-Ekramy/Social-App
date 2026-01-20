import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../entities/message_entity.dart';
import '../repositories/chat_details_repo.dart';

class GetMessagesUseCase {
  final ChatDetailsRepo repo;

  GetMessagesUseCase({required this.repo});

  Future<Either<Failure, List<MessageEntity>>> call(String receiverId) {
    return repo.getMessages(receiverId);
  }
}
