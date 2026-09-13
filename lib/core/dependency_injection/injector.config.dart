// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:dio/dio.dart' as _i361;
import 'package:get_it/get_it.dart' as _i174;
import 'package:hospedale_provider_app/core/dependency_injection/app_module.dart'
    as _i371;
import 'package:hospedale_provider_app/core/service/api_client.dart' as _i92;
import 'package:hospedale_provider_app/core/service/location_service.dart'
    as _i764;
import 'package:hospedale_provider_app/core/service/pusher_service.dart'
    as _i127;
import 'package:hospedale_provider_app/core/service/social_auth_service.dart'
    as _i285;
import 'package:hospedale_provider_app/core/shared/cubits/user_cubit/user_cubit.dart'
    as _i389;
import 'package:hospedale_provider_app/core/theme/cubit/theme_cubit.dart'
    as _i560;
import 'package:hospedale_provider_app/cubits/language_cubit/language_cubit.dart'
    as _i379;
import 'package:hospedale_provider_app/cubits/location_cubit/location_cubit.dart'
    as _i667;
import 'package:hospedale_provider_app/features/auth/change_password/data/repo/change_password_repo.dart'
    as _i673;
import 'package:hospedale_provider_app/features/auth/change_password/logic/change_password_cubit.dart'
    as _i1066;
import 'package:hospedale_provider_app/features/auth/forget_password/data/repo/forget_password_repo.dart'
    as _i614;
import 'package:hospedale_provider_app/features/auth/forget_password/logic/forget_password_cubit.dart'
    as _i656;
import 'package:hospedale_provider_app/features/auth/login/data/repo/login_repo.dart'
    as _i191;
import 'package:hospedale_provider_app/features/auth/login/logic/login_cubit.dart'
    as _i628;
import 'package:hospedale_provider_app/features/auth/register/data/repo/register_repo.dart'
    as _i466;
import 'package:hospedale_provider_app/features/auth/register/logic/register_cubit.dart'
    as _i668;
import 'package:hospedale_provider_app/features/chat/data/repos/chat_repo.dart'
    as _i830;
import 'package:hospedale_provider_app/features/chat/logic/add_chat_cubit.dart'
    as _i535;
import 'package:hospedale_provider_app/features/chat/logic/chat_cubit.dart'
    as _i415;
import 'package:hospedale_provider_app/features/main_doctor/availability/data/repo/availability_repo.dart'
    as _i770;
import 'package:hospedale_provider_app/features/main_doctor/availability/logic/availability_cubit.dart'
    as _i868;
import 'package:hospedale_provider_app/features/main_doctor/credentials/data/repo/credentials_repo.dart'
    as _i762;
import 'package:hospedale_provider_app/features/main_doctor/credentials/logic/credentials_cubit.dart'
    as _i941;
import 'package:hospedale_provider_app/features/main_doctor/earnings/data/repo/earnings_repo.dart'
    as _i359;
import 'package:hospedale_provider_app/features/main_doctor/earnings/logic/earnings_cubit.dart'
    as _i21;
import 'package:hospedale_provider_app/features/main_doctor/home/data/repo/assignments_repo.dart'
    as _i224;
import 'package:hospedale_provider_app/features/main_doctor/home/data/repo/doctor_home_repo.dart'
    as _i12;
import 'package:hospedale_provider_app/features/main_doctor/home/logic/assignments_cubit.dart'
    as _i923;
import 'package:hospedale_provider_app/features/main_doctor/home/logic/doctor_home_cubit.dart'
    as _i160;
import 'package:hospedale_provider_app/features/main_doctor/home/logic/home_extras_cubit.dart'
    as _i707;
import 'package:hospedale_provider_app/features/main_doctor/home/logic/recent_activity_cubit.dart'
    as _i812;
import 'package:hospedale_provider_app/features/main_doctor/home/medication_administration/data/repo/medication_admin_repo.dart'
    as _i433;
import 'package:hospedale_provider_app/features/main_doctor/home/medication_administration/logic/medication_admin_cubit.dart'
    as _i475;
import 'package:hospedale_provider_app/features/main_doctor/home/patient_documentation/data/repo/patient_documentation_repo.dart'
    as _i801;
import 'package:hospedale_provider_app/features/main_doctor/home/patient_documentation/logic/patient_documentation_cubit.dart'
    as _i692;
import 'package:hospedale_provider_app/features/main_doctor/home/soap_note/data/repo/soap_note_repo.dart'
    as _i14;
import 'package:hospedale_provider_app/features/main_doctor/home/soap_note/logic/soap_note_cubit.dart'
    as _i626;
import 'package:hospedale_provider_app/features/main_doctor/patients/care_plan/data/repo/care_plan_repo.dart'
    as _i794;
import 'package:hospedale_provider_app/features/main_doctor/patients/care_plan/logic/care_plan_cubit.dart'
    as _i160;
import 'package:hospedale_provider_app/features/main_doctor/patients/clinical_forms/data/repo/clinical_forms_repo.dart'
    as _i1011;
import 'package:hospedale_provider_app/features/main_doctor/patients/clinical_forms/logic/clinical_forms_cubit.dart'
    as _i738;
import 'package:hospedale_provider_app/features/main_doctor/patients/data/repo/doctor_patients_repo.dart'
    as _i1062;
import 'package:hospedale_provider_app/features/main_doctor/patients/health_feed/data/repo/health_feed_repo.dart'
    as _i682;
import 'package:hospedale_provider_app/features/main_doctor/patients/health_feed/logic/health_feed_cubit.dart'
    as _i927;
import 'package:hospedale_provider_app/features/main_doctor/patients/logic/doctor_patients_cubit.dart'
    as _i126;
import 'package:hospedale_provider_app/features/main_doctor/patients/logic/patient_profile_cubit.dart'
    as _i978;
import 'package:hospedale_provider_app/features/main_doctor/patients/service_requests/data/repo/service_requests_repo.dart'
    as _i190;
import 'package:hospedale_provider_app/features/main_doctor/patients/service_requests/logic/service_request_cubit.dart'
    as _i556;
import 'package:hospedale_provider_app/features/main_doctor/profile/data/repo/doctor_profile_repo.dart'
    as _i119;
import 'package:hospedale_provider_app/features/main_doctor/profile/logic/doctor_profile_cubit.dart'
    as _i1058;
import 'package:hospedale_provider_app/features/main_doctor/quality_score/data/repo/quality_score_repo.dart'
    as _i459;
import 'package:hospedale_provider_app/features/main_doctor/quality_score/logic/quality_score_cubit.dart'
    as _i769;
import 'package:hospedale_provider_app/features/main_doctor/schedule/data/repo/schedule_repo.dart'
    as _i68;
import 'package:hospedale_provider_app/features/main_doctor/schedule/logic/schedule_cubit.dart'
    as _i728;
import 'package:hospedale_provider_app/features/main_nurse/account/data/repo/nurse_profile_repo.dart'
    as _i863;
import 'package:hospedale_provider_app/features/main_nurse/account/logic/nurse_profile_cubit.dart'
    as _i631;
import 'package:hospedale_provider_app/features/main_nurse/clinical/data/repo/nurse_journal_repo.dart'
    as _i1017;
import 'package:hospedale_provider_app/features/main_nurse/clinical/logic/nurse_journal_cubit.dart'
    as _i899;
import 'package:hospedale_provider_app/features/main_nurse/dashboard/data/repo/nurse_dashboard_repo.dart'
    as _i421;
import 'package:hospedale_provider_app/features/main_nurse/dashboard/logic/nurse_dashboard_cubit.dart'
    as _i509;
import 'package:hospedale_provider_app/features/main_nurse/visits/data/repo/nurse_visits_repo.dart'
    as _i865;
import 'package:hospedale_provider_app/features/main_nurse/visits/logic/nurse_visits_cubit.dart'
    as _i679;
import 'package:hospedale_provider_app/features/notifications/data/repo/notifications_repo.dart'
    as _i279;
import 'package:hospedale_provider_app/features/notifications/logic/notifications_cubit.dart'
    as _i577;
import 'package:hospedale_provider_app/features/settings/data/repo/settings_repo.dart'
    as _i49;
import 'package:hospedale_provider_app/features/settings/logic/delete_account_cubit.dart'
    as _i482;
import 'package:hospedale_provider_app/features/shared/call/data/repo/call_repo.dart'
    as _i186;
import 'package:hospedale_provider_app/features/shared/call/logic/call_cubit.dart'
    as _i330;
import 'package:injectable/injectable.dart' as _i526;
import 'package:shared_preferences/shared_preferences.dart' as _i460;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  Future<_i174.GetIt> init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) async {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final appModule = _$AppModule();
    gh.factory<_i389.UserCubit>(() => appModule.userCubit);
    await gh.factoryAsync<_i361.Dio>(() => appModule.dio, preResolve: true);
    await gh.factoryAsync<_i460.SharedPreferences>(
      () => appModule.prefs,
      preResolve: true,
    );
    gh.lazySingleton<_i764.LocationService>(
      () => appModule.getLocationService(),
    );
    gh.lazySingleton<_i667.LocationCubit>(() => appModule.getLocationCubit());
    gh.lazySingleton<_i379.LanguageCubit>(() => appModule.getLanguageCubit());
    gh.lazySingleton<_i560.ThemeCubit>(() => appModule.getThemeCubit());
    gh.lazySingleton<_i285.SocialAuthService>(() => _i285.SocialAuthService());
    gh.lazySingleton<_i92.ApiClient>(
      () => appModule.getApiClient(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i673.ChangePasswordRepo>(
      () => _i673.ChangePasswordRepo(gh<_i92.ApiClient>()),
    );
    gh.lazySingleton<_i614.ForgetPasswordRepo>(
      () => _i614.ForgetPasswordRepo(gh<_i92.ApiClient>()),
    );
    gh.lazySingleton<_i191.LoginRepo>(
      () => _i191.LoginRepo(gh<_i92.ApiClient>()),
    );
    gh.lazySingleton<_i466.RegisterRepo>(
      () => _i466.RegisterRepo(gh<_i92.ApiClient>()),
    );
    gh.lazySingleton<_i830.ChatRepo>(
      () => _i830.ChatRepo(gh<_i92.ApiClient>()),
    );
    gh.lazySingleton<_i770.AvailabilityRepo>(
      () => _i770.AvailabilityRepo(gh<_i92.ApiClient>()),
    );
    gh.lazySingleton<_i762.CredentialsRepo>(
      () => _i762.CredentialsRepo(gh<_i92.ApiClient>()),
    );
    gh.lazySingleton<_i359.EarningsRepo>(
      () => _i359.EarningsRepo(gh<_i92.ApiClient>()),
    );
    gh.lazySingleton<_i224.AssignmentsRepo>(
      () => _i224.AssignmentsRepo(gh<_i92.ApiClient>()),
    );
    gh.lazySingleton<_i12.DoctorHomeRepo>(
      () => _i12.DoctorHomeRepo(gh<_i92.ApiClient>()),
    );
    gh.lazySingleton<_i433.MedicationAdminRepo>(
      () => _i433.MedicationAdminRepo(gh<_i92.ApiClient>()),
    );
    gh.lazySingleton<_i801.PatientDocumentationRepo>(
      () => _i801.PatientDocumentationRepo(gh<_i92.ApiClient>()),
    );
    gh.lazySingleton<_i14.SoapNoteRepo>(
      () => _i14.SoapNoteRepo(gh<_i92.ApiClient>()),
    );
    gh.lazySingleton<_i794.CarePlanRepo>(
      () => _i794.CarePlanRepo(gh<_i92.ApiClient>()),
    );
    gh.lazySingleton<_i1011.ClinicalFormsRepo>(
      () => _i1011.ClinicalFormsRepo(gh<_i92.ApiClient>()),
    );
    gh.lazySingleton<_i1062.DoctorPatientsRepo>(
      () => _i1062.DoctorPatientsRepo(gh<_i92.ApiClient>()),
    );
    gh.lazySingleton<_i682.HealthFeedRepo>(
      () => _i682.HealthFeedRepo(gh<_i92.ApiClient>()),
    );
    gh.lazySingleton<_i190.ServiceRequestsRepo>(
      () => _i190.ServiceRequestsRepo(gh<_i92.ApiClient>()),
    );
    gh.lazySingleton<_i119.DoctorProfileRepo>(
      () => _i119.DoctorProfileRepo(gh<_i92.ApiClient>()),
    );
    gh.lazySingleton<_i459.QualityScoreRepo>(
      () => _i459.QualityScoreRepo(gh<_i92.ApiClient>()),
    );
    gh.lazySingleton<_i68.ScheduleRepo>(
      () => _i68.ScheduleRepo(gh<_i92.ApiClient>()),
    );
    gh.lazySingleton<_i863.NurseProfileRepo>(
      () => _i863.NurseProfileRepo(gh<_i92.ApiClient>()),
    );
    gh.lazySingleton<_i1017.NurseJournalRepo>(
      () => _i1017.NurseJournalRepo(gh<_i92.ApiClient>()),
    );
    gh.lazySingleton<_i421.NurseDashboardRepo>(
      () => _i421.NurseDashboardRepo(gh<_i92.ApiClient>()),
    );
    gh.lazySingleton<_i865.NurseVisitsRepo>(
      () => _i865.NurseVisitsRepo(gh<_i92.ApiClient>()),
    );
    gh.lazySingleton<_i279.NotificationsRepo>(
      () => _i279.NotificationsRepo(gh<_i92.ApiClient>()),
    );
    gh.lazySingleton<_i49.SettingsRepo>(
      () => _i49.SettingsRepo(gh<_i92.ApiClient>()),
    );
    gh.lazySingleton<_i186.CallRepo>(
      () => _i186.CallRepo(gh<_i92.ApiClient>()),
    );
    gh.lazySingleton<_i127.PusherService>(
      () => _i127.PusherService(gh<_i186.CallRepo>()),
    );
    gh.factory<_i668.RegisterCubit>(
      () => _i668.RegisterCubit(gh<_i466.RegisterRepo>()),
    );
    gh.factory<_i707.HomeExtrasCubit>(
      () => _i707.HomeExtrasCubit(gh<_i12.DoctorHomeRepo>()),
    );
    gh.factory<_i812.RecentActivityCubit>(
      () => _i812.RecentActivityCubit(gh<_i12.DoctorHomeRepo>()),
    );
    gh.factory<_i769.QualityScoreCubit>(
      () => _i769.QualityScoreCubit(gh<_i459.QualityScoreRepo>()),
    );
    gh.factory<_i1066.ChangePasswordCubit>(
      () => _i1066.ChangePasswordCubit(gh<_i673.ChangePasswordRepo>()),
    );
    gh.factory<_i728.ScheduleCubit>(
      () => _i728.ScheduleCubit(gh<_i68.ScheduleRepo>()),
    );
    gh.factory<_i556.ServiceRequestCubit>(
      () => _i556.ServiceRequestCubit(gh<_i190.ServiceRequestsRepo>()),
    );
    gh.factory<_i160.DoctorHomeCubit>(
      () => _i160.DoctorHomeCubit(gh<_i12.DoctorHomeRepo>()),
    );
    gh.factory<_i941.CredentialsCubit>(
      () => _i941.CredentialsCubit(gh<_i762.CredentialsRepo>()),
    );
    gh.factory<_i509.NurseDashboardCubit>(
      () => _i509.NurseDashboardCubit(gh<_i421.NurseDashboardRepo>()),
    );
    gh.factory<_i482.DeleteAccountCubit>(
      () => _i482.DeleteAccountCubit(gh<_i49.SettingsRepo>()),
    );
    gh.factory<_i626.SoapNoteCubit>(
      () => _i626.SoapNoteCubit(gh<_i14.SoapNoteRepo>()),
    );
    gh.factory<_i21.EarningsCubit>(
      () => _i21.EarningsCubit(gh<_i359.EarningsRepo>()),
    );
    gh.factory<_i868.AvailabilityCubit>(
      () => _i868.AvailabilityCubit(gh<_i770.AvailabilityRepo>()),
    );
    gh.factory<_i923.AssignmentsCubit>(
      () => _i923.AssignmentsCubit(gh<_i224.AssignmentsRepo>()),
    );
    gh.factory<_i160.CarePlanCubit>(
      () => _i160.CarePlanCubit(gh<_i794.CarePlanRepo>()),
    );
    gh.factory<_i738.ClinicalFormsCubit>(
      () => _i738.ClinicalFormsCubit(gh<_i1011.ClinicalFormsRepo>()),
    );
    gh.factory<_i628.LoginCubit>(
      () => _i628.LoginCubit(
        gh<_i191.LoginRepo>(),
        gh<_i285.SocialAuthService>(),
      ),
    );
    gh.factory<_i535.AddChatCubit>(
      () => _i535.AddChatCubit(gh<_i830.ChatRepo>()),
    );
    gh.factory<_i415.ChatCubit>(() => _i415.ChatCubit(gh<_i830.ChatRepo>()));
    gh.factory<_i692.PatientDocumentationCubit>(
      () =>
          _i692.PatientDocumentationCubit(gh<_i801.PatientDocumentationRepo>()),
    );
    gh.factory<_i475.MedicationAdminCubit>(
      () => _i475.MedicationAdminCubit(gh<_i433.MedicationAdminRepo>()),
    );
    gh.factory<_i330.CallCubit>(
      () => _i330.CallCubit(gh<_i186.CallRepo>(), gh<_i127.PusherService>()),
    );
    gh.factory<_i679.NurseVisitsCubit>(
      () => _i679.NurseVisitsCubit(gh<_i865.NurseVisitsRepo>()),
    );
    gh.factory<_i631.NurseProfileCubit>(
      () => _i631.NurseProfileCubit(gh<_i863.NurseProfileRepo>()),
    );
    gh.factory<_i656.ForgetPasswordCubit>(
      () => _i656.ForgetPasswordCubit(gh<_i614.ForgetPasswordRepo>()),
    );
    gh.factory<_i1058.DoctorProfileCubit>(
      () => _i1058.DoctorProfileCubit(gh<_i119.DoctorProfileRepo>()),
    );
    gh.factory<_i899.NurseJournalCubit>(
      () => _i899.NurseJournalCubit(gh<_i1017.NurseJournalRepo>()),
    );
    gh.factory<_i126.DoctorPatientsCubit>(
      () => _i126.DoctorPatientsCubit(gh<_i1062.DoctorPatientsRepo>()),
    );
    gh.factory<_i978.PatientProfileCubit>(
      () => _i978.PatientProfileCubit(gh<_i1062.DoctorPatientsRepo>()),
    );
    gh.factory<_i927.HealthFeedCubit>(
      () => _i927.HealthFeedCubit(gh<_i682.HealthFeedRepo>()),
    );
    gh.factory<_i577.NotificationsCubit>(
      () => _i577.NotificationsCubit(gh<_i279.NotificationsRepo>()),
    );
    return this;
  }
}

class _$AppModule extends _i371.AppModule {}
