import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dartz/dartz.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/errors/firebase_error_handler.dart';
import '../models/message_model.dart';

abstract class ChatDetailsRemoteDataSource {
  Future<Either<Failure, List<MessageModel>>> getMessages(String receiverId);
  Future<Either<Failure, void>> sendMessage(MessageModel message);
}

class ChatDetailsRemoteDataSourceImpl implements ChatDetailsRemoteDataSource {
  final FirebaseFirestore firestore = FirebaseFirestore.instance;
  final FirebaseAuth auth = FirebaseAuth.instance;

  @override
  Future<Either<Failure, List<MessageModel>>> getMessages(String receiverId) async {
    try {
      final myId = auth.currentUser!.uid;
      final result = await firestore
          .collection('users')
          .doc(myId)
          .collection('chats')
          .doc(receiverId)
          .collection('messages')
          .orderBy('createdAt', descending: false)
          .get();

      final messages = result.docs.map((doc) => MessageModel.fromJson(doc.data())).toList();
      return Right(messages);
    } catch (e) {
      return Left(FirebaseErrorHandler.handleGenericError(e));
    }
  }

  @override
  Future<Either<Failure, void>> sendMessage(MessageModel message) async {
    try {
      final myId = auth.currentUser!.uid;
      final receiverId = message.receiverId;

      final messageMap = message.toJson();

      // Write to sender's chat
      await firestore
          .collection('users')
          .doc(myId)
          .collection('chats')
          .doc(receiverId)
          .collection('messages')
          .add(messageMap);

      // Write to receiver's chat (only if receiver is different from sender)
      if (myId != receiverId) {
        await firestore
            .collection('users')
            .doc(receiverId)
            .collection('chats')
            .doc(myId)
            .collection('messages')
            .add(messageMap);
      }

      return const Right(null);
    } catch (e) {
      return Left(FirebaseErrorHandler.handleGenericError(e));
    }
  }
}
