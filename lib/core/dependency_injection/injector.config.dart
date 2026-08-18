// GENERATED CODE - DO NOT MODIFY BY HAND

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
import 'package:hospedale_provider_app/core/service/social_auth_service.dart'
    as _i285;
import 'package:hospedale_provider_app/core/shared/cubits/user_cubit/user_cubit.dart'
    as _i389;
import 'package:hospedale_provider_app/cubits/language_cubit/language_cubit.dart'
    as _i379;
import 'package:hospedale_provider_app/cubits/location_cubit/location_cubit.dart'
    as _i667;
import 'package:hospedale_provider_app/features/auth/login/data/repo/login_repo.dart'
    as _i191;
import 'package:hospedale_provider_app/features/auth/login/logic/login_cubit.dart'
    as _i628;
import 'package:hospedale_provider_app/features/auth/register/data/repo/register_repo.dart'
    as _i466;
import 'package:hospedale_provider_app/features/auth/register/logic/register_cubit.dart'
    as _i668;
import 'package:hospedale_provider_app/features/chat/data/repos/chat_repo.dart'
    as _i268;
import 'package:hospedale_provider_app/features/chat/logic/add_chat_cubit.dart'
    as _i725;
import 'package:hospedale_provider_app/features/chat/logic/chat_cubit.dart'
    as _i886;
import 'package:hospedale_provider_app/features/main_doctor/home/data/repo/assignments_repo.dart'
    as _i224;
import 'package:hospedale_provider_app/features/main_doctor/home/data/repo/doctor_home_repo.dart'
    as _i12;
import 'package:hospedale_provider_app/features/main_doctor/home/logic/assignments_cubit.dart'
    as _i923;
import 'package:hospedale_provider_app/features/main_doctor/credentials/data/repo/credentials_repo.dart'
    as _i447;
import 'package:hospedale_provider_app/features/main_doctor/credentials/logic/credentials_cubit.dart'
    as _i552;
import 'package:hospedale_provider_app/features/main_doctor/earnings/data/repo/earnings_repo.dart'
    as _i603;
import 'package:hospedale_provider_app/features/main_doctor/earnings/logic/earnings_cubit.dart'
    as _i314;
import 'package:hospedale_provider_app/features/main_doctor/quality_score/data/repo/quality_score_repo.dart'
    as _i212;
import 'package:hospedale_provider_app/features/main_doctor/quality_score/logic/quality_score_cubit.dart'
    as _i945;
import 'package:hospedale_provider_app/features/main_doctor/availability/data/repo/availability_repo.dart'
    as _i336;
import 'package:hospedale_provider_app/features/main_doctor/availability/logic/availability_cubit.dart'
    as _i781;
import 'package:hospedale_provider_app/features/main_doctor/patients/health_feed/data/repo/health_feed_repo.dart'
    as _i217;
import 'package:hospedale_provider_app/features/main_doctor/patients/health_feed/logic/health_feed_cubit.dart'
    as _i288;
import 'package:hospedale_provider_app/features/main_doctor/patients/care_plan/data/repo/care_plan_repo.dart'
    as _i433;
import 'package:hospedale_provider_app/features/main_doctor/patients/care_plan/logic/care_plan_cubit.dart'
    as _i594;
import 'package:hospedale_provider_app/features/main_doctor/home/soap_note/data/repo/soap_note_repo.dart'
    as _i128;
import 'package:hospedale_provider_app/features/main_doctor/home/soap_note/logic/soap_note_cubit.dart'
    as _i719;
import 'package:hospedale_provider_app/features/main_doctor/home/medication_administration/data/repo/medication_admin_repo.dart'
    as _i833;
import 'package:hospedale_provider_app/features/main_doctor/home/medication_administration/logic/medication_admin_cubit.dart'
    as _i277;
import 'package:hospedale_provider_app/features/main_doctor/patients/service_requests/data/repo/service_requests_repo.dart'
    as _i366;
import 'package:hospedale_provider_app/features/main_doctor/patients/service_requests/logic/service_request_cubit.dart'
    as _i855;
import 'package:hospedale_provider_app/features/main_doctor/home/patient_documentation/data/repo/patient_documentation_repo.dart'
    as _i498;
import 'package:hospedale_provider_app/features/main_doctor/home/patient_documentation/logic/patient_documentation_cubit.dart'
    as _i620;
import 'package:hospedale_provider_app/features/main_doctor/home/logic/doctor_home_cubit.dart'
    as _i160;
import 'package:hospedale_provider_app/features/main_doctor/home/logic/home_extras_cubit.dart'
    as _i477;
import 'package:hospedale_provider_app/features/main_doctor/home/logic/recent_activity_cubit.dart'
    as _i476;
import 'package:hospedale_provider_app/features/main_doctor/patients/clinical_forms/data/repo/clinical_forms_repo.dart'
    as _i531;
import 'package:hospedale_provider_app/features/main_doctor/patients/clinical_forms/logic/clinical_forms_cubit.dart'
    as _i842;
import 'package:hospedale_provider_app/features/main_doctor/patients/data/repo/doctor_patients_repo.dart'
    as _i1062;
import 'package:hospedale_provider_app/features/main_doctor/patients/logic/doctor_patients_cubit.dart'
    as _i126;
import 'package:hospedale_provider_app/features/main_doctor/patients/logic/patient_profile_cubit.dart'
    as _i978;
import 'package:hospedale_provider_app/features/main_doctor/profile/data/repo/doctor_profile_repo.dart'
    as _i119;
import 'package:hospedale_provider_app/features/main_doctor/profile/logic/doctor_profile_cubit.dart'
    as _i1058;
import 'package:hospedale_provider_app/features/main_doctor/schedule/data/repo/schedule_repo.dart'
    as _i68;
import 'package:hospedale_provider_app/features/main_doctor/schedule/logic/schedule_cubit.dart'
    as _i728;
import 'package:hospedale_provider_app/features/notifications/data/repo/notifications_repo.dart'
    as _i279;
import 'package:hospedale_provider_app/features/notifications/logic/notifications_cubit.dart'
    as _i577;
import 'package:hospedale_provider_app/features/settings/data/repo/settings_repo.dart'
    as _i45;
import 'package:hospedale_provider_app/features/settings/logic/delete_account_cubit.dart'
    as _i91;
import 'package:injectable/injectable.dart' as _i526;
import 'package:shared_preferences/shared_preferences.dart' as _i460;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  Future<_i174.GetIt> init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) async {
    final gh = _i526.GetItHelper(
      this,
      environment,
      environmentFilter,
    );
    final appModule = _$AppModule();
    gh.factory<_i389.UserCubit>(() => appModule.userCubit);
    await gh.factoryAsync<_i361.Dio>(
      () => appModule.dio,
      preResolve: true,
    );
    await gh.factoryAsync<_i460.SharedPreferences>(
      () => appModule.prefs,
      preResolve: true,
    );
    gh.lazySingleton<_i764.LocationService>(
      () => appModule.getLocationService(),
    );
    gh.lazySingleton<_i667.LocationCubit>(() => appModule.getLocationCubit());
    gh.lazySingleton<_i379.LanguageCubit>(() => appModule.getLanguageCubit());
    gh.lazySingleton<_i285.SocialAuthService>(() => _i285.SocialAuthService());
    gh.lazySingleton<_i92.ApiClient>(
      () => appModule.getApiClient(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i191.LoginRepo>(
      () => _i191.LoginRepo(gh<_i92.ApiClient>()),
    );
    gh.lazySingleton<_i466.RegisterRepo>(
      () => _i466.RegisterRepo(gh<_i92.ApiClient>()),
    );
    gh.lazySingleton<_i224.AssignmentsRepo>(
      () => _i224.AssignmentsRepo(gh<_i92.ApiClient>()),
    );
    gh.lazySingleton<_i12.DoctorHomeRepo>(
      () => _i12.DoctorHomeRepo(gh<_i92.ApiClient>()),
    );
    gh.lazySingleton<_i1062.DoctorPatientsRepo>(
      () => _i1062.DoctorPatientsRepo(gh<_i92.ApiClient>()),
    );
    gh.lazySingleton<_i119.DoctorProfileRepo>(
      () => _i119.DoctorProfileRepo(gh<_i92.ApiClient>()),
    );
    gh.lazySingleton<_i68.ScheduleRepo>(
      () => _i68.ScheduleRepo(gh<_i92.ApiClient>()),
    );
    gh.lazySingleton<_i268.ChatRepo>(
      () => _i268.ChatRepo(gh<_i92.ApiClient>()),
    );
    gh.lazySingleton<_i531.ClinicalFormsRepo>(
      () => _i531.ClinicalFormsRepo(gh<_i92.ApiClient>()),
    );
    gh.lazySingleton<_i45.SettingsRepo>(
      () => _i45.SettingsRepo(gh<_i92.ApiClient>()),
    );
    gh.lazySingleton<_i279.NotificationsRepo>(
      () => _i279.NotificationsRepo(gh<_i92.ApiClient>()),
    );
    gh.lazySingleton<_i603.EarningsRepo>(
      () => _i603.EarningsRepo(gh<_i92.ApiClient>()),
    );
    gh.lazySingleton<_i447.CredentialsRepo>(
      () => _i447.CredentialsRepo(gh<_i92.ApiClient>()),
    );
    gh.lazySingleton<_i212.QualityScoreRepo>(
      () => _i212.QualityScoreRepo(gh<_i92.ApiClient>()),
    );
    gh.lazySingleton<_i336.AvailabilityRepo>(
      () => _i336.AvailabilityRepo(gh<_i92.ApiClient>()),
    );
    gh.lazySingleton<_i217.HealthFeedRepo>(
      () => _i217.HealthFeedRepo(gh<_i92.ApiClient>()),
    );
    gh.lazySingleton<_i433.CarePlanRepo>(
      () => _i433.CarePlanRepo(gh<_i92.ApiClient>()),
    );
    gh.lazySingleton<_i128.SoapNoteRepo>(
      () => _i128.SoapNoteRepo(gh<_i92.ApiClient>()),
    );
    gh.lazySingleton<_i833.MedicationAdminRepo>(
      () => _i833.MedicationAdminRepo(gh<_i92.ApiClient>()),
    );
    gh.lazySingleton<_i366.ServiceRequestsRepo>(
      () => _i366.ServiceRequestsRepo(gh<_i92.ApiClient>()),
    );
    gh.lazySingleton<_i498.PatientDocumentationRepo>(
      () => _i498.PatientDocumentationRepo(gh<_i92.ApiClient>()),
    );
    gh.factory<_i668.RegisterCubit>(
      () => _i668.RegisterCubit(gh<_i466.RegisterRepo>()),
    );
    gh.factory<_i628.LoginCubit>(
      () => _i628.LoginCubit(
        gh<_i191.LoginRepo>(),
        gh<_i285.SocialAuthService>(),
      ),
    );
    gh.factory<_i160.DoctorHomeCubit>(
      () => _i160.DoctorHomeCubit(gh<_i12.DoctorHomeRepo>()),
    );
    gh.factory<_i476.RecentActivityCubit>(
      () => _i476.RecentActivityCubit(gh<_i12.DoctorHomeRepo>()),
    );
    gh.factory<_i477.HomeExtrasCubit>(
      () => _i477.HomeExtrasCubit(gh<_i12.DoctorHomeRepo>()),
    );
    gh.factory<_i725.AddChatCubit>(
      () => _i725.AddChatCubit(gh<_i268.ChatRepo>()),
    );
    gh.factory<_i886.ChatCubit>(() => _i886.ChatCubit(gh<_i268.ChatRepo>()));
    gh.factory<_i91.DeleteAccountCubit>(
      () => _i91.DeleteAccountCubit(gh<_i45.SettingsRepo>()),
    );
    gh.factory<_i842.ClinicalFormsCubit>(
      () => _i842.ClinicalFormsCubit(gh<_i531.ClinicalFormsRepo>()),
    );
    gh.factory<_i728.ScheduleCubit>(
      () => _i728.ScheduleCubit(gh<_i68.ScheduleRepo>()),
    );
    gh.factory<_i1058.DoctorProfileCubit>(
      () => _i1058.DoctorProfileCubit(gh<_i119.DoctorProfileRepo>()),
    );
    gh.factory<_i923.AssignmentsCubit>(
      () => _i923.AssignmentsCubit(gh<_i224.AssignmentsRepo>()),
    );
    gh.factory<_i577.NotificationsCubit>(
      () => _i577.NotificationsCubit(gh<_i279.NotificationsRepo>()),
    );
    gh.factory<_i126.DoctorPatientsCubit>(
      () => _i126.DoctorPatientsCubit(gh<_i1062.DoctorPatientsRepo>()),
    );
    gh.factory<_i978.PatientProfileCubit>(
      () => _i978.PatientProfileCubit(gh<_i1062.DoctorPatientsRepo>()),
    );
    gh.factory<_i314.EarningsCubit>(
      () => _i314.EarningsCubit(gh<_i603.EarningsRepo>()),
    );
    gh.factory<_i552.CredentialsCubit>(
      () => _i552.CredentialsCubit(gh<_i447.CredentialsRepo>()),
    );
    gh.factory<_i945.QualityScoreCubit>(
      () => _i945.QualityScoreCubit(gh<_i212.QualityScoreRepo>()),
    );
    gh.factory<_i781.AvailabilityCubit>(
      () => _i781.AvailabilityCubit(gh<_i336.AvailabilityRepo>()),
    );
    gh.factory<_i288.HealthFeedCubit>(
      () => _i288.HealthFeedCubit(gh<_i217.HealthFeedRepo>()),
    );
    gh.factory<_i594.CarePlanCubit>(
      () => _i594.CarePlanCubit(gh<_i433.CarePlanRepo>()),
    );
    gh.factory<_i719.SoapNoteCubit>(
      () => _i719.SoapNoteCubit(gh<_i128.SoapNoteRepo>()),
    );
    gh.factory<_i277.MedicationAdminCubit>(
      () => _i277.MedicationAdminCubit(gh<_i833.MedicationAdminRepo>()),
    );
    gh.factory<_i855.ServiceRequestCubit>(
      () => _i855.ServiceRequestCubit(gh<_i366.ServiceRequestsRepo>()),
    );
    gh.factory<_i620.PatientDocumentationCubit>(
      () =>
          _i620.PatientDocumentationCubit(gh<_i498.PatientDocumentationRepo>()),
    );
    return this;
  }
}

class _$AppModule extends _i371.AppModule {}
