import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hospedale_provider_app/core/core.dart';
import 'package:hospedale_provider_app/features/chat/data/models/chat_model.dart';
import 'package:hospedale_provider_app/features/chat/logic/chat_cubit.dart';
import 'package:hospedale_provider_app/features/chat/logic/chat_state.dart';
import 'package:toastification/toastification.dart';

class ChatView extends StatefulWidget {
  const ChatView({required this.chat, super.key});
  final ChatModel chat;

  @override
  State<ChatView> createState() => _ChatViewState();
}

class _ChatViewState extends State<ChatView> {
  final TextEditingController _messageController = TextEditingController();
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    context.read<ChatCubit>().getChatMessages(widget.chat.id!);
  }

  @override
  void dispose() {
    _messageController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _scrollToBottom() {
    if (_scrollController.hasClients) {
      _scrollController.animateTo(
        _scrollController.position.maxScrollExtent,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.customColors.scaffoldBackground,
      appBar: _buildAppBar(context),
      body: Column(
        children: [
          Expanded(
            child: BlocConsumer<ChatCubit, ChatState>(
              listener: (context, state) {
                state.maybeWhen(
                  getMessagesSuccess: (_) => WidgetsBinding.instance
                      .addPostFrameCallback((_) => _scrollToBottom()),
                  getMessagesError: (message) => context.defaultSnackBar(
                    title: context.tr.error_label,
                    description: message,
                    type: ToastificationType.error,
                  ),
                  sendMessageSuccess: (_) {
                    _messageController.clear();
                    context.read<ChatCubit>().getChatMessages(widget.chat.id!);
                  },
                  sendMessageError: (message) => context.defaultSnackBar(
                    title: context.tr.error_label,
                    description: message,
                    type: ToastificationType.error,
                  ),
                  orElse: () {},
                );
              },
              builder: (context, state) {
                return state.maybeWhen(
                  getMessagesLoading: () => _buildMessagesSkeleton(context),
                  getMessagesError: (message) => Center(child: Text(message)),
                  getMessagesSuccess: (messages) {
                    if (messages.isEmpty) {
                      return ListView(
                        padding: EdgeInsets.all(20.r),
                        children: [
                          _buildEncryptionBadge(),
                          hGap24,
                          Center(child: Text(context.tr.no_messages_yet)),
                        ],
                      );
                    }

                    final listItems = <Widget>[_buildEncryptionBadge()];
                    DateTime? lastDate;
                    for (var i = 0; i < messages.length; i++) {
                      final message = messages[i];
                      if (message.sentAt != null) {
                        try {
                          final date = DateTime.parse(
                            message.sentAt!,
                          ).toLocal();
                          final dateOnly = DateTime(
                            date.year,
                            date.month,
                            date.day,
                          );
                          if (lastDate == null || dateOnly != lastDate) {
                            listItems.add(_buildDateSeparator(dateOnly));
                            lastDate = dateOnly;
                          }
                        } on Object catch (_) {}
                      }

                      final isMe =
                          message.isMine ??
                          (message.sender?.id != null
                              ? message.sender!.id != widget.chat.otherUser?.id
                              : (message.senderId != null &&
                                    message.senderId !=
                                        widget.chat.otherUser?.id));

                      listItems.add(
                        Padding(
                          padding: EdgeInsets.only(top: 12.h),
                          child: isMe
                              ? _buildUserMessage(
                                  message.body ?? "",
                                  _formatTime(message.sentAt ?? ""),
                                )
                              : _buildDoctorMessage(
                                  message.body ?? "",
                                  _formatTime(message.sentAt ?? ""),
                                ),
                        ),
                      );
                    }

                    return ListView.builder(
                      controller: _scrollController,
                      padding: EdgeInsets.only(
                        left: 20.w,
                        right: 20.w,
                        bottom: 20.h,
                      ),
                      itemCount: listItems.length,
                      itemBuilder: (context, index) {
                        return listItems[index];
                      },
                    );
                  },
                  orElse: () => const SizedBox.shrink(),
                );
              },
            ),
          ),
          _buildMessageInput(),
        ],
      ),
    );
  }

  Widget _buildMessagesSkeleton(BuildContext context) {
    return AppSkeletonizer(
      enabled: true,
      child: ListView(
        padding: EdgeInsets.only(left: 20.w, right: 20.w, bottom: 20.h),
        children: [
          _buildEncryptionBadge(),
          hGap24,
          Padding(
            padding: EdgeInsets.only(top: 12.h),
            child: _buildDoctorMessage(
              'Loading incoming message placeholder',
              '00:00',
            ),
          ),
          Padding(
            padding: EdgeInsets.only(top: 12.h),
            child: _buildUserMessage(
              'Loading reply placeholder',
              '00:00',
            ),
          ),
          Padding(
            padding: EdgeInsets.only(top: 12.h),
            child: _buildDoctorMessage(
              'Another placeholder message line here',
              '00:00',
            ),
          ),
        ],
      ),
    );
  }

  PreferredSizeWidget _buildAppBar(BuildContext context) {
    return AppBar(
      backgroundColor: context.customColors.surface,
      elevation: 0,
      leading: IconButton(
        icon: Icon(Icons.arrow_back, color: context.customColors.textPrimary),
        onPressed: () => Navigator.of(context).pop(),
      ),
      title: Row(
        children: [
          CircleAvatar(
            radius: 18.r,
            backgroundColor: context.customColors.borderStrong,
            backgroundImage: widget.chat.otherUser?.avatar != null
                ? NetworkImage(widget.chat.otherUser!.avatar!)
                : null,
            child: widget.chat.otherUser?.avatar == null
                ? Icon(
                    Icons.person,
                    color: context.customColors.textSecondary,
                    size: 20.sp,
                  )
                : null,
          ),
          wGap12,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.chat.otherUser?.name ?? context.tr.un_known,
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w700,
                    color: context.customColors.textPrimary,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                Text(
                  widget.chat.otherUser?.role ?? "",
                  style: TextStyle(
                    fontSize: 10.sp,
                    color: context.customColors.textSecondary,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      /*actions: [
        IconButton(
          icon: const Icon(Icons.phone_outlined, color: AppColors.primaryColor),
          onPressed: () {},
        ),
        IconButton(
          icon: const Icon(Icons.videocam_outlined, color: AppColors.primaryColor),
          onPressed: () {},
        ),
        wGap8,
      ],*/
      bottom: PreferredSize(
        preferredSize: const Size.fromHeight(1),
        child: Container(color: context.customColors.borderStrong, height: 1),
      ),
    );
  }

  Widget _buildEncryptionBadge() {
    return Center(
      child: Container(
        margin: EdgeInsets.symmetric(vertical: 12.h),
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
        decoration: BoxDecoration(
          color: context.customColors.warningBg,
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(color: context.customColors.warningBg, width: 0.5),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.lock_outline,
              size: 14,
              color: context.customColors.warning,
            ),
            wGap8,
            Text(
              context.tr.secure_encrypted,
              style: TextStyle(
                fontSize: 10.sp,
                fontWeight: FontWeight.w800,
                color: context.customColors.warning,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDateSeparator(DateTime dateTime) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final yesterday = today.subtract(const Duration(days: 1));
    final isArabic = Localizations.localeOf(context).languageCode == 'ar';

    String label;
    if (dateTime == today) {
      label = isArabic ? "اليوم" : "Today";
    } else if (dateTime == yesterday) {
      label = isArabic ? "أمس" : "Yesterday";
    } else {
      if (isArabic) {
        label = "${dateTime.day}/${dateTime.month}/${dateTime.year}";
      } else {
        const months = [
          "Jan",
          "Feb",
          "Mar",
          "Apr",
          "May",
          "Jun",
          "Jul",
          "Aug",
          "Sep",
          "Oct",
          "Nov",
          "Dec",
        ];
        label =
            "${dateTime.day} ${months[dateTime.month - 1]} ${dateTime.year}";
      }
    }

    return Center(
      child: Container(
        margin: EdgeInsets.only(top: 24.h, bottom: 8.h),
        padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 6.h),
        decoration: BoxDecoration(
          color: context.customColors.surfaceMuted,
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(
            color: context.customColors.borderStrong,
            width: 0.5,
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 10.sp,
            fontWeight: FontWeight.w600,
            color: context.customColors.textSecondary,
          ),
        ),
      ),
    );
  }

  Widget _buildDoctorMessage(String message, String time) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        CircleAvatar(
          radius: 14.r,
          backgroundColor: context.customColors.borderStrong,
          backgroundImage:
              widget.chat.otherUser?.avatar != null &&
                  widget.chat.otherUser!.avatar!.isNotEmpty
              ? NetworkImage(widget.chat.otherUser!.avatar!)
              : null,
          child:
              widget.chat.otherUser?.avatar == null ||
                  widget.chat.otherUser!.avatar!.isEmpty
              ? Icon(
                  Icons.person,
                  color: context.customColors.textSecondary,
                  size: 16.sp,
                )
              : null,
        ),
        wGap12,
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
                decoration: BoxDecoration(
                  color: context.customColors.surface,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(16.r),
                    topRight: Radius.circular(16.r),
                    bottomRight: Radius.circular(16.r),
                    bottomLeft: Radius.circular(2.r),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.03),
                      blurRadius: 8,
                      offset: const Offset(0, 3),
                    ),
                  ],
                  border: Border.all(
                    color: context.customColors.borderStrong,
                    width: 0.5,
                  ),
                ),
                child: Text(
                  message,
                  style: TextStyle(
                    fontSize: 13.sp,
                    color: context.customColors.textPrimary,
                    fontWeight: FontWeight.w500,
                    height: 1.4,
                  ),
                ),
              ),
              hGap4,
              Padding(
                padding: EdgeInsets.only(left: 4.w),
                child: Text(
                  time,
                  style: TextStyle(
                    fontSize: 9.sp,
                    color: context.customColors.textMuted,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ),
        wGap40,
      ],
    );
  }

  Widget _buildUserMessage(String message, String time) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        wGap40,
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Container(
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
                decoration: BoxDecoration(
                  color: context.customColors.brandPrimary,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(16.r),
                    topRight: Radius.circular(16.r),
                    bottomLeft: Radius.circular(16.r),
                    bottomRight: Radius.circular(2.r),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: context.customColors.brandPrimary.withValues(
                        alpha: 0.15,
                      ),
                      blurRadius: 8,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                child: Text(
                  message,
                  style: TextStyle(
                    fontSize: 13.sp,
                    color: Colors.white,
                    height: 1.4,
                  ),
                ),
              ),
              hGap4,
              Padding(
                padding: EdgeInsets.only(right: 4.w),
                child: Text(
                  time,
                  style: TextStyle(
                    fontSize: 9.sp,
                    color: context.customColors.textMuted,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildMessageInput() {
    return Container(
      padding: EdgeInsets.only(
        left: 16.w,
        right: 16.w,
        top: 10.h,
        bottom: 10.h,
      ),
      decoration: BoxDecoration(
        color: context.customColors.surface,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, -5),
          ),
        ],
        border: Border(
          top: BorderSide(color: context.customColors.borderStrong),
        ),
      ),
      child: SafeArea(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  color: context.customColors.scaffoldBackground,
                  borderRadius: BorderRadius.circular(24.r),
                  border: Border.all(color: context.customColors.borderStrong),
                ),
                child: TextField(
                  controller: _messageController,
                  maxLines: 5,
                  minLines: 1,
                  style: TextStyle(
                    fontSize: 13.sp,
                    color: context.customColors.textPrimary,
                  ),
                  decoration: InputDecoration(
                    hintText: context.tr.type_message,
                    hintStyle: TextStyle(
                      fontSize: 13.sp,
                      color: context.customColors.textMuted,
                    ),
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: 16.w,
                      vertical: 10.h,
                    ),
                  ),
                ),
              ),
            ),
            wGap12,
            Material(
              color: context.customColors.brandPrimary,
              shape: const CircleBorder(),
              elevation: 2,
              child: InkWell(
                customBorder: const CircleBorder(),
                onTap: () {
                  if (_messageController.text.trim().isNotEmpty) {
                    context.read<ChatCubit>().sendMessage(
                      receiverId: widget.chat.otherUser!.id!,
                      body: _messageController.text.trim(),
                      chatId: widget.chat.id!,
                    );
                  }
                },
                child: Container(
                  height: 44.h,
                  width: 44.w,
                  alignment: Alignment.center,
                  child: Icon(
                    Icons.send_rounded,
                    color: Colors.white,
                    size: 20.sp,
                  ),
                ),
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
      return "${dateTime.hour.toString().padLeft(2, '0')}:${dateTime.minute.toString().padLeft(2, '0')}";
    } on Object catch (_) {
      return "";
    }
  }
}
