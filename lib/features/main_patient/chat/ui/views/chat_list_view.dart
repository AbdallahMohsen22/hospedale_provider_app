import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hospedale_provider_app/core/core.dart';
import 'package:hospedale_provider_app/features/main_patient/chat/data/models/chat_model.dart';
import 'package:hospedale_provider_app/features/main_patient/chat/logic/chat_cubit.dart';
import 'package:hospedale_provider_app/features/main_patient/chat/logic/chat_state.dart';

class ChatListView extends StatefulWidget {
  const ChatListView({super.key});

  @override
  State<ChatListView> createState() => _ChatListViewState();
}

class _ChatListViewState extends State<ChatListView> {
  @override
  void initState() {
    super.initState();
    context.read<ChatCubit>().getChats();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: Text(
          context.tr.messages_label,
          style: TextStyle(
            fontSize: 18.sp,
            fontWeight: FontWeight.w700,
            color: AppColors.primaryColor,
          ),
        ),
        centerTitle: true,
        /*actions: [
          IconButton(
            icon: const Icon(Icons.search, color: Color(0xFF13354E)),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.more_vert, color: Color(0xFF13354E)),
            onPressed: () {},
          ),
          wGap8,
        ],*/
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(color: const Color(0xFFE2E8F0), height: 1),
        ),
      ),
      body: BlocBuilder<ChatCubit, ChatState>(
        builder: (context, state) {
          return state.maybeWhen(
            getChatsLoading: () =>
                const Center(child: CircularProgressIndicator()),
            getChatsError: (message) => Center(child: Text(message)),
            getChatsSuccess: (chats) {
              if (chats.isEmpty) {
                return Center(child: Text(context.tr.no_chats_found));
              }
              return ListView.separated(
                padding: EdgeInsets.only(top: 10.h, bottom: 200.h),
                itemCount: chats.length,
                separatorBuilder: (context, index) => Padding(
                  padding: EdgeInsets.only(left: 92.w, right: 20.w),
                  child: const Divider(color: Color(0xFFE2E8F0), height: 1),
                ),
                itemBuilder: (context, index) {
                  final chat = chats[index];
                  return _ChatListItem(
                    chat: chat,
                    onTap: () {
                      Navigator.pushNamed(
                        context,
                        chatPageRoute,
                        arguments: chat,
                      ).then((_) {
                        if (context.mounted) {
                          context.read<ChatCubit>().getChats();
                        }
                      });
                    },
                  );
                },
              );
            },
            orElse: () => const SizedBox.shrink(),
          );
        },
      ),
    );
  }
}

class _ChatListItem extends StatelessWidget {

  const _ChatListItem({
    required this.chat,
    required this.onTap,
  });
  final ChatModel chat;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
        child: Row(
          children: [
            Stack(
              children: [
                CircleAvatar(
                  radius: 24.r,
                  backgroundColor: const Color(0xFFE2E8F0),
                  backgroundImage: chat.otherUser?.avatar != null
                      ? NetworkImage(chat.otherUser!.avatar!)
                      : null,
                  child: chat.otherUser?.avatar == null
                      ? Icon(
                          Icons.person,
                          color: const Color(0xFF64748B),
                          size: 24.sp,
                        )
                      : null,
                ),
                // Note: Online status not provided by API yet, could be inferred or added later
              ],
            ),
            wGap16,
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        chat.otherUser?.name ?? context.tr.un_known,
                        style: TextStyle(
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w700,
                          color: AppColors.primaryColor,
                        ),
                      ),
                      Text(
                        chat.lastMessage?.sentAt != null
                            ? _formatTime(chat.lastMessage!.sentAt!)
                            : "",
                        style: TextStyle(
                          fontSize: 10.sp,
                          color: const Color(0xFF94A3B8),
                        ),
                      ),
                    ],
                  ),
                  hGap8,
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          chat.lastMessage?.body ?? context.tr.no_messages_yet,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 12.sp,
                            color: (chat.unreadCount ?? 0) > 0
                                ? AppColors.primaryColor
                                : const Color(0xFF64748B),
                            fontWeight: (chat.unreadCount ?? 0) > 0
                                ? FontWeight.w600
                                : FontWeight.w400,
                          ),
                        ),
                      ),
                      if ((chat.unreadCount ?? 0) > 0)
                        Container(
                          margin: EdgeInsets.only(left: 8.w),
                          padding: EdgeInsets.all(7.r),
                          decoration: const BoxDecoration(
                            color: Color(0xFF13354E),
                            shape: BoxShape.circle,
                          ),
                          child: Text(
                            chat.unreadCount.toString(),
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 10.sp,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _formatTime(String sentAt) {
    try {
      final dateTime = DateTime.parse(sentAt).toLocal();
      final now = DateTime.now();
      if (dateTime.day == now.day &&
          dateTime.month == now.month &&
          dateTime.year == now.year) {
        return "${dateTime.hour.toString().padLeft(2, '0')}:${dateTime.minute.toString().padLeft(2, '0')}";
      } else {
        return "${dateTime.day}/${dateTime.month}";
      }
    } catch (e) {
      return "";
    }
  }
}
