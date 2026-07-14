import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hospedale_provider_app/features/main_patient/settings/data/models/saved_location_model.dart';

part 'saved_locations_state.freezed.dart';

@freezed
class SavedLocationsState with _$SavedLocationsState {
  const factory SavedLocationsState.initial() = _Initial;
  const factory SavedLocationsState.loading() = Loading;
  const factory SavedLocationsState.success(List<SavedLocationData> locations) = Success;
  const factory SavedLocationsState.addSuccess(SavedLocationData location) = AddSuccess;
  const factory SavedLocationsState.error({required String message}) = Error;
}
