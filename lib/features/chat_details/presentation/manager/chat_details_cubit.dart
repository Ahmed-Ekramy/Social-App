import 'package:bloc/bloc.dart';
import '../../domain/entities/message_entity.dart';
import '../../domain/use_cases/get_messages_use_case.dart';
import '../../domain/use_cases/send_message_use_case.dart';
import 'chat_details_state.dart';

class ChatDetailsCubit extends Cubit<ChatDetailsState> {
  final GetMessagesUseCase getMessagesUseCase;
  final SendMessageUseCase sendMessageUseCase;

  ChatDetailsCubit({
    required this.getMessagesUseCase,
    required this.sendMessageUseCase,
  }) : super(ChatDetailsInitial());

  List<MessageEntity> messages = [];

  Future<void> getMessages(String receiverId) async {
    emit(ChatDetailsLoading());
    final result = await getMessagesUseCase(receiverId);
    result.fold(
      (failure) => emit(ChatDetailsError(failure.message)),
      (msgs) {
        messages = List<MessageEntity>.from(msgs);
        emit(ChatDetailsSuccess(msgs));
      },
    );
  }

  Future<void> sendMessage({
    required String text,
    required String senderId,
    required String receiverId,
  }) async {

    final newMessage = MessageEntity(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      senderId: senderId,
      receiverId: receiverId,
      text: text,
      createdAt: DateTime.now().toString(),
      isRead: false,
    );
    messages = List<MessageEntity>.from(messages);
    messages.add(newMessage);
    emit(ChatDetailsSuccess(List.from(messages)));
    final result = await sendMessageUseCase(newMessage);
    result.fold(
      (failure) {
         messages.remove(newMessage);
         emit(ChatDetailsError(failure.message));
      },
      (_) {
      },
    );
  }
}
