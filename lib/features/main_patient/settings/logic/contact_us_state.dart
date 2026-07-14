import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hospedale_provider_app/features/main_patient/settings/data/models/contact_us_response_model.dart';

part 'contact_us_state.freezed.dart';

@freezed
class ContactUsState with _$ContactUsState {
  const factory ContactUsState.initial() = _Initial;
  const factory ContactUsState.loading() = Loading;
  const factory ContactUsState.success(ContactUsResponseModel contactUsResponse) = Success;
  const factory ContactUsState.error({required String message}) = Error;
}
