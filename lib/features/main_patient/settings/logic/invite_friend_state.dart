import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hospedale_provider_app/features/main_patient/settings/data/models/invite_friend_response_model.dart';

part 'invite_friend_state.freezed.dart';

@freezed
class InviteFriendState with _$InviteFriendState {
  const factory InviteFriendState.initial() = _Initial;
  const factory InviteFriendState.loading() = Loading;
  const factory InviteFriendState.success(InviteFriendResponseModel response) = Success;
  const factory InviteFriendState.error({required String message}) = Error;
}
