import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../entities/message_entity.dart';
import '../repositories/chat_details_repo.dart';

class SendMessageUseCase {
  final ChatDetailsRepo repo;

  SendMessageUseCase({required this.repo});

  Future<Either<Failure, void>> call(MessageEntity message) {
    return repo.sendMessage(message);
  }
}
