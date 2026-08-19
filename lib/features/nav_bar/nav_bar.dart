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

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });

    // Refresh user data when profile tab is selected (index 4)
    if (index == 4) {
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
                        BlocProvider(
                          create: (context) => di<DoctorHomeCubit>(),
                        ),
                        BlocProvider(
                          create: (context) => di<AssignmentsCubit>()
                            ..getAvailableAssignments()
                            ..getActiveAssignment(),
                        ),
                        BlocProvider(
                          create: (context) =>
                              di<NotificationsCubit>()..getNotifications(),
                        ),
                        BlocProvider(
                          create: (context) =>
                              di<RecentActivityCubit>()..getRecentActivity(),
                        ),
                        BlocProvider(
                          create: (context) => di<HomeExtrasCubit>(),
                        ),
                      ],
                      child: const HomeDoctorView(),
                    ),
                    BlocProvider(
                      create: (context) => di<ScheduleCubit>(),
                      child: const ScheduleView(),
                    ),
                    BlocProvider(
                      create: (context) => di<ChatCubit>(),
                      child: const ChatListView(),
                    ),
                    BlocProvider(
                      create: (context) => di<DoctorPatientsCubit>(),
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
