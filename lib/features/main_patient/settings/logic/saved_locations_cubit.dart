import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hospedale_provider_app/core/helpers/cache_helper.dart';
import 'package:hospedale_provider_app/features/main_patient/settings/data/models/saved_location_model.dart';
import 'package:hospedale_provider_app/features/main_patient/settings/data/repo/settings_repo.dart';
import 'package:hospedale_provider_app/features/main_patient/settings/logic/saved_locations_state.dart';
import 'package:injectable/injectable.dart';

@injectable
class SavedLocationsCubit extends Cubit<SavedLocationsState> {
  SavedLocationsCubit(this._settingsRepo) : super(const SavedLocationsState.initial());
  final SettingsRepo _settingsRepo;

  Future<void> getSavedLocations() async {
    emit(const SavedLocationsState.loading());
    try {
      final response = await _settingsRepo.getSavedLocations();
      if (response.status ?? false) {
        var data = response.data ?? [];
        final cachedId = await CacheHelper.getData("defaultLocationId");
        if (cachedId != null && cachedId is int) {
          final hasCachedDefault = data.any((loc) => loc.id == cachedId);
          if (hasCachedDefault) {
            data = data.map((loc) => loc.copyWith(isDefault: loc.id == cachedId)).toList();
          } else {
            final backendDefault = data.firstWhere((loc) => loc.isDefault ?? false, orElse: () => SavedLocationData());
            if (backendDefault.id != null) {
              await CacheHelper.setData("defaultLocationId", backendDefault.id);
            }
          }
        } else {
          final backendDefault = data.firstWhere((loc) => loc.isDefault ?? false, orElse: () => SavedLocationData());
          if (backendDefault.id != null) {
            await CacheHelper.setData("defaultLocationId", backendDefault.id);
          }
        }
        emit(SavedLocationsState.success(data));
      } else {
        emit(SavedLocationsState.error(message: response.message ?? "Failed to fetch saved locations"));
      }
    } catch (e) {
      emit(SavedLocationsState.error(message: e.toString()));
    }
  }

  Future<void> updateLocalDefault(int id) async {
    await CacheHelper.setData("defaultLocationId", id);
    state.maybeWhen(
      success: (locations) {
        final updatedList = locations.map((loc) => loc.copyWith(isDefault: loc.id == id)).toList();
        emit(SavedLocationsState.success(updatedList));
      },
      orElse: () {},
    );
  }

  Future<void> addSavedLocation({
    required String label,
    required String address,
    String? latitude,
    String? longitude,
    required int isDefault,
  }) async {
    emit(const SavedLocationsState.loading());
    try {
      final response = await _settingsRepo.addSavedLocation(
        label: label,
        address: address,
        latitude: latitude,
        longitude: longitude,
        isDefault: isDefault,
      );
      if (response.status ?? false) {
        if (response.data != null) {
          emit(SavedLocationsState.addSuccess(response.data!));
        } else {
          emit(const SavedLocationsState.error(message: "Response data was null"));
        }
      } else {
        emit(SavedLocationsState.error(message: response.message ?? "Failed to add saved location"));
      }
    } catch (e) {
      emit(SavedLocationsState.error(message: e.toString()));
    }
  }
}
