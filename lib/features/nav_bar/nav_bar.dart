import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hospedale_provider_app/core/core.dart';
import 'package:hospedale_provider_app/core/dependency_injection/injector.dart';
import 'package:hospedale_provider_app/core/shared/cubits/user_cubit/user_cubit.dart';
import 'package:hospedale_provider_app/core/shared/cubits/user_cubit/user_state.dart';
import 'package:hospedale_provider_app/features/main_doctor/home/logic/assignments_cubit.dart';
import 'package:hospedale_provider_app/features/main_doctor/home/logic/doctor_home_cubit.dart';
import 'package:hospedale_provider_app/features/main_doctor/home/logic/home_extras_cubit.dart';
import 'package:hospedale_provider_app/features/main_doctor/home/logic/recent_activity_cubit.dart';
import 'package:hospedale_provider_app/features/main_doctor/home/ui/views/home_doctor_view.dart';
import 'package:hospedale_provider_app/features/notifications/logic/notifications_cubit.dart';
import 'package:hospedale_provider_app/features/main_doctor/patients/logic/doctor_patients_cubit.dart';
import 'package:hospedale_provider_app/features/main_doctor/patients/ui/views/patients_view.dart';
import 'package:hospedale_provider_app/features/main_doctor/profile/logic/doctor_profile_cubit.dart';
import 'package:hospedale_provider_app/features/main_doctor/profile/ui/views/profile_doctor_view.dart';
import 'package:hospedale_provider_app/features/main_doctor/schedule/logic/schedule_cubit.dart';
import 'package:hospedale_provider_app/features/main_doctor/schedule/ui/views/schedule_view.dart';
import 'package:hospedale_provider_app/features/chat/logic/chat_cubit.dart';
import 'package:hospedale_provider_app/features/chat/ui/views/chat_list_view.dart';
import 'package:hospedale_provider_app/generated/assets.dart';
import 'package:hospedale_provider_app/generated/l10n.dart';

class NavBar extends StatefulWidget {
  const NavBar({super.key});

  @override
  State<NavBar> createState() => _NavBarState();
}

class _NavBarState extends State<NavBar> {
  int _selectedIndex = 0;

  // Owned here (rather than by a BlocProvider's `create:` inside
  // IndexedStack) so _onItemTapped can refresh each one directly - every
  // tab view is built once at NavBar mount time and kept alive by
  // IndexedStack, so a view's own initState() fetch only fires that one
  // time and never again on later tab visits.
  final DoctorHomeCubit _doctorHomeCubit = di<DoctorHomeCubit>();
  final AssignmentsCubit _assignmentsCubit = di<AssignmentsCubit>();
  final NotificationsCubit _notificationsCubit = di<NotificationsCubit>();
  final RecentActivityCubit _recentActivityCubit = di<RecentActivityCubit>();
  final HomeExtrasCubit _homeExtrasCubit = di<HomeExtrasCubit>();
  final ScheduleCubit _scheduleCubit = di<ScheduleCubit>();
  final DoctorPatientsCubit _doctorPatientsCubit = di<DoctorPatientsCubit>();
  final ChatCubit _chatCubit = di<ChatCubit>();

  @override
  void initState() {
    super.initState();
    // Matches the eager loads the old per-tab BlocProvider `create:`
    // cascades used to do at NavBar's first build.
    _assignmentsCubit
      ..getAvailableAssignments()
      ..getActiveAssignment();
    _notificationsCubit.getNotifications();
    _recentActivityCubit.getRecentActivity();
  }

  @override
  void dispose() {
    _doctorHomeCubit.close();
    _assignmentsCubit.close();
    _notificationsCubit.close();
    _recentActivityCubit.close();
    _homeExtrasCubit.close();
    _scheduleCubit.close();
    _doctorPatientsCubit.close();
    _chatCubit.close();
    super.dispose();
  }

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });

    switch (index) {
      case 0:
        _doctorHomeCubit.getDoctorHomeData();
        _assignmentsCubit
          ..getAvailableAssignments()
          ..getActiveAssignment();
        _homeExtrasCubit.loadAll();
      case 1:
        _scheduleCubit.getDoctorSchedule();
      case 2:
        _chatCubit.getChats();
      case 3:
        _doctorPatientsCubit.getDoctorPatients();
      case 4:
        // Refresh user data when profile tab is selected
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (mounted) {
            try {
              context.read<UserCubit>().loadUser();
            } catch (e) {
              // Silently handle errors
            }
          }
        });
    }
  }

  @override
  Widget build(BuildContext context) {
    final tr = S.of(context);
    return BlocBuilder<UserCubit, UserState>(
      builder: (context, state) {
        return state.maybeWhen(
          loading: () => Scaffold(
            body: Center(
              child: CircularProgressIndicator(
                color: context.customColors.brandPrimary,
              ),
            ),
          ),
          orElse: () {
            return PopScope(
              canPop: false,
              onPopInvokedWithResult: (shouldClose, value) async {
                shouldClose =
                    await showDialog<bool>(
                      context: context,
                      builder: (context) => DefaultAlertDialog(
                        title: tr.areYouSureYouWantToCloseTheApp,
                        btn1: tr.yes,
                        btn2: tr.no,
                        onPressed1: () {
                          context.pop();
                          SystemNavigator.pop();
                        },
                        onPressed2: () => context.pop(),
                      ),
                    ) ??
                    false;
              },
              child: Scaffold(
                extendBody: true,
                body: IndexedStack(
                  index: _selectedIndex,
                  children: [
                    MultiBlocProvider(
                      providers: [
                        BlocProvider.value(value: _doctorHomeCubit),
                        BlocProvider.value(value: _assignmentsCubit),
                        BlocProvider.value(value: _notificationsCubit),
                        BlocProvider.value(value: _recentActivityCubit),
                        BlocProvider.value(value: _homeExtrasCubit),
                      ],
                      child: const HomeDoctorView(),
                    ),
                    BlocProvider.value(
                      value: _scheduleCubit,
                      child: const ScheduleView(),
                    ),
                    BlocProvider.value(
                      value: _chatCubit,
                      child: const ChatListView(),
                    ),
                    BlocProvider.value(
                      value: _doctorPatientsCubit,
                      child: const PatientsView(),
                    ),
                    BlocProvider(
                      create: (context) => di<DoctorProfileCubit>(),
                      child: const ProfileDoctorView(),
                    ),
                  ],
                ),
                bottomNavigationBar: Container(
                  decoration: BoxDecoration(
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.05),
                        blurRadius: 10,
                        offset: const Offset(0, -5),
                      ),
                    ],
                  ),
                  child: BottomAppBar(
                    height: 60.h,
                    color: context.customColors.surface,
                    padding: EdgeInsets.symmetric(
                      horizontal: 16.w,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        _NavBarItem(
                          icon: _selectedIndex == 0
                              ? Assets.svgsActiveHome
                              : Assets.svgsInactiveHome,
                          label: context.tr.home,
                          isSelected: _selectedIndex == 0,
                          onTap: () => _onItemTapped(0),
                        ),
                        _NavBarItem(
                          icon: Assets.svgsInActiveSchedule,
                          label: context.tr.schedule,
                          isSelected: _selectedIndex == 1,
                          onTap: () => _onItemTapped(1),
                        ),
                        _NavBarItem(
                          icon: Assets.svgsMessage,
                          label: context.tr.chat,
                          isSelected: _selectedIndex == 2,
                          onTap: () => _onItemTapped(2),
                        ),
                        _NavBarItem(
                          icon: Assets.svgsInActivePatients,
                          label: context.tr.patients,
                          isSelected: _selectedIndex == 3,
                          onTap: () => _onItemTapped(3),
                        ),
                        _NavBarItem(
                          icon: Assets.svgsInActiveProfile,
                          label: context.tr.profile,
                          isSelected: _selectedIndex == 4,
                          onTap: () => _onItemTapped(4),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }
}

class _NavBarItem extends StatelessWidget {
  const _NavBarItem({
    required this.icon,
    required this.label,
    required this.isSelected,
    required this.onTap,
  });
  final String icon;
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SvgPicture.asset(
            icon,
            width: 18.w,
            height: 18.h,
            colorFilter: ColorFilter.mode(
              isSelected
                  ? context.customColors.brandPrimary
                  : context.customColors.textMuted,
              BlendMode.srcIn,
            ),
          ),
          SizedBox(height: 2.h),
          Text(
            label,
            style: TextStyle(
              fontSize: 10.sp,
              fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
              color: isSelected
                  ? context.customColors.brandPrimary
                  : context.customColors.textMuted,
              fontFamily: 'Inter',
            ),
          ),
        ],
      ),
    );
  }
}
