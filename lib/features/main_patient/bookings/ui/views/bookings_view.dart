import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hospedale_provider_app/core/core.dart';
import 'package:hospedale_provider_app/features/main_patient/bookings/data/models/booking_model.dart';
import 'package:hospedale_provider_app/features/main_patient/bookings/logic/bookings_cubit.dart';
import 'package:hospedale_provider_app/features/main_patient/bookings/logic/bookings_state.dart';
import 'package:intl/intl.dart';

class BookingsView extends StatefulWidget {
  const BookingsView({super.key});

  @override
  State<BookingsView> createState() => _BookingsViewState();
}

class _BookingsViewState extends State<BookingsView>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _tabController.addListener(_onTabChanged);
    context.read<BookingsCubit>().getBookings("active");
  }

  void _onTabChanged() {
    if (_tabController.indexIsChanging) {
      final type = _tabController.index == 0 ? "active" : "past";
      context.read<BookingsCubit>().getBookings(type);
    }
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
        backgroundColor: Colors.white,
        centerTitle: true,
        elevation: 0,
        automaticallyImplyLeading: false,
        title: Text(
          context.tr.my_bookings,
          style: TextStyle(
            fontSize: 18.sp,
            fontWeight: FontWeight.w700,
            color: AppColors.primaryColor,
          ),
        ),
        /*actions: [
          IconButton(
            icon: const Icon(Icons.search, color: Color(0xFF13354E)),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.calendar_today_outlined, color: Color(0xFF13354E)),
            onPressed: () {},
          ),
          wGap8,
        ],*/
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(color: const Color(0xFFE2E8F0), height: 1),
        ),
      ),
      body: NestedScrollView(
        headerSliverBuilder: (context, innerBoxIsScrolled) {
          return [
            SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 15.h),
                child: Container(
                  padding: EdgeInsets.all(4.r),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF1F5F9),
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  child: TabBar(
                    controller: _tabController,
                    dividerColor: Colors.transparent,
                    indicatorColor: Colors.transparent,
                    labelColor: Colors.white,
                    unselectedLabelColor: const Color(0xFF64748B),
                    indicator: BoxDecoration(
                      color: AppColors.primaryColor,
                      borderRadius: BorderRadius.circular(10.r),
                    ),
                    indicatorSize: TabBarIndicatorSize.tab,
                    labelStyle: TextStyle(
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w600,
                      fontFamily: 'Inter',
                    ),
                    tabs: [
                      Tab(text: context.tr.active_bookings),
                      Tab(text: context.tr.past_bookings),
                    ],
                  ),
                ),
              ),
            ),
          ];
        },
        body: BlocBuilder<BookingsCubit, BookingsState>(
          builder: (context, state) {
            return state.maybeWhen(
              getBookingsLoading: () =>
                  const Center(child: CircularProgressIndicator()),
              getBookingsError: (message) => Center(child: Text(message)),
              getBookingsSuccess: (bookings) {
                return TabBarView(
                  controller: _tabController,
                  children: [
                    _buildBookingsList(bookings),
                    _buildBookingsList(bookings),
                  ],
                );
              },
              orElse: () => const SizedBox.shrink(),
            );
          },
        ),
      ),
    );
  }

  Widget _buildBookingsList(List<BookingModel> bookings) {
    if (bookings.isEmpty) {
      return Center(child: Text(context.tr.no_bookings_found));
    }
    return ListView.separated(
      padding: EdgeInsets.all(16.w),
      itemCount: bookings.length,
      separatorBuilder: (context, index) => hGap16,
      itemBuilder: (context, index) => _BookingCard(
        booking: bookings[index],
        tabController: _tabController,
      ),
    );
  }
}

class _BookingCard extends StatelessWidget {
  const _BookingCard({required this.booking, required this.tabController});
  final BookingModel booking;
  final TabController tabController;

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
      ).then((_) {
        if (context.mounted) {
          final type = tabController.index == 0 ? "active" : "past";
          context.read<BookingsCubit>().getBookings(type);
        }
      }),
      child: Container(
        padding: EdgeInsets.all(12.r),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16.r),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.04),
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
                wGap12,
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        booking.service?.localizedName ?? context.tr.service_label,
                        style: TextStyle(
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w700,
                          color: AppColors.primaryColor,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      Text(
                        booking.statusLabel ?? "",
                        style: TextStyle(
                          fontSize: 11.sp,
                          color: _getStatusColor(booking.statusColor),
                          fontWeight: FontWeight.w600,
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
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                  child: Text(
                    booking.priority ?? context.tr.normal_priority,
                    style: TextStyle(
                      fontSize: 9.sp,
                      fontWeight: FontWeight.w700,
                      color: _getStatusColor(booking.statusColor),
                    ),
                  ),
                ),
              ],
            ),
            hGap12,
            const Divider(height: 1),
            hGap12,
            _buildInfoRow(
              icon: Icons.edit_calendar_outlined,
              label: context.tr.created_at_label,
              value: createdAt != null
                  ? DateFormat("dd MMM, yyyy - hh:mm a").format(createdAt)
                  : context.tr.na_value,
            ),
            hGap8,
            _buildInfoRow(
              icon: Icons.calendar_today_outlined,
              label: context.tr.scheduled_label,
              value: scheduledDate != null
                  ? DateFormat("dd MMM, yyyy - hh:mm a").format(scheduledDate)
                  : context.tr.na_value,
            ),
            hGap8,
            _buildInfoRow(
              icon: Icons.payments_outlined,
              label: context.tr.payment_label,
              value: booking.payment?.status?.toUpperCase() ?? context.tr.unpaid_status,
              valueColor: booking.payment?.status == 'paid'
                  ? const Color(0xFF10B981)
                  : const Color(0xFFEF4444),
            ),
            if (booking.assignedStaff != null) ...[
              hGap8,
              _buildInfoRow(
                icon: Icons.person_outline,
                label: context.tr.doctor,
                value: booking.assignedStaff?.name ?? context.tr.na_value,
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
      default:
        return const Color(0xFF64748B);
    }
  }

  IconData _getServiceIcon(String? iconName) {
    switch (iconName) {
      case 'settings_overscan':
        return Icons.settings_overscan;
      case 'medical_services':
        return Icons.medical_services;
      default:
        return Icons.medical_services_outlined;
    }
  }
}
