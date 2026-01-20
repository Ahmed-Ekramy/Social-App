import 'package:equatable/equatable.dart';
import '../../domain/entities/message_entity.dart';

abstract class ChatDetailsState extends Equatable {
  const ChatDetailsState();

  @override
  List<Object> get props => [];
}

class ChatDetailsInitial extends ChatDetailsState {}

class ChatDetailsLoading extends ChatDetailsState {}

class ChatDetailsSuccess extends ChatDetailsState {
  final List<MessageEntity> messages;

  const ChatDetailsSuccess(this.messages);

  @override
  List<Object> get props => [messages];
}

class ChatDetailsError extends ChatDetailsState {
  final String message;

  const ChatDetailsError(this.message);

  @override
  List<Object> get props => [message];
}

class SendMessageLoading extends ChatDetailsState {}

class SendMessageSuccess extends ChatDetailsState {}

class SendMessageError extends ChatDetailsState {
  final String message;

  const SendMessageError(this.message);

  @override
  List<Object> get props => [message];
}
