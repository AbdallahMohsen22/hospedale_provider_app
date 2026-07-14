import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hospedale_provider_app/core/core.dart';
import 'package:hospedale_provider_app/features/main_patient/bookings/data/models/booking_model.dart';
import 'package:hospedale_provider_app/features/main_patient/bookings/logic/bookings_cubit.dart';
import 'package:hospedale_provider_app/features/main_patient/bookings/logic/bookings_state.dart';
import 'package:intl/intl.dart';

class AppointmentsHistoryView extends StatefulWidget {
  const AppointmentsHistoryView({super.key});

  @override
  State<AppointmentsHistoryView> createState() =>
      _AppointmentsHistoryViewState();
}

class _AppointmentsHistoryViewState extends State<AppointmentsHistoryView>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    context.read<BookingsCubit>().getBookingHistory();
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        backgroundColor: const Color(0xFFF8FAFC),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.primaryColor),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          context.tr.appointments_history,
          style: TextStyle(
            fontSize: 18.sp,
            fontWeight: FontWeight.w800,
            color: AppColors.primaryColor,
          ),
        ),
        centerTitle: true,
      ),
      body: BlocBuilder<BookingsCubit, BookingsState>(
        builder: (context, state) {
          return state.maybeWhen(
            getBookingHistoryLoading: () =>
                const Center(child: CircularProgressIndicator()),
            getBookingHistoryError: (message) => Center(child: Text(message)),
            getBookingHistorySuccess: (bookings) => Column(
              children: [
                //_buildSearchBar(),
                _buildTabBar(),
                Expanded(
                  child: TabBarView(
                    controller: _tabController,
                    children: [
                      _buildBookingList(
                        bookings
                            .where(
                              (b) =>
                                  b.status == 'requested' ||
                                  b.status == 'confirmed' ||
                                  b.status == 'in_route' ||
                                  b.status == 'in_treatment',
                            )
                            .toList(),
                        context.tr.upcoming_visits,
                      ),
                      _buildBookingList(
                        bookings
                            .where(
                              (b) =>
                                  b.status == 'completed' ||
                                  b.status == 'cancelled',
                            )
                            .toList(),
                        context.tr.past_appointments,
                      ),
                    ],
                  ),
                ),
              ],
            ),
            orElse: () => const SizedBox.shrink(),
          );
        },
      ),
    );
  }

  Widget _buildSearchBar() {
    return Padding(
      padding: EdgeInsets.all(24.w),
      child: Container(
        height: 52.h,
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        decoration: BoxDecoration(
          color: const Color(0xFFF1F5F9),
          borderRadius: BorderRadius.circular(12.r),
        ),
        child: Row(
          children: [
            const Icon(Icons.search, color: Color(0xFF94A3B8)),
            wGap12,
            Expanded(
              child: TextField(
                decoration: InputDecoration(
                  hintText: "Search appointments, doctors...",
                  hintStyle: TextStyle(
                    color: const Color(0xFF94A3B8),
                    fontSize: 14.sp,
                  ),
                  border: InputBorder.none,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTabBar() {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 24.w),
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: Color(0xFFE2E8F0))),
      ),
      child: TabBar(
        controller: _tabController,
        labelColor: AppColors.primaryColor,
        unselectedLabelColor: const Color(0xFF94A3B8),
        indicatorColor: AppColors.primaryColor,
        indicatorWeight: 3,
        labelStyle: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w700),
        unselectedLabelStyle: TextStyle(
          fontSize: 14.sp,
          fontWeight: FontWeight.w600,
        ),
        tabs: [
          Tab(text: context.tr.upcoming),
          Tab(text: context.tr.past),
        ],
      ),
    );
  }

  Widget _buildBookingList(List<BookingModel> bookings, String title) {
    if (bookings.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.calendar_today_outlined,
              size: 48.sp,
              color: const Color(0xFFCBD5E1),
            ),
            hGap16,
            Text(
              context.tr.no_appointments,
              style: TextStyle(
                fontSize: 14.sp,
                fontWeight: FontWeight.w600,
                color: const Color(0xFF64748B),
              ),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      padding: EdgeInsets.all(16.w),
      itemCount: bookings.length + 1,
      itemBuilder: (context, index) {
        if (index == 0) {
          return Padding(
            padding: EdgeInsets.only(bottom: 24.h),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 18.sp,
                    fontWeight: FontWeight.w800,
                    color: AppColors.primaryColor,
                  ),
                ),
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 10.w,
                    vertical: 4.h,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFFE2E8F0),
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  child: Text(
                    "${bookings.length} ${title.contains("Upcoming") || title.contains(context.tr.upcoming) ? context.tr.scheduled_label : context.tr.completed_label}",
                    style: TextStyle(
                      fontSize: 10.sp,
                      fontWeight: FontWeight.w800,
                      color: const Color(0xFF64748B),
                    ),
                  ),
                ),
              ],
            ),
          );
        }
        final booking = bookings[index - 1];
        return Padding(
          padding: EdgeInsets.only(bottom: 16.h),
          child: _BookingHistoryCard(booking: booking),
        );
      },
    );
  }
}

class _BookingHistoryCard extends StatelessWidget {
  const _BookingHistoryCard({required this.booking});
  final BookingModel booking;

  @override
  Widget build(BuildContext context) {
    final scheduledDate = booking.scheduledAt != null
        ? DateTime.parse(booking.scheduledAt!)
        : null;
    final createdAt = booking.createdAt != null
        ? DateTime.parse(booking.createdAt!)
        : null;

    return InkWell(
      onTap: () => Navigator.pushNamed(
        context,
        oneBookingDetailsPageRoute,
        arguments: booking.id,
      ),
      child: Container(
        padding: EdgeInsets.all(16.r),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16.r),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.05),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 40.w,
                  height: 40.h,
                  decoration: BoxDecoration(
                    color: const Color(0xFFF1F5F9),
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  child: Icon(
                    _getServiceIcon(booking.service?.icon),
                    color: AppColors.primaryColor,
                  ),
                ),
                wGap16,
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        booking.service?.localizedName ?? context.tr.service_default,
                        style: TextStyle(
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w800,
                          color: AppColors.primaryColor,
                        ),
                      ),
                      Text(
                        booking.statusLabel ?? "",
                        style: TextStyle(
                          fontSize: 12.sp,
                          fontWeight: FontWeight.w600,
                          color: _getStatusColor(booking.statusColor),
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
                  decoration: BoxDecoration(
                    color: _getStatusColor(
                      booking.statusColor,
                    ).withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(6.r),
                  ),
                  child: Text(
                    booking.priority?.toUpperCase() ?? context.tr.normal_priority,
                    style: TextStyle(
                      fontSize: 9.sp,
                      fontWeight: FontWeight.w800,
                      color: _getStatusColor(booking.statusColor),
                    ),
                  ),
                ),
              ],
            ),
            hGap16,
            const Divider(color: Color(0xFFF1F5F9)),
            hGap16,
            _buildInfoRow(
              icon: Icons.edit_calendar_outlined,
              label: context.tr.booked_on,
              value: createdAt != null
                  ? DateFormat("dd MMM, yyyy - hh:mm a").format(createdAt)
                  : "N/A",
            ),
            hGap8,
            _buildInfoRow(
              icon: Icons.calendar_today_outlined,
              label: context.tr.scheduled_label,
              value: scheduledDate != null
                  ? DateFormat("dd MMM, yyyy - hh:mm a").format(scheduledDate)
                  : "N/A",
            ),
            hGap8,
            _buildInfoRow(
              icon: Icons.payments_outlined,
              label: context.tr.payment_label,
              value: booking.payment?.status == 'paid'
                  ? context.tr.paid.toUpperCase()
                  : context.tr.unpaid.toUpperCase(),
              valueColor: booking.payment?.status == 'paid'
                  ? const Color(0xFF10B981)
                  : const Color(0xFFEF4444),
            ),
            if (booking.assignedStaff != null) ...[
              hGap8,
              _buildInfoRow(
                icon: Icons.person_outline,
                label: context.tr.staff_label,
                value: booking.assignedStaff?.name ?? "N/A",
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow({
    required IconData icon,
    required String label,
    required String value,
    Color? valueColor,
  }) {
    return Row(
      children: [
        Icon(icon, size: 16.sp, color: const Color(0xFF64748B)),
        wGap8,
        Text(
          "$label: ",
          style: TextStyle(
            fontSize: 11.sp,
            color: const Color(0xFF64748B),
          ),
        ),
        Expanded(
          child: Text(
            value,
            style: TextStyle(
              fontSize: 11.sp,
              fontWeight: FontWeight.w600,
              color: valueColor ?? AppColors.primaryColor,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }

  Color _getStatusColor(String? colorName) {
    switch (colorName) {
      case 'yellow':
        return const Color(0xFFF59E0B);
      case 'green':
        return const Color(0xFF10B981);
      case 'red':
        return const Color(0xFFEF4444);
      case 'blue':
        return const Color(0xFF3B82F6);
      case 'violet':
        return const Color(0xFF8B5CF6);
      case 'orange':
        return const Color(0xFFF97316);
      default:
        return const Color(0xFF64748B);
    }
  }

  IconData _getServiceIcon(String? iconName) {
    switch (iconName) {
      case 'stethoscope':
        return Icons.medical_services_outlined;
      case 'settings_overscan':
        return Icons.settings_overscan;
      case 'dynamic_feed':
        return Icons.dynamic_feed;
      case 'medical_services':
        return Icons.medical_services;
      case 'vaccines':
        return Icons.vaccines;
      case 'biotech':
        return Icons.biotech;
      case 'accessibility':
        return Icons.accessibility;
      default:
        return Icons.calendar_today_outlined;
    }
  }
}
