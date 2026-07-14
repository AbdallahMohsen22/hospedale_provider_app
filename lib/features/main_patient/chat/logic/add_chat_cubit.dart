import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hospedale_provider_app/features/main_patient/chat/data/repos/chat_repo.dart';
import 'package:hospedale_provider_app/features/main_patient/chat/logic/add_chat_state.dart';
import 'package:injectable/injectable.dart';

@injectable
class AddChatCubit extends Cubit<AddChatState> {
  AddChatCubit(this._chatRepo) : super(const AddChatState.initial());

  final ChatRepo _chatRepo;

  Future<void> fetchMyDoctors() async {
    emit(const AddChatState.fetchDoctorsLoading());
    try {
      final response = await _chatRepo.getMyDoctors();
      if (response.status ?? false) {
        emit(AddChatState.fetchDoctorsSuccess(response.data ?? []));
      } else {
        emit(
          AddChatState.fetchDoctorsError(
            response.message ?? 'Failed to load doctors',
          ),
        );
      }
    } catch (e) {
      emit(AddChatState.fetchDoctorsError(e.toString()));
    }
  }

  Future<void> startChatWithDoctor({
    required int doctorId,
    required String message,
  }) async {
    emit(const AddChatState.startChatLoading());
    try {
      final response = await _chatRepo.startChat({
        'doctor_id': doctorId,
        'message': message,
      });
      if ((response.status ?? false) && response.data != null) {
        emit(AddChatState.startChatSuccess(response.data!));
      } else {
        emit(
          AddChatState.startChatError(
            response.message ?? 'Failed to start chat',
          ),
        );
      }
    } catch (e) {
      emit(AddChatState.startChatError(e.toString()));
    }
  }

  Future<void> startChatWithSupport({required String message}) async {
    emit(const AddChatState.startChatLoading());
    try {
      final response = await _chatRepo.startChat({
        'chat_type': 'support',
        'message': message,
      });
      if ((response.status ?? false) && response.data != null) {
        emit(AddChatState.startChatSuccess(response.data!));
      } else {
        emit(
          AddChatState.startChatError(
            response.message ?? 'Failed to start support chat',
          ),
        );
      }
    } catch (e) {
      emit(AddChatState.startChatError(e.toString()));
    }
  }
}
