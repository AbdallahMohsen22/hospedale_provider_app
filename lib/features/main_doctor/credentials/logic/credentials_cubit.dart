import 'dart:io';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hospedale_provider_app/features/main_doctor/credentials/data/repo/credentials_repo.dart';
import 'package:hospedale_provider_app/features/main_doctor/credentials/logic/credentials_state.dart';
import 'package:injectable/injectable.dart';

@injectable
class CredentialsCubit extends Cubit<CredentialsState> {
  CredentialsCubit(this._repo) : super(const CredentialsState());

  final CredentialsRepo _repo;

  Future<void> getCredentials() async {
    emit(state.copyWith(isLoading: true, clearError: true));
    try {
      final data = await _repo.getCredentials();
      emit(state.copyWith(isLoading: false, data: data));
    } catch (e) {
      emit(state.copyWith(isLoading: false, errorMessage: e.toString()));
    }
  }

  Future<void> uploadDocument(File file, String fileName) async {
    emit(state.copyWith(isUploading: true, clearError: true));
    try {
      final data = await _repo.uploadDocument(file, fileName);
      emit(state.copyWith(isUploading: false, data: data));
    } catch (e) {
      emit(state.copyWith(isUploading: false, errorMessage: e.toString()));
    }
  }
}
