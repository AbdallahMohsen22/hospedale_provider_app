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
import 'package:hospedale_provider_app/features/main_doctor/home/data/repo/assignments_repo.dart'
    as _i224;
import 'package:hospedale_provider_app/features/main_doctor/home/data/repo/doctor_home_repo.dart'
    as _i12;
import 'package:hospedale_provider_app/features/main_doctor/home/logic/assignments_cubit.dart'
    as _i923;
import 'package:hospedale_provider_app/features/main_doctor/home/logic/doctor_home_cubit.dart'
    as _i160;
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
import 'package:hospedale_provider_app/features/main_patient/allergies/data/repos/allergies_repo.dart'
    as _i322;
import 'package:hospedale_provider_app/features/main_patient/allergies/logic/allergies_cubit.dart'
    as _i732;
import 'package:hospedale_provider_app/features/main_patient/bookings/data/repo/bookings_repo.dart'
    as _i437;
import 'package:hospedale_provider_app/features/main_patient/bookings/logic/bookings_cubit.dart'
    as _i792;
import 'package:hospedale_provider_app/features/main_patient/chat/data/repos/chat_repo.dart'
    as _i268;
import 'package:hospedale_provider_app/features/main_patient/chat/logic/add_chat_cubit.dart'
    as _i725;
import 'package:hospedale_provider_app/features/main_patient/chat/logic/chat_cubit.dart'
    as _i886;
import 'package:hospedale_provider_app/features/main_patient/family/data/repo/family_repo.dart'
    as _i488;
import 'package:hospedale_provider_app/features/main_patient/family/logic/family_cubit.dart'
    as _i387;
import 'package:hospedale_provider_app/features/main_patient/home/data/repo/patient_home_repo.dart'
    as _i122;
import 'package:hospedale_provider_app/features/main_patient/home/logic/patient_home_cubit.dart'
    as _i648;
import 'package:hospedale_provider_app/features/main_patient/settings/data/repo/settings_repo.dart'
    as _i45;
import 'package:hospedale_provider_app/features/main_patient/settings/logic/contact_us_cubit.dart'
    as _i127;
import 'package:hospedale_provider_app/features/main_patient/settings/logic/delete_account_cubit.dart'
    as _i91;
import 'package:hospedale_provider_app/features/main_patient/settings/logic/emr_cubit.dart'
    as _i177;
import 'package:hospedale_provider_app/features/main_patient/settings/logic/feedback_cubit.dart'
    as _i407;
import 'package:hospedale_provider_app/features/main_patient/settings/logic/invite_friend_cubit.dart'
    as _i733;
import 'package:hospedale_provider_app/features/main_patient/settings/logic/medical_data_cubit.dart'
    as _i734;
import 'package:hospedale_provider_app/features/main_patient/settings/logic/medical_files_cubit.dart'
    as _i798;
import 'package:hospedale_provider_app/features/main_patient/settings/logic/profile_cubit.dart'
    as _i19;
import 'package:hospedale_provider_app/features/main_patient/settings/logic/saved_locations_cubit.dart'
    as _i142;
import 'package:hospedale_provider_app/features/main_patient/settings/logic/vitals_cubit.dart'
    as _i659;
import 'package:hospedale_provider_app/features/notifications/data/repo/notifications_repo.dart'
    as _i279;
import 'package:hospedale_provider_app/features/notifications/logic/notifications_cubit.dart'
    as _i577;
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
        () => appModule.getLocationService());
    gh.lazySingleton<_i667.LocationCubit>(() => appModule.getLocationCubit());
    gh.lazySingleton<_i379.LanguageCubit>(() => appModule.getLanguageCubit());
    gh.lazySingleton<_i285.SocialAuthService>(() => _i285.SocialAuthService());
    gh.lazySingleton<_i92.ApiClient>(
        () => appModule.getApiClient(gh<_i361.Dio>()));
    gh.lazySingleton<_i322.AllergiesRepo>(
        () => _i322.AllergiesRepo(gh<_i92.ApiClient>()));
    gh.lazySingleton<_i191.LoginRepo>(
        () => _i191.LoginRepo(gh<_i92.ApiClient>()));
    gh.lazySingleton<_i466.RegisterRepo>(
        () => _i466.RegisterRepo(gh<_i92.ApiClient>()));
    gh.lazySingleton<_i224.AssignmentsRepo>(
        () => _i224.AssignmentsRepo(gh<_i92.ApiClient>()));
    gh.lazySingleton<_i12.DoctorHomeRepo>(
        () => _i12.DoctorHomeRepo(gh<_i92.ApiClient>()));
    gh.lazySingleton<_i1062.DoctorPatientsRepo>(
        () => _i1062.DoctorPatientsRepo(gh<_i92.ApiClient>()));
    gh.lazySingleton<_i119.DoctorProfileRepo>(
        () => _i119.DoctorProfileRepo(gh<_i92.ApiClient>()));
    gh.lazySingleton<_i68.ScheduleRepo>(
        () => _i68.ScheduleRepo(gh<_i92.ApiClient>()));
    gh.lazySingleton<_i437.BookingsRepo>(
        () => _i437.BookingsRepo(gh<_i92.ApiClient>()));
    gh.lazySingleton<_i268.ChatRepo>(
        () => _i268.ChatRepo(gh<_i92.ApiClient>()));
    gh.lazySingleton<_i488.FamilyRepo>(
        () => _i488.FamilyRepo(gh<_i92.ApiClient>()));
    gh.lazySingleton<_i122.PatientHomeRepo>(
        () => _i122.PatientHomeRepo(gh<_i92.ApiClient>()));
    gh.lazySingleton<_i45.SettingsRepo>(
        () => _i45.SettingsRepo(gh<_i92.ApiClient>()));
    gh.lazySingleton<_i279.NotificationsRepo>(
        () => _i279.NotificationsRepo(gh<_i92.ApiClient>()));
    gh.factory<_i732.AllergiesCubit>(
        () => _i732.AllergiesCubit(gh<_i322.AllergiesRepo>()));
    gh.factory<_i668.RegisterCubit>(
        () => _i668.RegisterCubit(gh<_i466.RegisterRepo>()));
    gh.factory<_i628.LoginCubit>(() => _i628.LoginCubit(
          gh<_i191.LoginRepo>(),
          gh<_i285.SocialAuthService>(),
        ));
    gh.factory<_i160.DoctorHomeCubit>(
        () => _i160.DoctorHomeCubit(gh<_i12.DoctorHomeRepo>()));
    gh.factory<_i387.FamilyCubit>(
        () => _i387.FamilyCubit(gh<_i488.FamilyRepo>()));
    gh.factory<_i725.AddChatCubit>(
        () => _i725.AddChatCubit(gh<_i268.ChatRepo>()));
    gh.factory<_i886.ChatCubit>(() => _i886.ChatCubit(gh<_i268.ChatRepo>()));
    gh.factory<_i127.ContactUsCubit>(
        () => _i127.ContactUsCubit(gh<_i45.SettingsRepo>()));
    gh.factory<_i91.DeleteAccountCubit>(
        () => _i91.DeleteAccountCubit(gh<_i45.SettingsRepo>()));
    gh.factory<_i177.EmrCubit>(() => _i177.EmrCubit(gh<_i45.SettingsRepo>()));
    gh.factory<_i407.FeedbackCubit>(
        () => _i407.FeedbackCubit(gh<_i45.SettingsRepo>()));
    gh.factory<_i733.InviteFriendCubit>(
        () => _i733.InviteFriendCubit(gh<_i45.SettingsRepo>()));
    gh.factory<_i734.MedicalDataCubit>(
        () => _i734.MedicalDataCubit(gh<_i45.SettingsRepo>()));
    gh.factory<_i798.MedicalFilesCubit>(
        () => _i798.MedicalFilesCubit(gh<_i45.SettingsRepo>()));
    gh.factory<_i19.ProfileCubit>(
        () => _i19.ProfileCubit(gh<_i45.SettingsRepo>()));
    gh.factory<_i142.SavedLocationsCubit>(
        () => _i142.SavedLocationsCubit(gh<_i45.SettingsRepo>()));
    gh.factory<_i659.VitalsCubit>(
        () => _i659.VitalsCubit(gh<_i45.SettingsRepo>()));
    gh.factory<_i728.ScheduleCubit>(
        () => _i728.ScheduleCubit(gh<_i68.ScheduleRepo>()));
    gh.factory<_i648.PatientHomeCubit>(
        () => _i648.PatientHomeCubit(gh<_i122.PatientHomeRepo>()));
    gh.factory<_i1058.DoctorProfileCubit>(
        () => _i1058.DoctorProfileCubit(gh<_i119.DoctorProfileRepo>()));
    gh.factory<_i923.AssignmentsCubit>(
        () => _i923.AssignmentsCubit(gh<_i224.AssignmentsRepo>()));
    gh.factory<_i577.NotificationsCubit>(
        () => _i577.NotificationsCubit(gh<_i279.NotificationsRepo>()));
    gh.factory<_i792.BookingsCubit>(
        () => _i792.BookingsCubit(gh<_i437.BookingsRepo>()));
    gh.factory<_i126.DoctorPatientsCubit>(
        () => _i126.DoctorPatientsCubit(gh<_i1062.DoctorPatientsRepo>()));
    gh.factory<_i978.PatientProfileCubit>(
        () => _i978.PatientProfileCubit(gh<_i1062.DoctorPatientsRepo>()));
    return this;
  }
}

class _$AppModule extends _i371.AppModule {}
