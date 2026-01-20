import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/utils/app_color.dart';
import '../../../../core/utils/constant.dart';
import '../../data/data_sources/chat_details_remote_data_source.dart';
import '../../data/repositories/chat_details_repo_impl.dart';
import '../../domain/use_cases/get_messages_use_case.dart';
import '../../domain/use_cases/send_message_use_case.dart';
import '../manager/chat_details_cubit.dart';
import '../manager/chat_details_state.dart';
import '../widgets/chat_bubble.dart';
import '../widgets/chat_input_widget.dart';

class ChatDetailsView extends StatefulWidget {
  final String receiverId;
  final String receiverName;
  final String? receiverImage;

  const ChatDetailsView({
    super.key,
    required this.receiverId,
    required this.receiverName,
    this.receiverImage,
  });

  static Route route({
    required String receiverId,
    required String receiverName,
    String? receiverImage,
  }) {
    return MaterialPageRoute(
      builder: (context) {
        final dataSource = ChatDetailsRemoteDataSourceImpl();
        final repo = ChatDetailsRepoImpl(dataSource: dataSource);
        
        return BlocProvider(
          create: (context) => ChatDetailsCubit(
            getMessagesUseCase: GetMessagesUseCase(repo: repo),
            sendMessageUseCase: SendMessageUseCase(repo: repo),
          ),
          child: ChatDetailsView(
            receiverId: receiverId,
            receiverName: receiverName,
            receiverImage: receiverImage,
          ),
        );
      },
    );
  }

  @override
  State<ChatDetailsView> createState() => _ChatDetailsViewState();
}

class _ChatDetailsViewState extends State<ChatDetailsView> {
  final TextEditingController _controller = TextEditingController();
  final String _currentUserId = uId ?? ''; // Use global uId

  @override
  void initState() {
    super.initState();
    context.read<ChatDetailsCubit>().getMessages(widget.receiverId);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0.5,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.blue),
          onPressed: () => Navigator.pop(context),
        ),
        title: Row(
          children: [
            CircleAvatar(
              backgroundImage: widget.receiverImage != null 
                  ? NetworkImage(widget.receiverImage!) 
                  : const AssetImage('assets/images/user.png') as ImageProvider, // Default fallback
            ),
             SizedBox(width: 8.w),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.receiverName,
                  style: const TextStyle(
                    color: Colors.black,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const Row(
                  children: [
                    Text(
                      'Active now',
                      style: TextStyle(
                        color: Colors.grey,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: BlocBuilder<ChatDetailsCubit, ChatDetailsState>(
              builder: (context, state) {
                if (state is ChatDetailsLoading && state is! ChatDetailsSuccess) {
                  return const Center(child: CircularProgressIndicator());
                } else if (state is ChatDetailsError) {
                  return Center(child: Text(state.message));
                } else if (state is ChatDetailsSuccess) {
                   if (state.messages.isEmpty) {
                    return const Center(child: Text('No messages yet.'));
                  }
                  return ListView.builder(
                    padding:  EdgeInsets.only(top: 20.h),
                    itemCount: state.messages.length + 1,
                    itemBuilder: (context, index) {
                      if (index == 0) {
                        return Center(
                          child: Container(
                            margin: const EdgeInsets.only(bottom: 20),
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                            decoration: BoxDecoration(
                              color: Colors.grey[100],
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: const Text('TODAY', style: TextStyle(fontSize: 12, color: Colors.grey)),
                          ),
                        );
                      }
                      final message = state.messages[index - 1];
                      return ChatBubble(
                        message: message,
                        isMe: message.senderId == _currentUserId,
                      );
                    },
                  );
                }
                return const SizedBox();
              },
            ),
          ),
          ChatInputWidget(
            controller: _controller,
            onSend: () {
              if (_controller.text.isNotEmpty) {
                context.read<ChatDetailsCubit>().sendMessage(
                  text: _controller.text,
                  senderId: _currentUserId,
                  receiverId: widget.receiverId,
                );
                _controller.clear();
              }
            },
          ),
        ],
      ),
    );
  }
}
