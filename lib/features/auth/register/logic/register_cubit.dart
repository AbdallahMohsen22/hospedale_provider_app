import 'dart:convert';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hospedale_provider_app/core/constants/cache_constants.dart';
import 'package:hospedale_provider_app/core/helpers/cache_helper.dart';
import 'package:hospedale_provider_app/core/resources/api/error_handler.dart';
import 'package:hospedale_provider_app/core/service/dio_factory.dart';
import 'package:hospedale_provider_app/core/service/fcm_service.dart';
import 'package:hospedale_provider_app/features/auth/register/data/models/register_request_body.dart';
import 'package:hospedale_provider_app/features/auth/register/data/repo/register_repo.dart';
import 'package:hospedale_provider_app/features/auth/register/logic/register_state.dart';
import 'package:injectable/injectable.dart';

@injectable
class RegisterCubit extends Cubit<RegisterState> {
  RegisterCubit(this._registerRepo) : super(const RegisterState.initial());
  final RegisterRepo _registerRepo;

  Future<void> register(RegisterRequestBody registerRequestBody) async {
    emit(const RegisterState.loading());
    try {
      final fcmToken = await FcmService.getDeviceToken();
      final updatedBody = RegisterRequestBody(
        name: registerRequestBody.name,
        email: registerRequestBody.email,
        phone: registerRequestBody.phone,
        password: registerRequestBody.password,
        passwordConfirmation: registerRequestBody.passwordConfirmation,
        role: registerRequestBody.role,
        idNumber: registerRequestBody.idNumber,
        fcmToken: fcmToken,
      );
      final response = await _registerRepo.register(updatedBody);

      if (response.status && response.data != null) {
        // Store in secure storage
        final token = response.data!.token ?? "";
        await CacheHelper.setSecuredString(
          CacheConstants.userAccessTokenKey,
          token,
        );
        await CacheHelper.setSecuredString(
          CacheConstants.userRole,
          response.data!.role ?? "",
        );
        if (response.data!.user != null) {
          await CacheHelper.setSecuredString(
            CacheConstants.userData,
            jsonEncode(response.data!.user!.toJson()),
          );
        }

        if (token.isNotEmpty) {
          await DioFactory.setTokenIntoHeaderAfterLogin(token);
          // Best-effort refresh - the register request already sent the
          // token once, this just re-syncs it now that the auth header
          // is set.
          if (fcmToken != null) {
            try {
              await _registerRepo.updateFcmToken(fcmToken);
            } catch (_) {}
          }
        }

        emit(RegisterState.success(response));
      } else {
        emit(RegisterState.error(message: response.message));
      }
    } catch (e) {
      final failure = ErrorHandler.handle(e).failure;
      emit(RegisterState.error(message: failure.message));
    }
  }
}
