import 'package:dio/dio.dart';
import 'package:hospedale_provider_app/core/service/api_client.dart';
import 'package:hospedale_provider_app/core/service/dio_factory.dart';
import 'package:hospedale_provider_app/core/service/location_service.dart';
import 'package:hospedale_provider_app/core/shared/cubits/user_cubit/user_cubit.dart';
import 'package:hospedale_provider_app/core/theme/cubit/theme_cubit.dart';
import 'package:hospedale_provider_app/cubits/language_cubit/language_cubit.dart';
import 'package:hospedale_provider_app/cubits/location_cubit/location_cubit.dart';
import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';

@module
abstract class AppModule {
  /// Cubits -> useCases -> Repos -> Services

  /// <!------ Location Service ------->
  @lazySingleton
  LocationService getLocationService() => LocationService();

  @lazySingleton
  LocationCubit getLocationCubit() => LocationCubit();

  /// <!------ Language Cubit ------->
  @lazySingleton
  LanguageCubit getLanguageCubit() => LanguageCubit();

  /// <!------ Theme Cubit ------->
  @lazySingleton
  ThemeCubit getThemeCubit() => ThemeCubit();

  /// <!------ User Cubit ------->
  @injectable
  UserCubit get userCubit => UserCubit();

  /* /// <!------ Profile ------->
  @factoryMethod
  ProfileRepository getProfileRepository(ApiClient apiClient, Dio dio) =>
      ProfileRepository(apiClient, dio);

  @injectable
  UpdateProfileCubit get updateProfileCubit => UpdateProfileCubit(
    di<ProfileRepository>(),
    di<UserCubit>(),
  );

  /// <!------ Pages ------->
  @lazySingleton
  PagesRepository get pagesRepository => PagesRepositoryImpl();

  @injectable
  AboutCubit get aboutCubit => AboutCubit(pagesRepository);

  @injectable
  PrivacyPolicyCubit get privacyPolicyCubit =>
      PrivacyPolicyCubit(pagesRepository);

  @injectable
  TermsAndConditionsCubit get termsAndConditionsCubit =>
      TermsAndConditionsCubit(pagesRepository);

  @injectable
  ContactUsCubit get contactUsCubit => ContactUsCubit(pagesRepository);

  

  /// <!------ Auth Service ------->
  @lazySingleton
  RegisterRepo getRegisterRepo(ApiClient apiClient) =>
      RegisterRepo(apiClient: apiClient);

  @injectable
  RegisterCubit getRegisterCubit(RegisterRepo registerRepo) =>
      RegisterCubit(registerRepo: registerRepo);

  @lazySingleton
  LoginRepo getLoginRepo(ApiClient apiClient) =>
      LoginRepo(apiClient);

  @injectable
  LoginCubit getLoginCubit(LoginRepo loginRepo) =>
      LoginCubit(loginRepo);


  @lazySingleton
  AccountVerificationRepo getAccountVerificationRepo(ApiClient apiClient) =>
      AccountVerificationRepo(apiClient: apiClient);

  @injectable
  AccountVerificationCubit getAccountVerificationCubit(
    AccountVerificationRepo accountVerificationRepo,
  ) => AccountVerificationCubit(
    accountVerificationRepo: accountVerificationRepo,
  );

  @injectable
  AccountVerificationTimerCubit getAccountVerificationTimerCubit() =>
      AccountVerificationTimerCubit();

  @lazySingleton
  ResendCodeRepo getResendCodeRepo(ApiClient apiClient) =>
      ResendCodeRepo(apiClient: apiClient);

  @injectable
  ResendCodeCubit getResendCodeCubit({
    required ResendCodeRepo resendCodeRepo,
  }) => ResendCodeCubit(resendCodeRepo: resendCodeRepo);

  @lazySingleton
  UpdateFcmTokenRepo getUpdateFcmTokenRepo(ApiClient apiClient) =>
      UpdateFcmTokenRepo(apiClient: apiClient);

  @lazySingleton
  ChangePasswordRepo getChangePasswordRepo(ApiClient apiClient) =>
      ChangePasswordRepo(apiClient: apiClient);

  @injectable
  ChangePasswordCubit getChangePasswordCubit(
    ChangePasswordRepo changePasswordRepo,
  ) => ChangePasswordCubit(changePasswordRepo: changePasswordRepo);

  @lazySingleton
  ForgetPasswordRepo getForgetPasswordRepo(ApiClient apiClient) =>
      ForgetPasswordRepo(apiClient: apiClient);

  @injectable
  ForgetPasswordCubit getForgetPasswordCubit(
    ForgetPasswordRepo forgetPasswordRepo,
  ) => ForgetPasswordCubit(forgetPasswordRepo: forgetPasswordRepo);

  /// <!------ Slider Service ------->
  @lazySingleton
  SliderRepo getSliderRepo(ApiClient apiClient) =>
      SliderRepo(apiClient: apiClient);

  @injectable
  SliderCubit getSliderCubit(SliderRepo sliderRepo) =>
      SliderCubit(sliderRepo: sliderRepo);

  /// <!------ Service Categories Service ------->
  @lazySingleton
  ServiceCategoriesRepo getServiceCategoriesRepo(ApiClient apiClient) =>
      ServiceCategoriesRepo(apiClient: apiClient);

  @injectable
  ServiceCategoriesCubit getServiceCategoriesCubit(
    ServiceCategoriesRepo serviceCategoriesRepo,
  ) => ServiceCategoriesCubit(serviceCategoriesRepo: serviceCategoriesRepo);

  /// <!------ Services Service ------->
  @lazySingleton
  ServicesRepo getServicesRepo(ApiClient apiClient) =>
      ServicesRepo(apiClient: apiClient);

  @injectable
  ServicesCubit getServicesCubit(ServicesRepo servicesRepo) =>
      ServicesCubit(servicesRepo: servicesRepo);

  /// <!------ Service Details Service ------->
  @lazySingleton
  ServiceDetailsRepo getServiceDetailsRepo(ApiClient apiClient) =>
      ServiceDetailsRepo(apiClient: apiClient);

  @injectable
  ServiceDetailsCubit getServiceDetailsCubit(
    ServiceDetailsRepo serviceDetailsRepo,
  ) => ServiceDetailsCubit(serviceDetailsRepo: serviceDetailsRepo);

  /// <!------ Cart Service ------->
  @lazySingleton
  CartRepo getCartRepo(ApiClient apiClient) => CartRepo(apiClient: apiClient);

  /// <!------ Orders Service ------->
  @lazySingleton
  CreateOrderRepo getCreateOrderRepo(ApiClient apiClient) =>
      CreateOrderRepo(apiClient: apiClient);

  @injectable
  CreateOrderCubit getCreateOrderCubit(CreateOrderRepo createOrderRepo) =>
      CreateOrderCubit(createOrderRepo: createOrderRepo);

  @lazySingleton
  GetOrdersRepo getGetOrdersRepo(ApiClient apiClient) =>
      GetOrdersRepo(apiClient: apiClient);

  @injectable
  OrdersCubit getOrdersCubit(GetOrdersRepo getOrdersRepo) =>
      OrdersCubit(getOrdersRepo);

  /// <!------ Personal Details ------->
  @injectable
  PersonalDetailsCubit getPersonalDetailsCubit({
    required CartRepo cartRepo,
    required ServicesRepo servicesRepo,
    required ServiceCategoriesRepo serviceCategoriesRepo,
  }) => PersonalDetailsCubit(
    cartRepo: cartRepo,
    servicesRepo: servicesRepo,
    serviceCategoriesRepo: serviceCategoriesRepo,
  );

  /// <!------ Notifications ------->
  @lazySingleton
  NotificationsRepo getNotificationsRepo(ApiClient apiClient) =>
      NotificationsRepo(apiClient: apiClient);

  @injectable
  NotificationsCubit getNotificationsCubit(
    NotificationsRepo notificationsRepo,
  ) => NotificationsCubit(notificationsRepo);

  /// <!------ Another Service Requests ------->
  @lazySingleton
  AnotherServiceRequestsRepo getAnotherServiceRequestsRepo(
    ApiClient apiClient,
  ) => AnotherServiceRequestsRepo(apiClient: apiClient);

  @injectable
  AnotherServiceRequestsCubit getAnotherServiceRequestsCubit(
    AnotherServiceRequestsRepo anotherServiceRequestsRepo,
  ) => AnotherServiceRequestsCubit(anotherServiceRequestsRepo);

  /// <!------ Loyalty Points ------->
  @lazySingleton
  LoyalityPointsRepo getLoyalityPointsRepo(ApiClient apiClient) =>
      LoyalityPointsRepo(apiClient: apiClient);

  @injectable
  LoyalityPointsCubit getLoyalityPointsCubit(
    LoyalityPointsRepo loyalityPointsRepo,
  ) => LoyalityPointsCubit(loyalityPointsRepo); */

  /// <!------ API CLIENT ------->
  @preResolve
  Future<Dio> get dio async => DioFactory.initializeDio();

  @lazySingleton
  ApiClient getApiClient(Dio dio) => ApiClient(dio);

  /// <!------ EXTERNAL ------->
  @preResolve
  Future<SharedPreferences> get prefs async => SharedPreferences.getInstance();
}
