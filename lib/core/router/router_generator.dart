import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hospedale_provider_app/core/core.dart';
import 'package:hospedale_provider_app/core/dependency_injection/injector.dart';
import 'package:hospedale_provider_app/features/auth/change_password/logic/change_password_cubit.dart';
import 'package:hospedale_provider_app/features/auth/change_password/ui/views/change_password_view.dart';
import 'package:hospedale_provider_app/features/auth/change_password/ui/views/password_reset_success_view.dart';
import 'package:hospedale_provider_app/features/auth/forget_password/logic/forget_password_cubit.dart';
import 'package:hospedale_provider_app/features/auth/forget_password/ui/views/forget_password_view.dart';
import 'package:hospedale_provider_app/features/auth/login/logic/login_cubit.dart';
import 'package:hospedale_provider_app/features/auth/login/ui/views/login_view.dart';
import 'package:hospedale_provider_app/features/auth/register/logic/register_cubit.dart';
import 'package:hospedale_provider_app/features/auth/register/ui/views/register_view.dart';
import 'package:hospedale_provider_app/features/auth/verify_account/ui/views/verify_account_view.dart';
import 'package:hospedale_provider_app/features/chat/data/models/chat_model.dart';
import 'package:hospedale_provider_app/features/chat/logic/chat_cubit.dart';
import 'package:hospedale_provider_app/features/chat/ui/views/chat_view.dart';
import 'package:hospedale_provider_app/features/main_doctor/availability/logic/availability_cubit.dart';
import 'package:hospedale_provider_app/features/main_doctor/availability/ui/views/availability_view.dart';
import 'package:hospedale_provider_app/features/main_doctor/credentials/logic/credentials_cubit.dart';
import 'package:hospedale_provider_app/features/main_doctor/credentials/ui/views/credentials_view.dart';
import 'package:hospedale_provider_app/features/main_doctor/earnings/logic/earnings_cubit.dart';
import 'package:hospedale_provider_app/features/main_doctor/earnings/ui/views/earnings_view.dart';
import 'package:hospedale_provider_app/features/main_doctor/home/data/models/available_assignments_response_model.dart'
    hide PatientModel, ServiceModel;
import 'package:hospedale_provider_app/features/main_doctor/home/logic/assignments_cubit.dart';
import 'package:hospedale_provider_app/features/main_doctor/home/logic/doctor_home_cubit.dart';
import 'package:hospedale_provider_app/features/main_doctor/home/logic/home_extras_cubit.dart';
import 'package:hospedale_provider_app/features/main_doctor/home/logic/recent_activity_cubit.dart';
import 'package:hospedale_provider_app/features/main_doctor/home/medication_administration/logic/medication_admin_cubit.dart';
import 'package:hospedale_provider_app/features/main_doctor/home/medication_administration/ui/views/medication_administration_view.dart';
import 'package:hospedale_provider_app/features/main_doctor/home/patient_documentation/logic/patient_documentation_cubit.dart';
import 'package:hospedale_provider_app/features/main_doctor/home/patient_documentation/ui/views/patient_documentation_view.dart';
import 'package:hospedale_provider_app/features/main_doctor/home/soap_note/logic/soap_note_cubit.dart';
import 'package:hospedale_provider_app/features/main_doctor/home/soap_note/ui/views/soap_note_view.dart';
import 'package:hospedale_provider_app/features/main_doctor/home/ui/views/available_assignments_view.dart';
import 'package:hospedale_provider_app/features/main_doctor/home/ui/views/home_doctor_view.dart';
import 'package:hospedale_provider_app/features/main_doctor/home/ui/views/iv_treatment_report_view.dart';
import 'package:hospedale_provider_app/features/main_doctor/home/ui/views/new_assignment_view.dart';
import 'package:hospedale_provider_app/features/main_doctor/home/ui/views/recent_activity_list_view.dart';
import 'package:hospedale_provider_app/features/main_doctor/home/ui/views/start_treatment_view.dart';
import 'package:hospedale_provider_app/features/main_doctor/home/ui/views/visit_execution_view.dart';
import 'package:hospedale_provider_app/features/main_doctor/home/ui/views/visit_report_view.dart';
import 'package:hospedale_provider_app/features/main_doctor/home/ui/views/visit_tracking_view.dart';
import 'package:hospedale_provider_app/features/main_doctor/home/ui/views/vital_signs_entry_view.dart';
import 'package:hospedale_provider_app/features/main_doctor/patients/care_plan/logic/care_plan_cubit.dart';
import 'package:hospedale_provider_app/features/main_doctor/patients/care_plan/ui/views/care_plan_view.dart';
import 'package:hospedale_provider_app/features/main_doctor/patients/clinical_forms/logic/clinical_forms_cubit.dart';
import 'package:hospedale_provider_app/features/main_doctor/patients/clinical_forms/ui/views/clinical_forms_view.dart';
import 'package:hospedale_provider_app/features/main_doctor/patients/health_feed/logic/health_feed_cubit.dart';
import 'package:hospedale_provider_app/features/main_doctor/patients/health_feed/ui/views/health_feed_view.dart';
import 'package:hospedale_provider_app/features/main_doctor/patients/logic/doctor_patients_cubit.dart';
import 'package:hospedale_provider_app/features/main_doctor/patients/logic/patient_profile_cubit.dart';
import 'package:hospedale_provider_app/features/main_doctor/patients/service_requests/logic/service_request_cubit.dart';
import 'package:hospedale_provider_app/features/main_doctor/patients/service_requests/ui/views/lab_test_request_view.dart';
import 'package:hospedale_provider_app/features/main_doctor/patients/service_requests/ui/views/radiology_request_view.dart';
import 'package:hospedale_provider_app/features/main_doctor/patients/ui/views/patient_profile_view.dart';
import 'package:hospedale_provider_app/features/main_doctor/patients/ui/views/patients_view.dart';
import 'package:hospedale_provider_app/features/main_doctor/profile/logic/doctor_profile_cubit.dart';
import 'package:hospedale_provider_app/features/main_doctor/profile/ui/views/edit_profile_view.dart';
import 'package:hospedale_provider_app/features/main_doctor/profile/ui/views/profile_doctor_view.dart';
import 'package:hospedale_provider_app/features/main_doctor/quality_score/logic/quality_score_cubit.dart';
import 'package:hospedale_provider_app/features/main_doctor/quality_score/ui/views/quality_score_view.dart';
import 'package:hospedale_provider_app/features/main_doctor/schedule/logic/schedule_cubit.dart';
import 'package:hospedale_provider_app/features/main_doctor/schedule/ui/views/schedule_view.dart';
import 'package:hospedale_provider_app/features/main_doctor/schedule/ui/views/visit_completion_view.dart';
import 'package:hospedale_provider_app/features/main_doctor/schedule/ui/views/visit_summary_view.dart';
import 'package:hospedale_provider_app/features/main_doctor/schedule/ui/views/visits_view.dart';
import 'package:hospedale_provider_app/features/main_nurse/visits/data/models/nurse_visit_model.dart';
import 'package:hospedale_provider_app/features/main_nurse/visits/logic/nurse_visits_cubit.dart';
import 'package:hospedale_provider_app/features/main_nurse/visits/ui/views/nurse_visit_detail_view.dart';
import 'package:hospedale_provider_app/features/main_nurse/visits/ui/views/schedule_home_visit_view.dart';
import 'package:hospedale_provider_app/features/nav_bar/nav_bar.dart';
import 'package:hospedale_provider_app/features/notifications/logic/notifications_cubit.dart';
import 'package:hospedale_provider_app/features/notifications/ui/views/notifications_view.dart';
import 'package:hospedale_provider_app/features/onboarding/presentaion/pages/onboarding_view.dart';
import 'package:hospedale_provider_app/features/settings/presentation/views/privacy_policy_view.dart';
import 'package:hospedale_provider_app/features/settings/presentation/views/settings_view.dart';
import 'package:hospedale_provider_app/features/settings/presentation/views/terms_of_use_view.dart';
import 'package:hospedale_provider_app/features/shared/call/logic/call_cubit.dart';
import 'package:hospedale_provider_app/features/shared/call/ui/views/video_call_view.dart';
import 'package:universal_platform/universal_platform.dart';

GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

class AppRouters {
  static Route? routeGenerator(RouteSettings settings) {
    final isIOS = UniversalPlatform.isIOS;

    switch (settings.name) {
      case onBoardingRoute:
        return _buildRoute(const OnboardingView(), isIOS, settings);

      case loginPageRoute:
        return _buildRoute(
          BlocProvider(
            create: (context) => di<LoginCubit>(),
            child: const LoginView(),
          ),
          isIOS,
          settings,
        );

      case registerPageRoute:
        return _buildRoute(
          MultiBlocProvider(
            providers: [
              BlocProvider(create: (context) => di<RegisterCubit>()),
              BlocProvider(create: (context) => di<LoginCubit>()),
            ],
            child: const RegisterView(),
          ),
          isIOS,
          settings,
        );
      case verifyAccountPageRoute:
        return _buildRoute(
          const VerifyAccountView(),
          isIOS,
          settings,
        );
      case changePassPageRoute:
        final args = settings.arguments! as Map<String, dynamic>;
        return _buildRoute(
          BlocProvider(
            create: (context) => di<ChangePasswordCubit>(),
            child: ChangePasswordView(
              email: args['email'] as String,
              otp: args['otp'] as String,
            ),
          ),
          isIOS,
          settings,
        );
      case passwordResetSuccessPageRoute:
        return _buildRoute(
          const PasswordResetSuccessView(),
          isIOS,
          settings,
        );
      case forgotPassPageRoute:
        return _buildRoute(
          BlocProvider(
            create: (context) => di<ForgetPasswordCubit>(),
            child: const ForgetPasswordView(),
          ),
          isIOS,
          settings,
        );

      case bottomNavBarPageRoute:
        return _buildRoute(const NavBar(), isIOS, settings);

      case settingsPageRoute:
        return _buildRoute(const SettingsView(), isIOS, settings);

      case termsOfUsePageRoute:
        return _buildRoute(const TermsOfUseView(), isIOS, settings);
      case privacyPolicyPageRoute:
        return _buildRoute(const PrivacyPolicyView(), isIOS, settings);
      case chatPageRoute:
        final chat = settings.arguments! as ChatModel;
        return _buildRoute(
          BlocProvider(
            create: (context) => di<ChatCubit>(),
            child: ChatView(chat: chat),
          ),
          isIOS,
          settings,
        );

      case notificationsPageRoute:
        return _buildRoute(
          MultiBlocProvider(
            providers: [
              BlocProvider(
                create: (context) =>
                    di<NotificationsCubit>()..getNotifications(),
              ),
              BlocProvider(create: (context) => di<AssignmentsCubit>()),
            ],
            child: const NotificationsView(),
          ),
          isIOS,
          settings,
        );

      case availableAssignmentsPageRoute:
        return _buildRoute(
          BlocProvider(
            create: (context) => di<AssignmentsCubit>(),
            child: const AvailableAssignmentsView(),
          ),
          isIOS,
          settings,
        );

      case recentActivityPageRoute:
        return _buildRoute(
          BlocProvider(
            create: (context) => di<RecentActivityCubit>(),
            child: const RecentActivityListView(),
          ),
          isIOS,
          settings,
        );

      case clinicalFormsPageRoute:
        return _buildRoute(
          BlocProvider(
            create: (context) => di<ClinicalFormsCubit>(),
            child: const ClinicalFormsView(),
          ),
          isIOS,
          settings,
        );
      case videoCallPageRoute:
        final args = settings.arguments! as VideoCallRouteArgs;
        return _buildRoute(
          BlocProvider(
            create: (context) => di<CallCubit>(),
            child: VideoCallView(
              bookingId: args.bookingId,
              otherPartyName: args.otherPartyName,
            ),
          ),
          isIOS,
          settings,
        );

      /// Doctor Role Routes
      case homeDoctorPageRoute:
        return _buildRoute(
          MultiBlocProvider(
            providers: [
              BlocProvider(create: (context) => di<DoctorHomeCubit>()),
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
                create: (context) => di<HomeExtrasCubit>()..loadAll(),
              ),
            ],
            child: const HomeDoctorView(),
          ),
          isIOS,
          settings,
        );
      case schedulePageRoute:
        return _buildRoute(
          BlocProvider(
            create: (context) => di<ScheduleCubit>(),
            child: const ScheduleView(),
          ),
          isIOS,
          settings,
        );
      case patientsPageRoute:
        return _buildRoute(
          BlocProvider(
            create: (context) => di<DoctorPatientsCubit>(),
            child: const PatientsView(),
          ),
          isIOS,
          settings,
        );
      case profileDoctorPageRoute:
        return _buildRoute(
          BlocProvider(
            create: (context) => di<DoctorProfileCubit>(),
            child: const ProfileDoctorView(),
          ),
          isIOS,
          settings,
        );
      case editProfilePageRoute:
        return _buildRoute(
          BlocProvider(
            create: (context) => di<DoctorProfileCubit>(),
            child: const EditProfileView(),
          ),
          isIOS,
          settings,
        );
      case newAssignmentPageRoute:
        final assignment = settings.arguments! as AssignmentModel;
        return _buildRoute(
          BlocProvider(
            create: (context) => di<AssignmentsCubit>(),
            child: NewAssignmentView(assignment: assignment),
          ),
          isIOS,
          settings,
        );
      case visitExecutionPageRoute:
        final visitId = settings.arguments! as int;
        return _buildRoute(
          BlocProvider(
            create: (context) => di<AssignmentsCubit>(),
            child: VisitExecutionView(visitId: visitId),
          ),
          isIOS,
          settings,
        );
      case visitTrackingPageRoute:
        final visitId = settings.arguments! as int;
        return _buildRoute(
          BlocProvider(
            create: (context) => di<AssignmentsCubit>(),
            child: VisitTrackingView(visitId: visitId),
          ),
          isIOS,
          settings,
        );
      case startTreatmentPageRoute:
        return _buildRoute(const StartTreatmentView(), isIOS, settings);
      case vitalSignsEntryPageRoute:
        final visitId = settings.arguments! as int;
        return _buildRoute(
          BlocProvider(
            create: (context) => di<AssignmentsCubit>(),
            child: VitalSignsEntryView(visitId: visitId),
          ),
          isIOS,
          settings,
        );
      case visitReportPageRoute:
        final visitId = settings.arguments! as int;
        return _buildRoute(
          BlocProvider(
            create: (context) => di<AssignmentsCubit>(),
            child: VisitReportView(visitId: visitId),
          ),
          isIOS,
          settings,
        );
      case ivTreatmentReportPageRoute:
        final visitId = settings.arguments! as int;
        return _buildRoute(
          BlocProvider(
            create: (context) => di<AssignmentsCubit>(),
            child: IVTreatmentReportView(visitId: visitId),
          ),
          isIOS,
          settings,
        );

      case patientProfilePageRoute:
        final patientId = settings.arguments! as int;
        return _buildRoute(
          BlocProvider(
            create: (context) => di<PatientProfileCubit>(),
            child: PatientProfileView(patientId: patientId),
          ),
          isIOS,
          settings,
        );
      case visitsPageRoute:
        return _buildRoute(const VisitsView(), isIOS, settings);
      case visitCompletionPageRoute:
        final visitId = settings.arguments! as int;
        return _buildRoute(
          BlocProvider(
            create: (context) => di<AssignmentsCubit>(),
            child: VisitCompletionView(visitId: visitId),
          ),
          isIOS,
          settings,
        );
      case visitSummaryPageRoute:
        final args = settings.arguments as Map<String, dynamic>?;
        return _buildRoute(
          VisitSummaryView(data: args),
          isIOS,
          settings,
        );
      case earningsPageRoute:
        return _buildRoute(
          BlocProvider(
            create: (context) => di<EarningsCubit>(),
            child: const EarningsView(),
          ),
          isIOS,
          settings,
        );
      case credentialsPageRoute:
        return _buildRoute(
          BlocProvider(
            create: (context) => di<CredentialsCubit>(),
            child: const CredentialsView(),
          ),
          isIOS,
          settings,
        );
      case qualityScorePageRoute:
        return _buildRoute(
          BlocProvider(
            create: (context) => di<QualityScoreCubit>(),
            child: const QualityScoreView(),
          ),
          isIOS,
          settings,
        );
      case availabilityPageRoute:
        return _buildRoute(
          BlocProvider(
            create: (context) => di<AvailabilityCubit>(),
            child: const AvailabilityView(),
          ),
          isIOS,
          settings,
        );
      case healthFeedPageRoute:
        final patientId = settings.arguments! as int;
        return _buildRoute(
          BlocProvider(
            create: (context) => di<HealthFeedCubit>(),
            child: HealthFeedView(patientId: patientId),
          ),
          isIOS,
          settings,
        );
      case carePlanPageRoute:
        final patientId = settings.arguments! as int;
        return _buildRoute(
          BlocProvider(
            create: (context) => di<CarePlanCubit>(),
            child: CarePlanView(patientId: patientId),
          ),
          isIOS,
          settings,
        );
      case soapNoteViewPageRoute:
        final args = settings.arguments! as Map<String, dynamic>;
        return _buildRoute(
          BlocProvider(
            create: (context) => di<SoapNoteCubit>(),
            child: SoapNoteView(
              visitId: args['visitId'] as int,
              patientName: args['patientName'] as String,
            ),
          ),
          isIOS,
          settings,
        );
      case medicationAdministrationPageRoute:
        final visitId = settings.arguments! as int;
        return _buildRoute(
          BlocProvider(
            create: (context) => di<MedicationAdminCubit>(),
            child: MedicationAdministrationView(visitId: visitId),
          ),
          isIOS,
          settings,
        );
      case labTestRequestPageRoute:
        final args = settings.arguments! as Map<String, dynamic>;
        return _buildRoute(
          BlocProvider(
            create: (context) => di<ServiceRequestCubit>(),
            child: LabTestRequestView(
              visitId: args['visitId'] as int,
              patientName: args['patientName'] as String,
            ),
          ),
          isIOS,
          settings,
        );
      case radiologyRequestPageRoute:
        final args = settings.arguments! as Map<String, dynamic>;
        return _buildRoute(
          BlocProvider(
            create: (context) => di<ServiceRequestCubit>(),
            child: RadiologyRequestView(
              visitId: args['visitId'] as int,
              patientName: args['patientName'] as String,
            ),
          ),
          isIOS,
          settings,
        );
      case patientDocumentationPageRoute:
        final visitId = settings.arguments! as int;
        return _buildRoute(
          BlocProvider(
            create: (context) => di<PatientDocumentationCubit>(),
            child: PatientDocumentationView(visitId: visitId),
          ),
          isIOS,
          settings,
        );

      /// Nurse Role Routes
      case scheduleHomeVisitPageRoute:
        final args = settings.arguments;
        int? patientId;
        String? patientName;
        String? serviceName;
        String? address;
        if (args is NurseWaitingPatientItem) {
          patientId = args.id;
          patientName = args.fullName;
          serviceName = args.serviceName;
        } else if (args is Map<String, dynamic>) {
          patientId = args['patient_id'] as int?;
          patientName = args['patient_name'] as String?;
          serviceName = args['service_name'] as String?;
          address = args['address'] as String?;
        }
        return _buildRoute(
          BlocProvider(
            create: (context) => di<NurseVisitsCubit>(),
            child: ScheduleHomeVisitView(
              initialPatientId: patientId,
              initialPatientName: patientName,
              initialServiceName: serviceName,
              initialAddress: address,
            ),
          ),
          isIOS,
          settings,
        );

      case nurseVisitDetailPageRoute:
        final visitId = settings.arguments! as int;
        return _buildRoute(
          BlocProvider(
            create: (context) => di<NurseVisitsCubit>(),
            child: NurseVisitDetailView(visitId: visitId),
          ),
          isIOS,
          settings,
        );

      default:
        return null;
    }
  }

  static Route<dynamic> _buildRoute(
    Widget widget,
    bool isIOS,
    RouteSettings settings,
  ) {
    return isIOS
        ? CupertinoPageRoute(
            builder: (BuildContext context) => widget,
            settings: settings,
          )
        : MaterialPageRoute(
            builder: (BuildContext context) => widget,
            settings: settings,
          );
  }
}
