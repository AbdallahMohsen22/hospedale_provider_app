import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hospedale_provider_app/core/core.dart';
import 'package:hospedale_provider_app/core/dependency_injection/injector.dart';
import 'package:hospedale_provider_app/features/auth/change_password/ui/views/change_password_view.dart';
import 'package:hospedale_provider_app/features/auth/change_password/ui/views/password_reset_success_view.dart';
import 'package:hospedale_provider_app/features/auth/forget_password/ui/views/forget_password_view.dart';
import 'package:hospedale_provider_app/features/auth/login/logic/login_cubit.dart';
import 'package:hospedale_provider_app/features/auth/login/ui/views/login_view.dart';
import 'package:hospedale_provider_app/features/auth/register/logic/register_cubit.dart';
import 'package:hospedale_provider_app/features/auth/register/ui/views/register_view.dart';
import 'package:hospedale_provider_app/features/auth/verify_account/ui/views/verify_account_view.dart';
import 'package:hospedale_provider_app/features/main_doctor/home/data/models/available_assignments_response_model.dart'
    hide PatientModel, ServiceModel;
import 'package:hospedale_provider_app/features/main_doctor/home/logic/assignments_cubit.dart';
import 'package:hospedale_provider_app/features/main_doctor/home/ui/views/available_assignments_view.dart';
import 'package:hospedale_provider_app/features/main_doctor/home/ui/views/home_doctor_view.dart';
import 'package:hospedale_provider_app/features/main_doctor/home/ui/views/iv_treatment_report_view.dart';
import 'package:hospedale_provider_app/features/main_doctor/home/ui/views/new_assignment_view.dart';
import 'package:hospedale_provider_app/features/main_doctor/home/ui/views/start_treatment_view.dart';
import 'package:hospedale_provider_app/features/main_doctor/home/ui/views/visit_execution_view.dart';
import 'package:hospedale_provider_app/features/main_doctor/home/ui/views/visit_report_view.dart';
import 'package:hospedale_provider_app/features/main_doctor/home/ui/views/visit_tracking_view.dart';
import 'package:hospedale_provider_app/features/main_doctor/home/ui/views/vital_signs_entry_view.dart';
import 'package:hospedale_provider_app/features/main_doctor/patients/logic/patient_profile_cubit.dart';
import 'package:hospedale_provider_app/features/main_doctor/patients/ui/views/patient_profile_view.dart';
import 'package:hospedale_provider_app/features/main_doctor/patients/ui/views/patients_view.dart';
import 'package:hospedale_provider_app/features/main_doctor/profile/ui/views/edit_profile_view.dart';
import 'package:hospedale_provider_app/features/main_doctor/profile/ui/views/profile_doctor_view.dart';
import 'package:hospedale_provider_app/features/main_doctor/schedule/ui/views/schedule_view.dart';
import 'package:hospedale_provider_app/features/main_doctor/schedule/ui/views/visit_completion_view.dart';
import 'package:hospedale_provider_app/features/main_doctor/schedule/ui/views/visit_summary_view.dart';
import 'package:hospedale_provider_app/features/main_doctor/schedule/ui/views/visits_view.dart';
import 'package:hospedale_provider_app/features/main_patient/allergies/logic/allergies_cubit.dart';
import 'package:hospedale_provider_app/features/main_patient/allergies/presentation/views/allergies_view.dart';
import 'package:hospedale_provider_app/features/main_patient/booking_flow/ui/views/booking_details_view.dart';
import 'package:hospedale_provider_app/features/main_patient/booking_flow/ui/views/checkout_view.dart';
import 'package:hospedale_provider_app/features/main_patient/booking_flow/ui/views/live_tracking_view.dart';
import 'package:hospedale_provider_app/features/main_patient/booking_flow/ui/views/medical_assessment_view.dart';
import 'package:hospedale_provider_app/features/main_patient/booking_flow/ui/views/payment_method_view.dart';
import 'package:hospedale_provider_app/features/main_patient/booking_flow/ui/views/payment_success_view.dart';
import 'package:hospedale_provider_app/features/main_patient/bookings/logic/bookings_cubit.dart';
import 'package:hospedale_provider_app/features/main_patient/bookings/ui/views/one_booking_details_view.dart';
import 'package:hospedale_provider_app/features/main_patient/chat/data/models/chat_model.dart';
import 'package:hospedale_provider_app/features/main_patient/chat/logic/chat_cubit.dart';
import 'package:hospedale_provider_app/features/main_patient/chat/ui/views/chat_view.dart';
import 'package:hospedale_provider_app/features/main_patient/family/ui/views/family_members_view.dart';
import 'package:hospedale_provider_app/features/main_patient/home/data/models/quick_booking_response_model.dart';
import 'package:hospedale_provider_app/features/main_patient/home/data/models/service_model.dart';
import 'package:hospedale_provider_app/features/main_patient/home/data/models/specialization_model.dart';
import 'package:hospedale_provider_app/features/main_patient/home/logic/patient_home_cubit.dart';
import 'package:hospedale_provider_app/features/main_patient/home/ui/views/one_service_details_view.dart';
import 'package:hospedale_provider_app/features/main_patient/home/ui/views/specialization_services_view.dart';
import 'package:hospedale_provider_app/features/main_patient/settings/logic/contact_us_cubit.dart';
import 'package:hospedale_provider_app/features/main_patient/settings/logic/emr_cubit.dart';
import 'package:hospedale_provider_app/features/main_patient/settings/logic/feedback_cubit.dart';
import 'package:hospedale_provider_app/features/main_patient/settings/logic/invite_friend_cubit.dart';
import 'package:hospedale_provider_app/features/main_patient/settings/logic/medical_data_cubit.dart';
import 'package:hospedale_provider_app/features/main_patient/settings/logic/medical_files_cubit.dart';
import 'package:hospedale_provider_app/features/main_patient/settings/logic/profile_cubit.dart';
import 'package:hospedale_provider_app/features/main_patient/settings/logic/clinical_forms_cubit.dart';
import 'package:hospedale_provider_app/features/main_patient/settings/logic/vitals_cubit.dart';
import 'package:hospedale_provider_app/features/main_patient/settings/logic/saved_locations_cubit.dart';
import 'package:hospedale_provider_app/features/main_patient/settings/presentation/views/appointments_history_view.dart';
import 'package:hospedale_provider_app/features/main_patient/settings/presentation/views/clinical_forms_view.dart';
import 'package:hospedale_provider_app/features/main_patient/settings/presentation/views/contact_us_view.dart';
import 'package:hospedale_provider_app/features/main_patient/settings/presentation/views/feedback_view.dart';
import 'package:hospedale_provider_app/features/main_patient/settings/presentation/views/invite_friend_view.dart';
import 'package:hospedale_provider_app/features/main_patient/settings/presentation/views/medical_data_view.dart';
import 'package:hospedale_provider_app/features/main_patient/settings/presentation/views/medical_records_view.dart';
import 'package:hospedale_provider_app/features/main_patient/settings/presentation/views/medical_files_view.dart';
import 'package:hospedale_provider_app/features/main_patient/settings/presentation/views/personal_details_view.dart';
import 'package:hospedale_provider_app/features/main_patient/settings/presentation/views/privacy_policy_view.dart';
import 'package:hospedale_provider_app/features/main_patient/settings/presentation/views/profile_view.dart';
import 'package:hospedale_provider_app/features/main_patient/settings/presentation/views/saved_locations_view.dart';
import 'package:hospedale_provider_app/features/main_patient/settings/presentation/views/settings_view.dart';
import 'package:hospedale_provider_app/features/main_patient/settings/presentation/views/terms_of_use_view.dart';
import 'package:hospedale_provider_app/features/main_patient/settings/presentation/views/vital_details_view.dart';
import 'package:hospedale_provider_app/features/main_patient/settings/presentation/views/vital_signs_view.dart';
import 'package:hospedale_provider_app/features/nav_bar/nav_bar.dart';
import 'package:hospedale_provider_app/features/notifications/logic/notifications_cubit.dart';
import 'package:hospedale_provider_app/features/notifications/ui/views/notifications_view.dart';
import 'package:hospedale_provider_app/features/onboarding/presentaion/pages/onboarding_view.dart';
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
        return _buildRoute(
          const ChangePasswordView(),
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
          const ForgetPasswordView(),
          isIOS,
          settings,
        );

      case bottomNavBarPageRoute:
        return _buildRoute(
          MultiBlocProvider(
            providers: [
              BlocProvider(create: (context) => di<PatientHomeCubit>()),
              BlocProvider(create: (context) => di<BookingsCubit>()),
              BlocProvider(create: (context) => di<ChatCubit>()),
              BlocProvider(
                create: (context) =>
                    di<SavedLocationsCubit>()..getSavedLocations(),
              ),
            ],
            child: const NavBar(),
          ),
          isIOS,
          settings,
        );

      case firstBookingPageRoute:
      case secondBookingPageRoute:
      case thirdBookingPageRoute:
      case paymentMethodPageRoute:
      case paymentSuccessPageRoute:
        return _buildRoute(
          MultiBlocProvider(
            providers: [
              BlocProvider.value(value: di<PatientHomeCubit>()),
              BlocProvider(
                create: (context) =>
                    di<SavedLocationsCubit>()..getSavedLocations(),
              ),
            ],
            child: _getBookingView(settings.name, settings.arguments),
          ),
          isIOS,
          settings,
        );

      case liveTrackingPageRoute:
        return _buildRoute(const LiveTrackingView(), isIOS, settings);
      case savedLocationsPageRoute:
        return _buildRoute(
          BlocProvider(
            create: (context) => di<SavedLocationsCubit>()..getSavedLocations(),
            child: const SavedLocationsView(),
          ),
          isIOS,
          settings,
        );
      case inviteFriendPageRoute:
        return _buildRoute(
          BlocProvider(
            create: (context) => di<InviteFriendCubit>(),
            child: const InviteFriendView(),
          ),
          isIOS,
          settings,
        );
      case personalDetailsPageRoute:
        return _buildRoute(
          BlocProvider(
            create: (context) => di<ProfileCubit>()..getProfile(),
            child: const PersonalDetailsView(),
          ),
          isIOS,
          settings,
        );

      case userProfilePageRoute:
        return _buildRoute(
          BlocProvider(
            create: (context) => di<ProfileCubit>(),
            child: const ProfileView(),
          ),
          isIOS,
          settings,
        );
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
          BlocProvider(
            create: (context) => di<NotificationsCubit>()..getNotifications(),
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

      case medicalDataPageRoute:
        return _buildRoute(
          BlocProvider(
            create: (context) => di<MedicalDataCubit>()..getMedicalData(),
            child: const MedicalDataView(),
          ),
          isIOS,
          settings,
        );

      case medicalRecordsPageRoute:
        return _buildRoute(
          BlocProvider(
            create: (context) => di<EmrCubit>()..getEmr(),
            child: const MedicalRecordsView(),
          ),
          isIOS,
          settings,
        );

      case medicalFilesPageRoute:
        return _buildRoute(
          BlocProvider(
            create: (context) => di<MedicalFilesCubit>()..getMedicalFiles(),
            child: const MedicalFilesView(),
          ),
          isIOS,
          settings,
        );

      case vitalSignsPageRoute:
        return _buildRoute(
          BlocProvider(
            create: (context) => di<VitalsCubit>(),
            child: const VitalSignsView(),
          ),
          isIOS,
          settings,
        );

      case vitalDetailsPageRoute:
        final vitalId = settings.arguments! as int;
        return _buildRoute(
          BlocProvider(
            create: (context) => di<VitalsCubit>(),
            child: VitalDetailsView(vitalId: vitalId),
          ),
          isIOS,
          settings,
        );

      case clinicalFormsPageRoute:
        return _buildRoute(
          BlocProvider(
            create: (context) => ClinicalFormsCubit(di()),
            child: const ClinicalFormsView(),
          ),
          isIOS,
          settings,
        );

      case allergiesPageRoute:
        return _buildRoute(
          BlocProvider(
            create: (context) => di<AllergiesCubit>(),
            child: const AllergiesView(),
          ),
          isIOS,
          settings,
        );
      case appointmentsHistoryPageRoute:
        return _buildRoute(
          BlocProvider(
            create: (context) => di<BookingsCubit>(),
            child: const AppointmentsHistoryView(),
          ),
          isIOS,
          settings,
        );
      case feedbackPageRoute:
        return _buildRoute(
          BlocProvider(
            create: (context) => di<FeedbackCubit>(),
            child: const FeedBackView(),
          ),
          isIOS,
          settings,
        );
      case familyMembersPageRoute:
        return _buildRoute(const FamilyMembersView(), isIOS, settings);
      case oneBookingDetailsPageRoute:
        final id = settings.arguments! as int;
        return _buildRoute(
          BlocProvider(
            create: (context) => di<BookingsCubit>(),
            child: OneBookingDetailsView(bookingId: id),
          ),
          isIOS,
          settings,
        );

      /// Doctor Role Routes
      case homeDoctorPageRoute:
        return _buildRoute(const HomeDoctorView(), isIOS, settings);
      case schedulePageRoute:
        return _buildRoute(const ScheduleView(), isIOS, settings);
      case patientsPageRoute:
        return _buildRoute(const PatientsView(), isIOS, settings);
      case profileDoctorPageRoute:
        return _buildRoute(const ProfileDoctorView(), isIOS, settings);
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
        return _buildRoute(const IVTreatmentReportView(), isIOS, settings);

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
      case '/editProfile':
        return _buildRoute(const EditProfileView(), isIOS, settings);
      case '/visits':
        return _buildRoute(const VisitsView(), isIOS, settings);
      case '/visitCompletion':
        return _buildRoute(const VisitCompletionView(), isIOS, settings);
      case '/visitSummary':
        return _buildRoute(const VisitSummaryView(), isIOS, settings);
      case contactUsPageRoute:
        return _buildRoute(
          BlocProvider(
            create: (context) => di<ContactUsCubit>()..getContactUs(),
            child: const ContactUsView(),
          ),
          isIOS,
          settings,
        );
      case specializationServicesPageRoute:
        final spec = settings.arguments! as SpecializationModel;
        return _buildRoute(
          BlocProvider.value(
            value: di<PatientHomeCubit>(),
            child: SpecializationServicesView(specialization: spec),
          ),
          isIOS,
          settings,
        );

      case oneServiceDetailsPageRoute:
        final serviceId = settings.arguments! as int;
        return _buildRoute(
          BlocProvider(
            create: (context) => di<PatientHomeCubit>(),
            child: OneServiceDetailsView(serviceId: serviceId),
          ),
          isIOS,
          settings,
        );

      default:
        return null;
    }
  }

  static Widget _getBookingView(String? routeName, dynamic arguments) {
    switch (routeName) {
      case firstBookingPageRoute:
        if (arguments is Map<String, dynamic>) {
          return BookingDetailsView(
            categoryId: arguments['category_id'] as int?,
            categoryTitle: arguments['category_title'] as String?,
          );
        }
        return BookingDetailsView(categoryTitle: arguments as String?);
      case secondBookingPageRoute:
        return MedicalAssessmentView(service: arguments as ServiceModel?);
      case thirdBookingPageRoute:
        return CheckoutView(bookingData: arguments as Map<String, dynamic>?);
      case paymentMethodPageRoute:
        return PaymentMethodView(
          bookingData: arguments as Map<String, dynamic>?,
        );
      case paymentSuccessPageRoute:
        return PaymentSuccessView(
          response: arguments as QuickBookingResponseModel,
        );
      default:
        return const Scaffold(body: Center(child: Text("Route not found")));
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
