import 'dart:io';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hospedale_provider_app/features/main_patient/settings/data/repo/settings_repo.dart';
import 'package:hospedale_provider_app/features/main_patient/settings/logic/profile_state.dart';
import 'package:injectable/injectable.dart';

@injectable
class ProfileCubit extends Cubit<ProfileState> {

  ProfileCubit(this._settingsRepo) : super(const ProfileState.initial());
  final SettingsRepo _settingsRepo;

  Future<void> getProfile() async {
    emit(const ProfileState.loading());
    try {
      final response = await _settingsRepo.getProfile();
      if (response.status ?? false) {
        emit(ProfileState.success(response));
      } else {
        emit(ProfileState.error(message: response.message ?? "Failed to fetch profile"));
      }
    } catch (e) {
      emit(ProfileState.error(message: e.toString()));
    }
  }

  Future<void> updateProfile({
    required String name,
    required String phone,
    required String bio,
    required String fcmToken,
    required String dateOfBirth,
    required String gender,
    required String bloodType,
    required String chronicConditions,
    String? address,
    double? latitude,
    double? longitude,
    String? paymentMethod,
  }) async {
    emit(const ProfileState.loading());
    try {
      final body = <String, dynamic>{
        'name': name,
        'phone': phone,
        'bio': bio,
        'fcm_token': fcmToken,
        'date_of_birth': dateOfBirth,
        'gender': gender,
        'blood_type': bloodType,
        'chronic_conditions': chronicConditions,
      };
      if (address != null && address.trim().isNotEmpty) {
        body['address'] = address.trim();
      }
      if (latitude != null) {
        body['location[latitude]'] = latitude;
      }
      if (longitude != null) {
        body['location[longitude]'] = longitude;
      }
      if (paymentMethod != null && paymentMethod.isNotEmpty) {
        body['payment_method'] = paymentMethod;
      }
      final response = await _settingsRepo.updateProfile(body);
      if (response.status ?? false) {
        emit(ProfileState.updateSuccess(response));
      } else {
        emit(ProfileState.error(message: response.message ?? "Failed to update profile"));
      }
    } catch (e) {
      emit(ProfileState.error(message: e.toString()));
    }
  }

  Future<void> verifyIdentity({
    required String idNumber,
    required String filePath,
  }) async {
    emit(const ProfileState.loading());
    try {
      final file = File(filePath);
      final response = await _settingsRepo.verifyIdentity(
        idNumber: idNumber,
        attachment: file,
      );
      if (response.status ?? false) {
        emit(ProfileState.verifyIdentitySuccess(response));
      } else {
        emit(ProfileState.error(message: response.message ?? "Failed to verify identity"));
      }
    } catch (e) {
      emit(ProfileState.error(message: e.toString()));
    }
  }
}
