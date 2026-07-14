import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hospedale_provider_app/core/core.dart';
import 'package:hospedale_provider_app/features/notifications/data/models/get_notifications_response_model.dart';
import 'package:hospedale_provider_app/features/notifications/logic/notifications_cubit.dart';
import 'package:hospedale_provider_app/features/notifications/logic/notifications_state.dart';

class NotificationsView extends StatefulWidget {
  const NotificationsView({super.key});

  @override
  State<NotificationsView> createState() => _NotificationsViewState();
}

class _NotificationsViewState extends State<NotificationsView> {
  final PaginationScrollController _paginationController =
      PaginationScrollController();

  @override
  void initState() {
    super.initState();
    _paginationController.init(
      loadAction: () => context.read<NotificationsCubit>().loadMoreNotifications(),
    );
  }

  @override
  void dispose() {
    _paginationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<NotificationsCubit, NotificationsState>(
      listener: (context, state) {
        state.maybeWhen(
          deleteNotificationSuccess: AppHelper.showToast,
          deleteNotificationError: (message) =>
              AppHelper.showToast(message, isError: true),
          markAsReadSuccess: AppHelper.showToast,
          markAsReadError: (message) =>
              AppHelper.showToast(message, isError: true),
          orElse: () {},
        );
      },
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: _buildAppBar(context),
        body: BlocBuilder<NotificationsCubit, NotificationsState>(
          buildWhen: (previous, current) => current.maybeMap(
            getNotificationsLoading: (_) => true,
            getNotificationsSuccess: (_) => true,
            getNotificationsError: (_) => true,
            orElse: () => false,
          ),
          builder: (context, state) {
            return state.maybeWhen(
              getNotificationsLoading: () =>
                  const Center(child: CircularProgressIndicator()),
              getNotificationsError: (message) => Center(child: Text(message)),
              getNotificationsSuccess: (notifications) {
                if (notifications.isEmpty) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.notifications_off_outlined,
                            size: 64.sp, color: const Color(0xFFCBD5E1)),
                        hGap16,
                        Text(
                          context.tr.no_notifications,
                          style: TextStyle(
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w600,
                            color: const Color(0xFF94A3B8),
                          ),
                        ),
                      ],
                    ),
                  );
                }
                return ListView.builder(
                  controller: _paginationController.scrollController,
                  padding: EdgeInsets.zero,
                  itemCount: notifications.length,
                  itemBuilder: (context, index) {
                    final notification = notifications[index];
                    return _buildNotificationItem(
                      context: context,
                      notification: notification,
                    );
                  },
                );
              },
              orElse: () => const SizedBox.shrink(),
            );
          },
        ),
      ),
    );
  }

  PreferredSizeWidget _buildAppBar(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 0,
      centerTitle: true,
      leading: IconButton(
        icon: const Icon(Icons.arrow_back, color: Color(0xFF13354E)),
        onPressed: () => Navigator.pop(context),
      ),
      title: Text(
        context.tr.notifications,
        style: TextStyle(
          fontSize: 18.sp,
          fontWeight: FontWeight.w700,
          color: const Color(0xFF13354E),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () =>
              context.read<NotificationsCubit>().markNotificationsAsRead(),
          child: Text(
            context.tr.mark_all_read,
            style: TextStyle(
              fontSize: 14.sp,
              fontWeight: FontWeight.w600,
              color: const Color(0xFF3B82F6),
            ),
          ),
        ),
        wGap8,
      ],
      bottom: PreferredSize(
        preferredSize: const Size.fromHeight(1),
        child: Container(color: const Color(0xFFF1F5F9), height: 1),
      ),
    );
  }

  Widget _buildNotificationItem({
    required BuildContext context,
    required NotificationItem notification,
  }) {
    final isUnread = notification.readAt == null;
    final title = notification.title ?? notification.data?.title ?? context.tr.notification;
    final subtitle = notification.body ?? notification.data?.body ?? "";
    final time = notification.createdAt != null
        ? DateTime.parse(notification.createdAt!)
            .stringFormat(DateFormatType.timeAgo)
        : "";

    // Determine icon and colors based on type or title
    var icon = Icons.notifications_outlined;
    var iconBgColor = const Color(0xFFF1F5F9);
    var iconColor = const Color(0xFF64748B);

    final type = notification.type?.toLowerCase() ?? "";
    final lowTitle = title.toLowerCase();

    if (type.contains("visit") || lowTitle.contains("assignment") || lowTitle.contains("visit")) {
      icon = Icons.medical_services_outlined;
      iconBgColor = const Color(0xFFDBEAFE);
      iconColor = const Color(0xFF3B82F6);
    } else if (lowTitle.contains("payment") || lowTitle.contains("earnings")) {
      icon = Icons.account_balance_wallet_outlined;
      iconBgColor = const Color(0xFFDCFCE7);
      iconColor = const Color(0xFF22C55E);
    } else if (lowTitle.contains("message")) {
      icon = Icons.message_outlined;
      iconBgColor = const Color(0xFFF3E8FF);
      iconColor = const Color(0xFFA855F7);
    } else if (lowTitle.contains("urgent") || lowTitle.contains("error")) {
      icon = Icons.error_outline;
      iconBgColor = const Color(0xFFFFE4E6);
      iconColor = const Color(0xFFEF4444);
    }

    return Dismissible(
      key: Key(notification.id ?? UniqueKey().toString()),
      direction: DismissDirection.endToStart,
      background: Container(
        alignment: Alignment.centerRight,
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        color: const Color(0xFFEF4444),
        child: const Icon(Icons.delete_outline, color: Colors.white),
      ),
      onDismissed: (direction) {
        if (notification.id != null) {
          context.read<NotificationsCubit>().deleteNotification(notification.id!);
        }
      },
      child: Container(
        padding: EdgeInsets.all(20.r),
        decoration: BoxDecoration(
          color: isUnread ? const Color(0xFFF8FAFC) : Colors.white,
          border: const Border(bottom: BorderSide(color: Color(0xFFF1F5F9))),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                Container(
                  padding: EdgeInsets.all(12.r),
                  decoration: BoxDecoration(
                    color: iconBgColor,
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  child: Icon(icon, color: iconColor, size: 24.sp),
                ),
                if (isUnread)
                  Positioned(
                    right: 0,
                    top: 0,
                    child: Container(
                      width: 8.r,
                      height: 8.r,
                      decoration: BoxDecoration(
                        color: const Color(0xFF3B82F6),
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white, width: 1.5),
                      ),
                    ),
                  ),
              ],
            ),
            wGap12,
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Text(
                          title,
                          style: TextStyle(
                            fontSize: 14.sp,
                            fontWeight: isUnread ? FontWeight.w800 : FontWeight.w700,
                            color: const Color(0xFF13354E),
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      wGap12,
                      Text(
                        time,
                        style: TextStyle(
                          fontSize: 12.sp,
                          color: const Color(0xFF94A3B8),
                        ),
                      ),
                    ],
                  ),
                  hGap4,
                  Text(
                    subtitle,
                    style: TextStyle(
                      fontSize: 13.sp,
                      color: const Color(0xFF64748B),
                      height: 1.4,
                    ),
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
