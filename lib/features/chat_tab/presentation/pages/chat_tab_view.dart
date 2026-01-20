import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:social_app/features/chat_tab/data/data_sources/remote/chat_remote.dart';

import '../../../chat_details/presentation/pages/chat_details_view.dart';
import '../manager/chat_cubit.dart';
import '../manager/chat_state.dart';
import '../widgets/user_chat_card.dart';

class ChatTabView extends StatelessWidget {
  const ChatTabView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ChatCubit(ChatRemote())..getUsers(),

      child: BlocBuilder<ChatCubit, ChatState>(
        builder: (context, state) {
          if (state is GetUsersLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (state is GetUsersSuccess) {
            return Padding(
              padding: EdgeInsets.symmetric(vertical: 10.h, horizontal: 10.w),
              child: ListView.separated(
                separatorBuilder: (context, index) =>
                    Divider(color: Colors.grey[300], thickness: 1),
                itemBuilder: (context, index) => InkWell(
                  onTap: () {
                    Navigator.push(
                      context,
                      ChatDetailsView.route(
                        receiverId: state.users[index].uId ?? "",
                        receiverName: state.users[index].name ?? "",
                        receiverImage: state.users[index].imageUrl,
                      ),
                    );
                  },
                  child: UserChatCard(state.users[index]),
                ),
                itemCount: state.users.length,
              ),
            );
          }
          return const Center(child: Text("Error"));
        },
      ),
    );
  }
}
