import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hospedale_provider_app/features/main_nurse/account/data/repo/nurse_profile_repo.dart';
import 'package:hospedale_provider_app/features/main_nurse/account/logic/nurse_profile_state.dart';
import 'package:injectable/injectable.dart';

@injectable
class NurseProfileCubit extends Cubit<NurseProfileState> {
  NurseProfileCubit(this._repo) : super(const NurseProfileState.initial());
  final NurseProfileRepo _repo;

  Future<void> getProfile() async {
    emit(const NurseProfileState.profileLoading());
    try {
      final response = await _repo.getNurseProfile();
      if ((response.status ?? false) && response.data != null) {
        emit(NurseProfileState.profileSuccess(response.data!));
      } else {
        emit(
          NurseProfileState.profileError(
            response.message ?? "Failed to fetch profile",
          ),
        );
      }
    } catch (e) {
      emit(NurseProfileState.profileError(e.toString()));
    }
  }

  Future<void> updateProfile(Map<String, dynamic> body) async {
    try {
      final response = await _repo.updateNurseProfile(body);
      if ((response.status ?? false) && response.data != null) {
        emit(NurseProfileState.profileSuccess(response.data!));
      } else {
        emit(
          NurseProfileState.profileError(
            response.message ?? "Failed to update profile",
          ),
        );
      }
    } catch (e) {
      emit(NurseProfileState.profileError(e.toString()));
    }
  }

  Future<void> getShiftStatus() async {
    emit(const NurseProfileState.shiftLoading());
    try {
      final response = await _repo.getShiftStatus();
      if ((response.status ?? false) && response.data != null) {
        emit(NurseProfileState.shiftSuccess(response.data!));
      } else {
        emit(
          NurseProfileState.shiftError(
            response.message ?? "Failed to fetch shift status",
          ),
        );
      }
    } catch (e) {
      emit(NurseProfileState.shiftError(e.toString()));
    }
  }

  Future<void> clockIn(Map<String, dynamic> body) async {
    try {
      final response = await _repo.clockIn(body);
      if ((response.status ?? false) && response.data != null) {
        emit(NurseProfileState.shiftSuccess(response.data!));
      } else {
        emit(
          NurseProfileState.shiftError(
            response.message ?? "Failed to clock in",
          ),
        );
      }
    } catch (e) {
      emit(NurseProfileState.shiftError(e.toString()));
    }
  }

  Future<void> clockOut(Map<String, dynamic> body) async {
    try {
      final response = await _repo.clockOut(body);
      if ((response.status ?? false) && response.data != null) {
        emit(NurseProfileState.shiftSuccess(response.data!));
      } else {
        emit(
          NurseProfileState.shiftError(
            response.message ?? "Failed to clock out",
          ),
        );
      }
    } catch (e) {
      emit(NurseProfileState.shiftError(e.toString()));
    }
  }

  Future<void> getAvailability() async {
    emit(const NurseProfileState.availabilityLoading());
    try {
      final response = await _repo.getAvailability();
      if ((response.status ?? false) && response.data != null) {
        emit(NurseProfileState.availabilitySuccess(response.data!));
      } else {
        emit(
          NurseProfileState.availabilityError(
            response.message ?? "Failed to fetch availability",
          ),
        );
      }
    } catch (e) {
      emit(NurseProfileState.availabilityError(e.toString()));
    }
  }

  Future<void> updateAvailability(Map<String, dynamic> body) async {
    try {
      final response = await _repo.updateAvailability(body);
      if ((response.status ?? false) && response.data != null) {
        emit(NurseProfileState.availabilitySuccess(response.data!));
      } else {
        emit(
          NurseProfileState.availabilityError(
            response.message ?? "Failed to update availability",
          ),
        );
      }
    } catch (e) {
      emit(NurseProfileState.availabilityError(e.toString()));
    }
  }

  Future<void> updateEmergencyStandby({required bool enabled}) async {
    try {
      final response = await _repo.updateEmergencyStandby(enabled: enabled);
      if (response.status ?? false) {
        emit(NurseProfileState.emergencyStandbySuccess(enabled: enabled));
      } else {
        emit(
          NurseProfileState.emergencyStandbyError(
            response.message ?? "Failed to update emergency standby",
          ),
        );
      }
    } catch (e) {
      emit(NurseProfileState.emergencyStandbyError(e.toString()));
    }
  }

  Future<void> getCredentials() async {
    emit(const NurseProfileState.credentialsLoading());
    try {
      final response = await _repo.getCredentials();
      if (response.status ?? false) {
        emit(NurseProfileState.credentialsSuccess(response.data ?? []));
      } else {
        emit(
          NurseProfileState.credentialsError(
            response.message ?? "Failed to fetch credentials",
          ),
        );
      }
    } catch (e) {
      emit(NurseProfileState.credentialsError(e.toString()));
    }
  }

  Future<void> addCredential(Map<String, dynamic> body) async {
    emit(const NurseProfileState.credentialActionLoading());
    try {
      final response = await _repo.addCredential(body);
      if (response.status ?? false) {
        emit(
          NurseProfileState.credentialActionSuccess(
            response.message ?? "Credential added",
          ),
        );
        await getCredentials();
      } else {
        emit(
          NurseProfileState.credentialActionError(
            response.message ?? "Failed to add credential",
          ),
        );
      }
    } catch (e) {
      emit(NurseProfileState.credentialActionError(e.toString()));
    }
  }

  Future<void> deleteCredential(int id) async {
    emit(const NurseProfileState.credentialActionLoading());
    try {
      final response = await _repo.deleteCredential(id);
      if (response.status ?? false) {
        emit(
          NurseProfileState.credentialActionSuccess(
            response.message ?? "Credential removed",
          ),
        );
        await getCredentials();
      } else {
        emit(
          NurseProfileState.credentialActionError(
            response.message ?? "Failed to remove credential",
          ),
        );
      }
    } catch (e) {
      emit(NurseProfileState.credentialActionError(e.toString()));
    }
  }
}
