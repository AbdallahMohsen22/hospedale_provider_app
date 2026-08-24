import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hospedale_provider_app/core/core.dart';
import 'package:hospedale_provider_app/features/main_doctor/schedule/data/models/add_slots_request_body.dart';
import 'package:hospedale_provider_app/features/main_doctor/schedule/data/models/schedule_response_model.dart';
import 'package:hospedale_provider_app/features/main_doctor/schedule/logic/schedule_cubit.dart';
import 'package:hospedale_provider_app/features/main_doctor/schedule/logic/schedule_state.dart';
import 'package:intl/intl.dart';
import 'package:skeletonizer/skeletonizer.dart';

class ScheduleView extends StatefulWidget {
  const ScheduleView({super.key});

  @override
  State<ScheduleView> createState() => _ScheduleViewState();
}

class _ScheduleViewState extends State<ScheduleView> {
  int _selectedDay = DateTime.now().day;
  final DateTime _currentMonth = DateTime.now();
  List<ScheduleData> _allSlots = [];

  @override
  void initState() {
    super.initState();
    context.read<ScheduleCubit>().getDoctorSchedule();
  }

  String _getDayOfWeek(int day) {
    final date = DateTime(_currentMonth.year, _currentMonth.month, day);
    return DateFormat('EEEE', 'en').format(date).toLowerCase();
  }

  List<ScheduleData> _getSlotsForDay(int day) {
    final dayOfWeek = _getDayOfWeek(day);
    return _allSlots.where((slot) => slot.dayOfWeek == dayOfWeek).toList();
  }

  List<int> _getHighlightedDays() {
    final highlighted = <int>[];
    final lastDay = DateTime(
      _currentMonth.year,
      _currentMonth.month + 1,
      0,
    ).day;
    for (var i = 1; i <= lastDay; i++) {
      final dayOfWeek = _getDayOfWeek(i);
      if (_allSlots.any((slot) => slot.dayOfWeek == dayOfWeek)) {
        highlighted.add(i);
      }
    }
    return highlighted;
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<ScheduleCubit, ScheduleState>(
      listener: (context, state) {
        state.maybeWhen(
          addSlotsSuccess: (response) {
            AppHelper.showToast(
              response.message ?? context.tr.slots_added_success,
            );
          },
          addSlotsError: (message) {
            AppHelper.showToast(message, isError: true);
          },
          deleteSlotSuccess: (message) {
            AppHelper.showToast(message);
          },
          deleteSlotError: (message) {
            AppHelper.showToast(message, isError: true);
          },
          orElse: () {},
        );
      },
      child: Scaffold(
        backgroundColor: context.customColors.scaffoldBackground,
        appBar: AppBar(
          backgroundColor: context.customColors.surface,
          elevation: 0,
          title: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                context.tr.monthly_overview,
                style: TextStyle(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w800,
                  color: context.customColors.textPrimary,
                ),
              ),
              Text(
                DateFormat('MMMM yyyy').format(_currentMonth),
                style: TextStyle(
                  fontSize: 12.sp,
                  color: context.customColors.textMuted,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          centerTitle: true,
          actions: [
            IconButton(
              icon: Icon(
                Icons.add_box_sharp,
                color: context.customColors.textPrimary,
              ),
              onPressed: () => _showAddSlotBottomSheet(context),
            ),
          ],
        ),
        body: BlocBuilder<ScheduleCubit, ScheduleState>(
          buildWhen: (previous, current) => current.maybeMap(
            getScheduleLoading: (_) => true,
            getScheduleSuccess: (_) => true,
            getScheduleError: (_) => true,
            orElse: () => false,
          ),
          builder: (context, state) {
            return state.maybeWhen(
              getScheduleLoading: _buildScheduleSkeleton,
              getScheduleError: (message) =>
                  Center(child: Text("Error: $message")),
              getScheduleSuccess: (schedule) {
                _allSlots = schedule;
                final selectedSlots = _getSlotsForDay(_selectedDay);
                final highlightedDays = _getHighlightedDays();

                return ResponsiveScaffoldBody(
                  child: SingleChildScrollView(
                    padding: EdgeInsets.all(16.w),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildCalendarCard(highlightedDays),
                        hGap16,
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Text(
                                DateFormat('EEEE, MMM d').format(
                                  DateTime(
                                    _currentMonth.year,
                                    _currentMonth.month,
                                    _selectedDay,
                                  ),
                                ),
                                style: TextStyle(
                                  fontSize: 16.sp,
                                  fontWeight: FontWeight.w800,
                                  color: context.customColors.textPrimary,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            wGap8,
                            InkWell(
                              onTap: () {},
                              child: Text(
                                "${selectedSlots.length} ${context.tr.slots_label_caps}",
                                style: TextStyle(
                                  fontSize: 12.sp,
                                  fontWeight: FontWeight.w700,
                                  color: context.customColors.accentBlue,
                                ),
                              ),
                            ),
                          ],
                        ),
                        hGap12,
                        if (selectedSlots.isEmpty)
                          Center(
                            child: Padding(
                              padding: EdgeInsets.symmetric(vertical: 40.h),
                              child: Column(
                                children: [
                                  Icon(
                                    Icons.calendar_today_outlined,
                                    size: 36.sp,
                                    color: context.customColors.hintDisabled,
                                  ),
                                  hGap12,
                                  Text(
                                    context.tr.no_slots_available,
                                    style: TextStyle(
                                      fontSize: 12.sp,
                                      color: context.customColors.textMuted,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          )
                        else
                          ...selectedSlots.map(
                            (slot) => Padding(
                              padding: EdgeInsets.only(bottom: 12.h),
                              child: _buildSlotItem(slot),
                            ),
                          ),
                        hGap100,
                      ],
                    ),
                  ),
                );
              },
              orElse: () => const SizedBox.shrink(),
            );
          },
        ),
        /*floatingActionButton: FloatingActionButton.extended(
          onPressed: () => _showAddSlotBottomSheet(context),
          backgroundColor: const Color(0xFF13354E),
          icon: const Icon(Icons.add, color: Colors.white),
          label: Text(
            "Add Slot",
            style: TextStyle(
              color: Colors.white,
              fontSize: 14.sp,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),*/
      ),
    );
  }

  Widget _buildScheduleSkeleton() {
    return AppSkeletonizer(
      enabled: true,
      child: ResponsiveScaffoldBody(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(16.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: EdgeInsets.all(20.r),
                decoration: BoxDecoration(
                  color: context.customColors.surface,
                  borderRadius: BorderRadius.circular(24.r),
                ),
                child: Bone(
                  width: double.infinity,
                  height: 220.h,
                  borderRadius: BorderRadius.circular(12.r),
                ),
              ),
              hGap16,
              const Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Bone.text(width: 130, fontSize: 16),
                  Bone.text(width: 60),
                ],
              ),
              hGap12,
              _skeletonSlotItem(),
              hGap12,
              _skeletonSlotItem(),
              hGap100,
            ],
          ),
        ),
      ),
    );
  }

  Widget _skeletonSlotItem() {
    return Container(
      padding: EdgeInsets.all(12.r),
      decoration: BoxDecoration(
        color: context.customColors.surface,
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Row(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Bone.text(width: 40),
              hGap4,
              const Bone.text(width: 30),
            ],
          ),
          wGap16,
          Container(
            width: 1,
            height: 30.h,
            color: context.customColors.borderStrong,
          ),
          wGap16,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Bone.text(width: 90, fontSize: 14),
                hGap4,
                const Bone.text(width: 60),
              ],
            ),
          ),
          Bone.circle(size: 24.r),
        ],
      ),
    );
  }

  Widget _buildCalendarCard(List<int> highlightedDays) {
    return Container(
      padding: EdgeInsets.all(20.r),
      decoration: BoxDecoration(
        color: context.customColors.surface,
        borderRadius: BorderRadius.circular(24.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.02),
            blurRadius: 10,
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            children:
                [
                      context.tr.mon_short,
                      context.tr.tue_short,
                      context.tr.wed_short,
                      context.tr.thu_short,
                      context.tr.fri_short,
                      context.tr.sat_short,
                      context.tr.sun_short,
                    ]
                    .map(
                      (d) => Expanded(
                        child: Center(
                          child: Text(
                            d,
                            style: TextStyle(
                              fontSize: 10.sp,
                              fontWeight: FontWeight.w800,
                              color: context.customColors.textMuted,
                            ),
                          ),
                        ),
                      ),
                    )
                    .toList(),
          ),
          hGap12,
          ..._generateCalendarRows(highlightedDays),
        ],
      ),
    );
  }

  List<Widget> _generateCalendarRows(List<int> highlightedDays) {
    final rows = <Widget>[];
    final firstDayOfMonth = DateTime(
      _currentMonth.year,
      _currentMonth.month,
    );
    final lastDayOfMonth = DateTime(
      _currentMonth.year,
      _currentMonth.month + 1,
      0,
    );

    // Adjust for Monday start (Dart's weekday is 1 for Monday)
    final firstWeekday = firstDayOfMonth.weekday; // 1 = Mon, 7 = Sun

    var currentWeek = List<int?>.filled(7, null);
    var dayCounter = 1;

    // Fill first week
    for (var i = firstWeekday - 1; i < 7; i++) {
      currentWeek[i] = dayCounter++;
    }
    rows.add(_buildCalendarRow(currentWeek, highlightedDays));

    // Fill subsequent weeks
    while (dayCounter <= lastDayOfMonth.day) {
      currentWeek = List.filled(7, null);
      for (var i = 0; i < 7 && dayCounter <= lastDayOfMonth.day; i++) {
        currentWeek[i] = dayCounter++;
      }
      rows.add(_buildCalendarRow(currentWeek, highlightedDays));
    }

    return rows;
  }

  Widget _buildCalendarRow(List<int?> days, List<int> highlight) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8.h),
      child: Row(
        children: days.map((day) {
          if (day == null) {
            return const Expanded(child: SizedBox.shrink());
          }
          final isSelected = day == _selectedDay;
          final hasSlots = highlight.contains(day);
          return Expanded(
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () => setState(() => _selectedDay = day),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 32.w,
                    height: 32.h,
                    decoration: BoxDecoration(
                      color: isSelected
                          ? context.customColors.brandPrimary
                          : Colors.transparent,
                      borderRadius: BorderRadius.circular(10.r),
                    ),
                    child: Center(
                      child: Text(
                        day.toString(),
                        style: TextStyle(
                          fontSize: 13.sp,
                          fontWeight: FontWeight.w800,
                          color: isSelected
                              ? context.customColors.onBrandPrimary
                              : context.customColors.textPrimary,
                        ),
                      ),
                    ),
                  ),
                  if (hasSlots)
                    Container(
                      width: 4.r,
                      height: 4.r,
                      decoration: BoxDecoration(
                        color: context.customColors.accentBlue,
                        shape: BoxShape.circle,
                      ),
                      margin: EdgeInsets.only(top: 4.h),
                    )
                  else
                    SizedBox(height: 8.h),
                ],
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildSlotItem(ScheduleData slot) {
    return Container(
      padding: EdgeInsets.all(12.r),
      decoration: BoxDecoration(
        color: context.customColors.surface,
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.02),
            blurRadius: 5,
          ),
        ],
      ),
      child: Row(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                slot.startTime?.substring(0, 5) ?? "",
                style: TextStyle(
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w800,
                  color: context.customColors.textPrimary,
                ),
              ),
              Text(
                context.tr.start_label_caps,
                style: TextStyle(
                  fontSize: 9.sp,
                  fontWeight: FontWeight.w800,
                  color: context.customColors.textMuted,
                ),
              ),
            ],
          ),
          wGap16,
          Container(
            width: 1,
            height: 30.h,
            color: context.customColors.borderStrong,
          ),
          wGap16,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "${slot.startTime?.substring(0, 5)} - ${slot.endTime?.substring(0, 5)}",
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w800,
                    color: context.customColors.textPrimary,
                  ),
                ),
                Text(
                  slot.status?.toUpperCase() ?? context.tr.available_caps,
                  style: TextStyle(
                    fontSize: 10.sp,
                    fontWeight: FontWeight.w700,
                    color: slot.status == "available"
                        ? context.customColors.success
                        : context.customColors.warning,
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            icon: Icon(
              Icons.delete_outline,
              color: context.customColors.danger,
            ),
            onPressed: () {
              if (slot.id != null) {
                context.read<ScheduleCubit>().deleteDoctorSlot(slot.id!);
              }
            },
          ),
        ],
      ),
    );
  }

  void _showAddSlotBottomSheet(BuildContext context) {
    final scheduleCubit = context.read<ScheduleCubit>();
    var selectedDay = "sunday";
    var startTime = const TimeOfDay(hour: 9, minute: 0);
    var endTime = const TimeOfDay(hour: 13, minute: 0);

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
      ),
      builder: (context) {
        return BlocProvider.value(
          value: scheduleCubit,
          child: StatefulBuilder(
            builder: (context, setModalState) {
              return Padding(
                padding: EdgeInsets.only(
                  bottom: MediaQuery.of(context).viewInsets.bottom,
                  left: 20.w,
                  right: 20.w,
                  top: 20.h,
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      context.tr.add_new_slot,
                      style: TextStyle(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.bold,
                        color: context.customColors.textPrimary,
                      ),
                    ),
                    hGap16,
                    Text(
                      context.tr.day_of_week,
                      style: TextStyle(
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    DropdownButton<String>(
                      isExpanded: true,
                      value: selectedDay,
                      items:
                          [
                            "sunday",
                            "monday",
                            "tuesday",
                            "wednesday",
                            "thursday",
                            "friday",
                            "saturday",
                          ].map((day) {
                            return DropdownMenuItem(
                              value: day,
                              child: Text(day.toUpperCase()),
                            );
                          }).toList(),
                      onChanged: (val) {
                        if (val != null) setModalState(() => selectedDay = val);
                      },
                    ),
                    hGap16,
                    Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                context.tr.start_time,
                                style: TextStyle(
                                  fontSize: 12.sp,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              TextButton(
                                onPressed: () async {
                                  final picked = await showTimePicker(
                                    context: context,
                                    initialTime: startTime,
                                  );
                                  if (picked != null) {
                                    setModalState(() => startTime = picked);
                                  }
                                },
                                child: Text(startTime.format(context)),
                              ),
                            ],
                          ),
                        ),
                        wGap16,
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                context.tr.end_time,
                                style: TextStyle(
                                  fontSize: 12.sp,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              TextButton(
                                onPressed: () async {
                                  final picked = await showTimePicker(
                                    context: context,
                                    initialTime: endTime,
                                  );
                                  if (picked != null) {
                                    setModalState(() => endTime = picked);
                                  }
                                },
                                child: Text(endTime.format(context)),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    hGap16,
                    CustomButton(
                      label: context.tr.save_slot,
                      textStyle: const TextStyle(color: Colors.white),

                      foregroundColor: Colors.white,
                      onPressed: () {
                        final cubit = context.read<ScheduleCubit>();
                        final req = AddSlotsRequestBody(
                          slots: [
                            SlotItem(
                              dayOfWeek: selectedDay,
                              startTime:
                                  "${startTime.hour.toString().padLeft(2, '0')}:${startTime.minute.toString().padLeft(2, '0')}",
                              endTime:
                                  "${endTime.hour.toString().padLeft(2, '0')}:${endTime.minute.toString().padLeft(2, '0')}",
                            ),
                          ],
                        );
                        cubit.addDoctorSlots(req);
                        Navigator.pop(context);
                      },
                    ),
                    hGap16,
                  ],
                ),
              );
            },
          ),
        );
      },
    );
  }
}
