// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:dio/dio.dart' as _i361;
import 'package:get_it/get_it.dart' as _i174;
import 'package:hospedale_app/core/dependency_injection/app_module.dart'
    as _i593;
import 'package:hospedale_app/core/service/api_client.dart' as _i880;
import 'package:hospedale_app/core/service/location_service.dart' as _i316;
import 'package:hospedale_app/core/service/social_auth_service.dart' as _i597;
import 'package:hospedale_app/core/shared/cubits/user_cubit/user_cubit.dart'
    as _i726;
import 'package:hospedale_app/cubits/language_cubit/language_cubit.dart'
    as _i243;
import 'package:hospedale_app/cubits/location_cubit/location_cubit.dart'
    as _i908;
import 'package:hospedale_app/features/auth/login/data/repo/login_repo.dart'
    as _i33;
import 'package:hospedale_app/features/auth/login/logic/login_cubit.dart'
    as _i387;
import 'package:hospedale_app/features/auth/register/data/repo/register_repo.dart'
    as _i249;
import 'package:hospedale_app/features/auth/register/logic/register_cubit.dart'
    as _i795;
import 'package:hospedale_app/features/main_doctor/home/data/repo/assignments_repo.dart'
    as _i83;
import 'package:hospedale_app/features/main_doctor/home/data/repo/doctor_home_repo.dart'
    as _i925;
import 'package:hospedale_app/features/main_doctor/home/logic/assignments_cubit.dart'
    as _i408;
import 'package:hospedale_app/features/main_doctor/home/logic/doctor_home_cubit.dart'
    as _i589;
import 'package:hospedale_app/features/main_doctor/patients/data/repo/doctor_patients_repo.dart'
    as _i972;
import 'package:hospedale_app/features/main_doctor/patients/logic/doctor_patients_cubit.dart'
    as _i1019;
import 'package:hospedale_app/features/main_doctor/patients/logic/patient_profile_cubit.dart'
    as _i738;
import 'package:hospedale_app/features/main_doctor/profile/data/repo/doctor_profile_repo.dart'
    as _i873;
import 'package:hospedale_app/features/main_doctor/profile/logic/doctor_profile_cubit.dart'
    as _i868;
import 'package:hospedale_app/features/main_doctor/schedule/data/repo/schedule_repo.dart'
    as _i628;
import 'package:hospedale_app/features/main_doctor/schedule/logic/schedule_cubit.dart'
    as _i1012;
import 'package:hospedale_app/features/main_patient/allergies/data/repos/allergies_repo.dart'
    as _i767;
import 'package:hospedale_app/features/main_patient/allergies/logic/allergies_cubit.dart'
    as _i609;
import 'package:hospedale_app/features/main_patient/bookings/data/repo/bookings_repo.dart'
    as _i479;
import 'package:hospedale_app/features/main_patient/bookings/logic/bookings_cubit.dart'
    as _i958;
import 'package:hospedale_app/features/main_patient/chat/data/repos/chat_repo.dart'
    as _i566;
import 'package:hospedale_app/features/main_patient/chat/logic/add_chat_cubit.dart'
    as _i519;
import 'package:hospedale_app/features/main_patient/chat/logic/chat_cubit.dart'
    as _i668;
import 'package:hospedale_app/features/main_patient/family/data/repo/family_repo.dart'
    as _i193;
import 'package:hospedale_app/features/main_patient/family/logic/family_cubit.dart'
    as _i261;
import 'package:hospedale_app/features/main_patient/home/data/repo/patient_home_repo.dart'
    as _i409;
import 'package:hospedale_app/features/main_patient/home/logic/patient_home_cubit.dart'
    as _i307;
import 'package:hospedale_app/features/main_patient/settings/data/repo/settings_repo.dart'
    as _i416;
import 'package:hospedale_app/features/main_patient/settings/logic/contact_us_cubit.dart'
    as _i20;
import 'package:hospedale_app/features/main_patient/settings/logic/delete_account_cubit.dart'
    as _i837;
import 'package:hospedale_app/features/main_patient/settings/logic/emr_cubit.dart'
    as _i189;
import 'package:hospedale_app/features/main_patient/settings/logic/feedback_cubit.dart'
    as _i232;
import 'package:hospedale_app/features/main_patient/settings/logic/invite_friend_cubit.dart'
    as _i865;
import 'package:hospedale_app/features/main_patient/settings/logic/medical_data_cubit.dart'
    as _i592;
import 'package:hospedale_app/features/main_patient/settings/logic/medical_files_cubit.dart'
    as _i932;
import 'package:hospedale_app/features/main_patient/settings/logic/profile_cubit.dart'
    as _i564;
import 'package:hospedale_app/features/main_patient/settings/logic/saved_locations_cubit.dart'
    as _i808;
import 'package:hospedale_app/features/main_patient/settings/logic/vitals_cubit.dart'
    as _i599;
import 'package:hospedale_app/features/notifications/data/repo/notifications_repo.dart'
    as _i173;
import 'package:hospedale_app/features/notifications/logic/notifications_cubit.dart'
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
    gh.factory<_i726.UserCubit>(() => appModule.userCubit);
    await gh.factoryAsync<_i361.Dio>(
      () => appModule.dio,
      preResolve: true,
    );
    await gh.factoryAsync<_i460.SharedPreferences>(
      () => appModule.prefs,
      preResolve: true,
    );
    gh.lazySingleton<_i316.LocationService>(
        () => appModule.getLocationService());
    gh.lazySingleton<_i908.LocationCubit>(() => appModule.getLocationCubit());
    gh.lazySingleton<_i243.LanguageCubit>(() => appModule.getLanguageCubit());
    gh.lazySingleton<_i597.SocialAuthService>(() => _i597.SocialAuthService());
    gh.lazySingleton<_i880.ApiClient>(
        () => appModule.getApiClient(gh<_i361.Dio>()));
    gh.lazySingleton<_i767.AllergiesRepo>(
        () => _i767.AllergiesRepo(gh<_i880.ApiClient>()));
    gh.factory<_i609.AllergiesCubit>(
        () => _i609.AllergiesCubit(gh<_i767.AllergiesRepo>()));
    gh.lazySingleton<_i33.LoginRepo>(
        () => _i33.LoginRepo(gh<_i880.ApiClient>()));
    gh.lazySingleton<_i249.RegisterRepo>(
        () => _i249.RegisterRepo(gh<_i880.ApiClient>()));
    gh.lazySingleton<_i83.AssignmentsRepo>(
        () => _i83.AssignmentsRepo(gh<_i880.ApiClient>()));
    gh.lazySingleton<_i925.DoctorHomeRepo>(
        () => _i925.DoctorHomeRepo(gh<_i880.ApiClient>()));
    gh.lazySingleton<_i972.DoctorPatientsRepo>(
        () => _i972.DoctorPatientsRepo(gh<_i880.ApiClient>()));
    gh.lazySingleton<_i873.DoctorProfileRepo>(
        () => _i873.DoctorProfileRepo(gh<_i880.ApiClient>()));
    gh.lazySingleton<_i628.ScheduleRepo>(
        () => _i628.ScheduleRepo(gh<_i880.ApiClient>()));
    gh.lazySingleton<_i479.BookingsRepo>(
        () => _i479.BookingsRepo(gh<_i880.ApiClient>()));
    gh.lazySingleton<_i566.ChatRepo>(
        () => _i566.ChatRepo(gh<_i880.ApiClient>()));
    gh.lazySingleton<_i193.FamilyRepo>(
        () => _i193.FamilyRepo(gh<_i880.ApiClient>()));
    gh.lazySingleton<_i409.PatientHomeRepo>(
        () => _i409.PatientHomeRepo(gh<_i880.ApiClient>()));
    gh.lazySingleton<_i416.SettingsRepo>(
        () => _i416.SettingsRepo(gh<_i880.ApiClient>()));
    gh.lazySingleton<_i173.NotificationsRepo>(
        () => _i173.NotificationsRepo(gh<_i880.ApiClient>()));
    gh.factory<_i958.BookingsCubit>(
        () => _i958.BookingsCubit(gh<_i479.BookingsRepo>()));
    gh.factory<_i20.ContactUsCubit>(
        () => _i20.ContactUsCubit(gh<_i416.SettingsRepo>()));
    gh.factory<_i837.DeleteAccountCubit>(
        () => _i837.DeleteAccountCubit(gh<_i416.SettingsRepo>()));
    gh.factory<_i189.EmrCubit>(() => _i189.EmrCubit(gh<_i416.SettingsRepo>()));
    gh.factory<_i232.FeedbackCubit>(
        () => _i232.FeedbackCubit(gh<_i416.SettingsRepo>()));
    gh.factory<_i865.InviteFriendCubit>(
        () => _i865.InviteFriendCubit(gh<_i416.SettingsRepo>()));
    gh.factory<_i592.MedicalDataCubit>(
        () => _i592.MedicalDataCubit(gh<_i416.SettingsRepo>()));
    gh.factory<_i564.ProfileCubit>(
        () => _i564.ProfileCubit(gh<_i416.SettingsRepo>()));
    gh.factory<_i808.SavedLocationsCubit>(
        () => _i808.SavedLocationsCubit(gh<_i416.SettingsRepo>()));
    gh.factory<_i932.MedicalFilesCubit>(
        () => _i932.MedicalFilesCubit(gh<_i416.SettingsRepo>()));
    gh.factory<_i599.VitalsCubit>(
        () => _i599.VitalsCubit(gh<_i416.SettingsRepo>()));
    gh.factory<_i408.AssignmentsCubit>(
        () => _i408.AssignmentsCubit(gh<_i83.AssignmentsRepo>()));
    gh.factory<_i1019.DoctorPatientsCubit>(
        () => _i1019.DoctorPatientsCubit(gh<_i972.DoctorPatientsRepo>()));
    gh.factory<_i738.PatientProfileCubit>(
        () => _i738.PatientProfileCubit(gh<_i972.DoctorPatientsRepo>()));
    gh.factory<_i387.LoginCubit>(() => _i387.LoginCubit(
          gh<_i33.LoginRepo>(),
          gh<_i597.SocialAuthService>(),
        ));
    gh.factory<_i795.RegisterCubit>(
        () => _i795.RegisterCubit(gh<_i249.RegisterRepo>()));
    gh.factory<_i91.NotificationsCubit>(
        () => _i91.NotificationsCubit(gh<_i173.NotificationsRepo>()));
    gh.factory<_i519.AddChatCubit>(
        () => _i519.AddChatCubit(gh<_i566.ChatRepo>()));
    gh.factory<_i668.ChatCubit>(() => _i668.ChatCubit(gh<_i566.ChatRepo>()));
    gh.factory<_i868.DoctorProfileCubit>(
        () => _i868.DoctorProfileCubit(gh<_i873.DoctorProfileRepo>()));
    gh.factory<_i589.DoctorHomeCubit>(
        () => _i589.DoctorHomeCubit(gh<_i925.DoctorHomeRepo>()));
    gh.factory<_i307.PatientHomeCubit>(
        () => _i307.PatientHomeCubit(gh<_i409.PatientHomeRepo>()));
    gh.factory<_i1012.ScheduleCubit>(
        () => _i1012.ScheduleCubit(gh<_i628.ScheduleRepo>()));
    gh.factory<_i261.FamilyCubit>(
        () => _i261.FamilyCubit(gh<_i193.FamilyRepo>()));
    return this;
  }
}

class _$AppModule extends _i593.AppModule {}
