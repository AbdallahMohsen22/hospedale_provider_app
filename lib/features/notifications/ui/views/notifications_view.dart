import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hospedale_provider_app/core/core.dart';
import 'package:hospedale_provider_app/features/notifications/data/models/get_notifications_response_model.dart';
import 'package:hospedale_provider_app/features/notifications/logic/notifications_cubit.dart';
import 'package:hospedale_provider_app/features/notifications/logic/notifications_state.dart';

enum _AlertKind { sos, urgent, late, missing, general }

class NotificationsView extends StatefulWidget {
  const NotificationsView({super.key});

  @override
  State<NotificationsView> createState() => _NotificationsViewState();
}

class _NotificationsViewState extends State<NotificationsView> {
  final PaginationScrollController _paginationController =
      PaginationScrollController();
  bool _unreadOnly = false;

  @override
  void initState() {
    super.initState();
    _paginationController.init(
      loadAction: () =>
          context.read<NotificationsCubit>().loadMoreNotifications(),
    );
  }

  @override
  void dispose() {
    _paginationController.dispose();
    super.dispose();
  }

  _AlertKind _kindOf(NotificationItem n) {
    final type = (n.type ?? '').toLowerCase();
    final title = (n.title ?? n.data?.title ?? '').toLowerCase();
    final priority = (n.data?.priority ?? '').toLowerCase();
    if (title.contains('sos') ||
        title.contains('emergency') ||
        priority == 'sos') {
      return _AlertKind.sos;
    }
    if (title.contains('urgent') ||
        priority == 'urgent' ||
        type.contains('visit')) {
      return _AlertKind.urgent;
    }
    if (title.contains('late') ||
        title.contains('closing') ||
        title.contains('overdue')) {
      return _AlertKind.late;
    }
    if (title.contains('missing') || title.contains('report')) {
      return _AlertKind.missing;
    }
    return _AlertKind.general;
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
        backgroundColor: context.customColors.scaffoldBackground,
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
                  _buildNotificationsSkeleton(context),
              getNotificationsError: (message) => Center(child: Text(message)),
              getNotificationsSuccess: (notifications) {
                final visible = _unreadOnly
                    ? notifications.where((n) => n.readAt == null).toList()
                    : notifications;
                final counts = {
                  for (final kind in _AlertKind.values)
                    kind: notifications.where((n) => _kindOf(n) == kind).length,
                };
                return ResponsiveScaffoldBody(
                  child: ListView(
                    controller: _paginationController.scrollController,
                    padding: EdgeInsets.all(16.r),
                    children: [
                      Text(
                        context.tr.priority_alerts_center,
                        style: TextStyle(
                          fontSize: 20.sp,
                          fontWeight: FontWeight.w800,
                          color: context.customColors.textPrimary,
                        ),
                      ),
                      hGap4,
                      Text(
                        context.tr.priority_alerts_desc,
                        style: TextStyle(
                          fontSize: 12.sp,
                          color: context.customColors.textSecondary,
                        ),
                      ),
                      hGap16,
                      GridView.count(
                        crossAxisCount: 2,
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        crossAxisSpacing: 12.w,
                        mainAxisSpacing: 12.h,
                        childAspectRatio: 2.4,
                        children: [
                          _statTile(
                            context,
                            context.tr.emergency_sos,
                            counts[_AlertKind.sos]!,
                            context.customColors.dangerStrong,
                            Icons.warning_amber_rounded,
                          ),
                          _statTile(
                            context,
                            context.tr.urgent_visits,
                            counts[_AlertKind.urgent]!,
                            context.customColors.danger,
                            Icons.medical_services_outlined,
                          ),
                          _statTile(
                            context,
                            context.tr.late_warnings,
                            counts[_AlertKind.late]!,
                            context.customColors.warning,
                            Icons.schedule,
                          ),
                          _statTile(
                            context,
                            context.tr.missing_reports,
                            counts[_AlertKind.missing]!,
                            context.customColors.warning,
                            Icons.description_outlined,
                          ),
                        ],
                      ),
                      hGap16,
                      if (visible.isEmpty)
                        Padding(
                          padding: EdgeInsets.symmetric(vertical: 60.h),
                          child: Column(
                            children: [
                              Icon(
                                Icons.notifications_off_outlined,
                                size: 56.sp,
                                color: context.customColors.hintDisabled,
                              ),
                              hGap12,
                              Text(
                                context.tr.no_notifications,
                                style: TextStyle(
                                  fontSize: 14.sp,
                                  color: context.customColors.textMuted,
                                ),
                              ),
                            ],
                          ),
                        )
                      else
                        ...visible.map((n) => _buildAlertCard(context, n)),
                      hGap40,
                    ],
                  ),
                );
              },
              orElse: () => const SizedBox.shrink(),
            );
          },
        ),
      ),
    );
  }

  Widget _buildNotificationsSkeleton(BuildContext context) {
    return ResponsiveScaffoldBody(
      child: ListView(
        padding: EdgeInsets.all(16.r),
        children: [
          AppSkeletonizer(
            enabled: true,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  context.tr.priority_alerts_center,
                  style: TextStyle(
                    fontSize: 20.sp,
                    fontWeight: FontWeight.w800,
                    color: context.customColors.textPrimary,
                  ),
                ),
                hGap4,
                Text(
                  context.tr.priority_alerts_desc,
                  style: TextStyle(
                    fontSize: 12.sp,
                    color: context.customColors.textSecondary,
                  ),
                ),
                hGap16,
                GridView.count(
                  crossAxisCount: 2,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  crossAxisSpacing: 12.w,
                  mainAxisSpacing: 12.h,
                  childAspectRatio: 2.4,
                  children: [
                    _statTile(
                      context,
                      context.tr.emergency_sos,
                      0,
                      context.customColors.dangerStrong,
                      Icons.warning_amber_rounded,
                    ),
                    _statTile(
                      context,
                      context.tr.urgent_visits,
                      0,
                      context.customColors.danger,
                      Icons.medical_services_outlined,
                    ),
                    _statTile(
                      context,
                      context.tr.late_warnings,
                      0,
                      context.customColors.warning,
                      Icons.schedule,
                    ),
                    _statTile(
                      context,
                      context.tr.missing_reports,
                      0,
                      context.customColors.warning,
                      Icons.description_outlined,
                    ),
                  ],
                ),
              ],
            ),
          ),
          hGap16,
          AppSkeletonCard(height: 100, margin: EdgeInsets.only(bottom: 12.h)),
          AppSkeletonCard(height: 100, margin: EdgeInsets.only(bottom: 12.h)),
          AppSkeletonCard(height: 100, margin: EdgeInsets.only(bottom: 12.h)),
        ],
      ),
    );
  }

  Widget _statTile(
    BuildContext context,
    String label,
    int count,
    Color color,
    IconData icon,
  ) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 10.h),
      decoration: BoxDecoration(
        color: context.customColors.surface,
        borderRadius: BorderRadius.circular(14.r),
        border: Border(
          left: BorderSide(color: color, width: 3.w),
        ),
        boxShadow: [
          BoxShadow(color: Colors.black.withValues(alpha: 0.02), blurRadius: 6),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label.toUpperCase(),
                  style: TextStyle(
                    fontSize: 9.sp,
                    fontWeight: FontWeight.w800,
                    color: context.customColors.textSecondary,
                  ),
                  maxLines: 2,
                ),
                Text(
                  count.toString().padLeft(2, '0'),
                  style: TextStyle(
                    fontSize: 20.sp,
                    fontWeight: FontWeight.w800,
                    color: context.customColors.textPrimary,
                  ),
                ),
              ],
            ),
          ),
          Icon(icon, color: color, size: 18),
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
        onPressed: () => Navigator.pop(context),
      ),
      title: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          IconButton(
            icon: Icon(
              _unreadOnly ? Icons.filter_alt : Icons.filter_alt_outlined,
              color: context.customColors.textPrimary,
              size: 20,
            ),
            onPressed: () => setState(() => _unreadOnly = !_unreadOnly),
            tooltip: context.tr.unread_only,
          ),
          Text(
            context.tr.unread_only,
            style: TextStyle(
              fontSize: 12.sp,
              color: context.customColors.textSecondary,
            ),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () =>
              context.read<NotificationsCubit>().markNotificationsAsRead(),
          child: Text(
            context.tr.mark_all_read,
            style: TextStyle(
              fontSize: 12.sp,
              fontWeight: FontWeight.w700,
              color: context.customColors.textPrimary,
            ),
          ),
        ),
        wGap8,
      ],
    );
  }

  Widget _buildAlertCard(BuildContext context, NotificationItem notification) {
    final kind = _kindOf(notification);
    final title =
        notification.title ??
        notification.data?.title ??
        context.tr.notification;
    final body = notification.body ?? notification.data?.body ?? '';
    final time = notification.createdAt != null
        ? DateTime.parse(
            notification.createdAt!,
          ).stringFormat(DateFormatType.timeAgo)
        : '';
    // "New Booking Assigned" system notifications carry booking_id instead
    // of visit_id for the same underlying visit - treat either as routable.
    final visitId = notification.data?.visitId ?? notification.data?.bookingId;
    final isUnread = notification.readAt == null;

    final (color, bg, label, buttonLabel) = switch (kind) {
      _AlertKind.sos => (
        context.customColors.dangerStrong,
        context.customColors.dangerBg,
        context.tr.emergency_sos,
        context.tr.dispatch_help,
      ),
      _AlertKind.urgent => (
        context.customColors.danger,
        context.customColors.surface,
        context.tr.urgent_visit_label,
        context.tr.accept_visit,
      ),
      _AlertKind.late => (
        context.customColors.warning,
        context.customColors.surface,
        context.tr.late_warning_label,
        context.tr.contact_provider,
      ),
      _AlertKind.missing => (
        context.customColors.warning,
        context.customColors.surface,
        context.tr.missing_report_label,
        context.tr.start_report,
      ),
      _AlertKind.general => (
        context.customColors.textSecondary,
        context.customColors.surface,
        context.tr.notification,
        '',
      ),
    };

    return Dismissible(
      key: Key(notification.id ?? UniqueKey().toString()),
      direction: DismissDirection.endToStart,
      background: Container(
        margin: EdgeInsets.only(bottom: 12.h),
        alignment: Alignment.centerRight,
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        decoration: BoxDecoration(
          color: context.customColors.danger,
          borderRadius: BorderRadius.circular(16.r),
        ),
        child: const Icon(Icons.delete_outline, color: Colors.white),
      ),
      onDismissed: (_) {
        if (notification.id != null) {
          context.read<NotificationsCubit>().deleteNotification(
            notification.id!,
          );
        }
      },
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(16.r),
          onTap: () => _onCardTap(context, notification, kind, visitId),
          child: Container(
            margin: EdgeInsets.only(bottom: 12.h),
            padding: EdgeInsets.all(16.r),
            decoration: BoxDecoration(
              color: bg,
              borderRadius: BorderRadius.circular(16.r),
              border: Border.all(
                color: kind == _AlertKind.sos
                    ? context.customColors.dangerBg
                    : context.customColors.border,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.02),
                  blurRadius: 8,
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    if (isUnread) ...[
                      Container(
                        width: 7.w,
                        height: 7.w,
                        decoration: BoxDecoration(
                          color: context.customColors.accentBlue,
                          shape: BoxShape.circle,
                        ),
                      ),
                      wGap5,
                    ],
                    Container(
                      padding: EdgeInsets.all(6.r),
                      decoration: BoxDecoration(
                        color: color,
                        borderRadius: BorderRadius.circular(20.r),
                      ),
                      child: Text(
                        label.toUpperCase(),
                        style: const TextStyle(
                          fontSize: 9,
                          fontWeight: FontWeight.w800,
                          color: Colors.white,
                        ),
                      ),
                    ),
                    const Spacer(),
                    Text(
                      time,
                      style: TextStyle(
                        fontSize: 11.sp,
                        color: context.customColors.textMuted,
                      ),
                    ),
                  ],
                ),
                hGap10,
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 15.sp,
                    fontWeight: FontWeight.w800,
                    color: context.customColors.textPrimary,
                  ),
                ),
                if (body.isNotEmpty) ...[
                  hGap4,
                  Text(
                    body,
                    style: TextStyle(
                      fontSize: 12.sp,
                      color: context.customColors.textSecondary,
                      height: 1.4,
                    ),
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
                if (buttonLabel.isNotEmpty) ...[
                  hGap12,
                  ElevatedButton(
                    onPressed: () => _handleAction(context, kind, visitId),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: kind == _AlertKind.sos
                          ? context.customColors.dangerStrong
                          : context.customColors.brandPrimary,
                      foregroundColor: Colors.white,
                      minimumSize: Size(double.infinity, 44.h),
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10.r),
                      ),
                    ),
                    child: Text(
                      buttonLabel,
                      style: TextStyle(
                        fontSize: 13.sp,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _onCardTap(
    BuildContext context,
    NotificationItem notification,
    _AlertKind kind,
    int? visitId,
  ) {
    if (notification.readAt == null && notification.id != null) {
      context.read<NotificationsCubit>().markOneAsRead(notification.id!);
    }
    _handleAction(context, kind, visitId);
  }

  void _handleAction(BuildContext context, _AlertKind kind, int? visitId) {
    switch (kind) {
      case _AlertKind.urgent:
      case _AlertKind.late:
        if (visitId != null) {
          context.pushNamed(visitTrackingPageRoute, arguments: visitId);
        }
      case _AlertKind.missing:
        if (visitId != null) {
          context.pushNamed(vitalSignsEntryPageRoute, arguments: visitId);
        }
      case _AlertKind.sos:
        break;
      case _AlertKind.general:
        // Covers e.g. "New Booking Assigned" system notifications, which
        // carry a booking_id (merged into visitId by the caller) but don't
        // get their own _AlertKind - route the same as an urgent visit.
        if (visitId != null) {
          context.pushNamed(visitTrackingPageRoute, arguments: visitId);
        }
    }
  }
}
