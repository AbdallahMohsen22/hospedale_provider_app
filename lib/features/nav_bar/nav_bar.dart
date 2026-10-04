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
import 'package:hospedale_provider_app/features/main_nurse/account/logic/nurse_profile_cubit.dart';
import 'package:hospedale_provider_app/features/main_nurse/account/ui/views/nurse_profile_view.dart';
import 'package:hospedale_provider_app/features/main_nurse/clinical/logic/nurse_journal_cubit.dart';
import 'package:hospedale_provider_app/features/main_nurse/clinical/ui/views/clinical_view.dart';
import 'package:hospedale_provider_app/features/main_nurse/routes/ui/views/nurse_routes_view.dart';
import 'package:hospedale_provider_app/features/main_nurse/visits/logic/nurse_visits_cubit.dart';
import 'package:hospedale_provider_app/features/main_nurse/visits/ui/views/waiting_patients_view.dart';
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
  bool _isNurse = false;
  bool _cubitsInitialized = false;

  // Owned here (rather than by a BlocProvider's `create:` inside
  // IndexedStack) so _onItemTapped can refresh each one directly - every
  // tab view is built once at NavBar mount time and kept alive by
  // IndexedStack, so a view's own initState() fetch only fires that one
  // time and never again on later tab visits.
  //
  // Nullable because doctor and nurse roles only ever use one set of tabs
  // each - lazily created once the role is known (see _initCubits) instead
  // of eagerly creating (and fetching for) both roles' cubits every session.
  DoctorHomeCubit? _doctorHomeCubit;
  AssignmentsCubit? _assignmentsCubit; // doctor-only
  NotificationsCubit? _notificationsCubit;
  RecentActivityCubit? _recentActivityCubit;
  HomeExtrasCubit? _homeExtrasCubit;
  ScheduleCubit? _scheduleCubit; // doctor-only
  DoctorPatientsCubit? _doctorPatientsCubit;
  ChatCubit? _chatCubit;

  // Nurse-only - real `nurse/*` endpoints (see the Postman collection's
  // "Nurse / ..." folders), not the doctor cubits above.
  //
  // NOTE: the nurse's Dashboard tab (index 0) now reuses HomeDoctorView
  // instead of NurseDashboardView (per request), so it reuses the *doctor*
  // cubits declared above (_doctorHomeCubit, _assignmentsCubit,
  // _homeExtrasCubit, _recentActivityCubit) rather than a nurse-specific
  // dashboard cubit - see _initCubits/_buildTabs below. NurseDashboardCubit
  // is no longer wired here at all.
  NurseVisitsCubit? _nurseVisitsCubit; // shared: Routes tab + Visits tab
  NurseProfileCubit? _nurseProfileCubit;
  NurseJournalCubit? _nurseJournalCubit;

  void _initCubits(bool isNurse) {
    _isNurse = isNurse;
    // Both roles show a notifications bell off the same role-agnostic
    // endpoint.
    _notificationsCubit = di<NotificationsCubit>()..getNotifications();

    if (isNurse) {
      // Dashboard tab (index 0) now shows HomeDoctorView, so it needs the
      // same doctor cubits the doctor role's own Home tab uses below -
      // NurseDashboardCubit is intentionally no longer created here.
      //
      // IMPORTANT / unverified: this makes the nurse app call
      // /doctor/active-case, /doctor/wellness, /doctor/ai-insights,
      // /available-assignments, /active-assignment, /doctor/recent-activity,
      // and PUT /doctor/status with a *nurse's* auth token. Unlike the
      // confirmed role-agnostic "Shared Provider Routes" (e.g.
      // visitTrackingPageRoute) nurses already use elsewhere, these specific
      // `/doctor/...`-prefixed endpoints have not been confirmed to
      // authorize a nurse token - verify against a real nurse login before
      // shipping; if the backend rejects them, HomeDoctorView's sections fed
      // by these cubits will show their existing error/empty states rather
      // than crash, but the Dashboard tab would be functionally broken for
      // nurses until the backend is confirmed or adjusted.
      _assignmentsCubit = di<AssignmentsCubit>()
        ..getAvailableAssignments()
        ..getActiveAssignment();
      _doctorHomeCubit = di<DoctorHomeCubit>();
      _recentActivityCubit = di<RecentActivityCubit>()..getRecentActivity();
      _homeExtrasCubit = di<HomeExtrasCubit>();

      _nurseVisitsCubit = di<NurseVisitsCubit>()..getVisits();
      _nurseProfileCubit = di<NurseProfileCubit>()..getProfile();
      _nurseJournalCubit = di<NurseJournalCubit>();
    } else {
      _assignmentsCubit = di<AssignmentsCubit>()
        ..getAvailableAssignments()
        ..getActiveAssignment();
      _doctorHomeCubit = di<DoctorHomeCubit>();
      _recentActivityCubit = di<RecentActivityCubit>()..getRecentActivity();
      _homeExtrasCubit = di<HomeExtrasCubit>();
      _doctorPatientsCubit = di<DoctorPatientsCubit>();
      _chatCubit = di<ChatCubit>();
      _scheduleCubit = di<ScheduleCubit>();
    }
  }

  @override
  void dispose() {
    _doctorHomeCubit?.close();
    _assignmentsCubit?.close();
    _notificationsCubit?.close();
    _recentActivityCubit?.close();
    _homeExtrasCubit?.close();
    _scheduleCubit?.close();
    _doctorPatientsCubit?.close();
    _chatCubit?.close();
    _nurseVisitsCubit?.close();
    _nurseProfileCubit?.close();
    _nurseJournalCubit?.close();
    super.dispose();
  }

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });

    if (_isNurse) {
      switch (index) {
        case 0:
          // Dashboard tab now shows HomeDoctorView - refresh the same
          // doctor cubits it reads, mirroring the doctor role's own case 0
          // below.
          _doctorHomeCubit?.getDoctorHomeData();
          _assignmentsCubit
            ?..getAvailableAssignments()
            ..getActiveAssignment();
          _homeExtrasCubit?.loadAll();
        case 1:
        case 2:
          _nurseVisitsCubit?.getVisits();
        case 3:
          // Clinical tab searches on-demand from within the screen.
          break;
        case 4:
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
      return;
    }

    switch (index) {
      case 0:
        _doctorHomeCubit?.getDoctorHomeData();
        _assignmentsCubit
          ?..getAvailableAssignments()
          ..getActiveAssignment();
        _homeExtrasCubit?.loadAll();
      case 1:
        _scheduleCubit?.getDoctorSchedule();
      case 2:
        _chatCubit?.getChats();
      case 3:
        _doctorPatientsCubit?.getDoctorPatients();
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

  List<Widget> _buildTabs() {
    if (_isNurse) {
      return [
        // Dashboard tab: shows HomeDoctorView instead of NurseDashboardView
        // (per request) - provides the same doctor cubits the doctor
        // role's own Home tab provides below, since HomeDoctorView reads
        // them via context.read/BlocBuilder regardless of which role is
        // viewing it. See the NOTE in _initCubits about the `/doctor/...`
        // endpoints this pulls in for a nurse session.
        MultiBlocProvider(
          providers: [
            BlocProvider.value(value: _doctorHomeCubit!),
            BlocProvider.value(value: _assignmentsCubit!),
            BlocProvider.value(value: _notificationsCubit!),
            BlocProvider.value(value: _recentActivityCubit!),
            BlocProvider.value(value: _homeExtrasCubit!),
          ],
          child: const HomeDoctorView(),
        ),
        BlocProvider.value(
          value: _nurseVisitsCubit!,
          child: const NurseRoutesView(),
        ),
        BlocProvider.value(
          value: _nurseVisitsCubit!,
          child: const WaitingPatientsView(),
        ),
        BlocProvider.value(
          value: _nurseJournalCubit!,
          child: const ClinicalView(),
        ),
        BlocProvider.value(
          value: _nurseProfileCubit!,
          child: const NurseProfileView(),
        ),
      ];
    }

    return [
      MultiBlocProvider(
        providers: [
          BlocProvider.value(value: _doctorHomeCubit!),
          BlocProvider.value(value: _assignmentsCubit!),
          BlocProvider.value(value: _notificationsCubit!),
          BlocProvider.value(value: _recentActivityCubit!),
          BlocProvider.value(value: _homeExtrasCubit!),
        ],
        child: const HomeDoctorView(),
      ),
      BlocProvider.value(value: _scheduleCubit!, child: const ScheduleView()),
      BlocProvider.value(value: _chatCubit!, child: const ChatListView()),
      BlocProvider.value(
        value: _doctorPatientsCubit!,
        child: const PatientsView(),
      ),
      BlocProvider(
        create: (context) => di<DoctorProfileCubit>(),
        child: const ProfileDoctorView(),
      ),
    ];
  }

  List<Widget> _buildNavItems() {
    if (_isNurse) {
      return [
        _NavBarItem(
          icon: Assets.svgsDashboardNurseIcon,
          label: context.tr.nurse_dashboard_tab,
          isSelected: _selectedIndex == 0,
          onTap: () => _onItemTapped(0),
        ),
        _NavBarItem(
          icon: Assets.svgsRoutesNurseIcon,
          label: context.tr.nurse_routes_tab,
          isSelected: _selectedIndex == 1,
          onTap: () => _onItemTapped(1),
        ),
        _NavBarItem(
          icon: Assets.svgsVisitsNurseIcon,
          label: context.tr.nurse_visits_tab,
          isSelected: _selectedIndex == 2,
          onTap: () => _onItemTapped(2),
        ),
        _NavBarItem(
          icon: Assets.svgsClinicalNurseIcon,
          label: context.tr.nurse_clinical_tab,
          isSelected: _selectedIndex == 3,
          onTap: () => _onItemTapped(3),
        ),
        _NavBarItem(
          icon: Assets.svgsProfileNurseIcon,
          label: context.tr.nurse_account_tab,
          isSelected: _selectedIndex == 4,
          onTap: () => _onItemTapped(4),
        ),
      ];
    }

    return [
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
    ];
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
            if (!_cubitsInitialized) {
              final user = state.maybeWhen(
                loaded: (u) => u,
                orElse: () => null,
              );
              _initCubits((user?.role?.toLowerCase() ?? '') == 'nurse');
              _cubitsInitialized = true;
            }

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
                  children: _buildTabs(),
                ),
                bottomNavigationBar: SafeArea(
                  // `top: false` - only the bottom inset matters here (the
                  // iOS home-indicator area / Android gesture-nav bar);
                  // without it the nav labels can sit flush against, or be
                  // clipped by, the system gesture area on notched devices.
                  top: false,
                  child: Container(
                    decoration: BoxDecoration(
                      color: context.customColors.surface,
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
                        children: _buildNavItems(),
                      ),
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
