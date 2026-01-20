import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../entities/message_entity.dart';

abstract class ChatDetailsRepo {
  Future<Either<Failure, List<MessageEntity>>> getMessages(String receiverId);
  Future<Either<Failure, void>> sendMessage(MessageEntity message);
}
