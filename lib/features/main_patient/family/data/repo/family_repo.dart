import 'package:hospedale_provider_app/core/service/api_client.dart';
import 'package:hospedale_provider_app/features/main_patient/family/data/models/add_family_member_request_body.dart';
import 'package:hospedale_provider_app/features/main_patient/family/data/models/family_member_response_model.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class FamilyRepo {

  FamilyRepo(this._apiClient);
  final ApiClient _apiClient;

  Future<FamilyMemberResponseModel> getFamilyMembers() async {
    return _apiClient.getFamilyMembers();
  }

  Future<AddFamilyMemberResponseModel> addFamilyMember(
    AddFamilyMemberRequestBody body,
  ) async {
    return _apiClient.addFamilyMember(body);
  }

  Future<AddFamilyMemberResponseModel> updateFamilyMember(
    int id,
    AddFamilyMemberRequestBody body,
  ) async {
    return _apiClient.updateFamilyMember(id, body);
  }

  Future<BaseResponseModel> deleteFamilyMember(int id) async {
    return _apiClient.deleteFamilyMember(id);
  }
}
