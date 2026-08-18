// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'api_client.dart';

// **************************************************************************
// RetrofitGenerator
// **************************************************************************

// ignore_for_file: unnecessary_brace_in_string_interps,no_leading_underscores_for_local_identifiers

class _ApiClient implements ApiClient {
  _ApiClient(
    this._dio, {
    this.baseUrl,
  }) {
    baseUrl ??= 'https://admin.hospedale.com/api/v1/';
  }

  final Dio _dio;

  String? baseUrl;

  @override
  Future<LoginResponseModel> login(Map<String, dynamic> body) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final _data = <String, dynamic>{};
    _data.addAll(body);
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<LoginResponseModel>(
        Options(
              method: 'POST',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'login',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = LoginResponseModel.fromJson(_result.data!);
    return value;
  }

  @override
  Future<LoginResponseModel> loginWithGoogle(
    String googleId,
    String name,
    String email,
    String idToken,
    String dateOfBirth,
    String gender,
    String? fcmToken,
  ) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    queryParameters.removeWhere((k, v) => v == null);
    final _headers = <String, dynamic>{};
    final _data = {
      'google_id': googleId,
      'name': name,
      'email': email,
      'id_token': idToken,
      'date_of_birth': dateOfBirth,
      'gender': gender,
      'fcm_token': fcmToken,
    };
    _data.removeWhere((k, v) => v == null);
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<LoginResponseModel>(
        Options(
              method: 'POST',
              headers: _headers,
              extra: _extra,
              contentType: 'application/x-www-form-urlencoded',
            )
            .compose(
              _dio.options,
              'login/google',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = LoginResponseModel.fromJson(_result.data!);
    return value;
  }

  @override
  Future<LoginResponseModel> loginWithApple(
    String appleId,
    String name,
    String email,
    String idToken,
    String dateOfBirth,
    String gender,
    String? fcmToken,
  ) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    queryParameters.removeWhere((k, v) => v == null);
    final _headers = <String, dynamic>{};
    final _data = {
      'apple_id': appleId,
      'name': name,
      'email': email,
      'id_token': idToken,
      'date_of_birth': dateOfBirth,
      'gender': gender,
      'fcm_token': fcmToken,
    };
    _data.removeWhere((k, v) => v == null);
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<LoginResponseModel>(
        Options(
              method: 'POST',
              headers: _headers,
              extra: _extra,
              contentType: 'application/x-www-form-urlencoded',
            )
            .compose(
              _dio.options,
              'login/apple',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = LoginResponseModel.fromJson(_result.data!);
    return value;
  }

  @override
  Future<RegisterResponseModel> register(Map<String, dynamic> body) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final _data = <String, dynamic>{};
    _data.addAll(body);
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<RegisterResponseModel>(
        Options(
              method: 'POST',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'register',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = RegisterResponseModel.fromJson(_result.data!);
    return value;
  }

  @override
  Future<ChatListResponse> getChats() async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final Map<String, dynamic>? _data = null;
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<ChatListResponse>(
        Options(
              method: 'GET',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'chats',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = ChatListResponse.fromJson(_result.data!);
    return value;
  }

  @override
  Future<ChatMessagesResponse> getChatMessages(int id) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final Map<String, dynamic>? _data = null;
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<ChatMessagesResponse>(
        Options(
              method: 'GET',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'chats/${id}/msgs',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = ChatMessagesResponse.fromJson(_result.data!);
    return value;
  }

  @override
  Future<SendMessageResponse> sendMessage(Map<String, dynamic> body) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final _data = <String, dynamic>{};
    _data.addAll(body);
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<SendMessageResponse>(
        Options(
              method: 'POST',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'chats/send',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = SendMessageResponse.fromJson(_result.data!);
    return value;
  }

  @override
  Future<MyDoctorsResponse> getMyDoctors() async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final Map<String, dynamic>? _data = null;
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<MyDoctorsResponse>(
        Options(
              method: 'GET',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'patient/my-doctors',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = MyDoctorsResponse.fromJson(_result.data!);
    return value;
  }

  @override
  Future<AddChatResponse> startChat(Map<String, dynamic> body) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final _data = <String, dynamic>{};
    _data.addAll(body);
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<AddChatResponse>(
        Options(
              method: 'POST',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'add/chat',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = AddChatResponse.fromJson(_result.data!);
    return value;
  }

  @override
  Future<ClinicalFormsResponseModel> getClinicalForms() async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final Map<String, dynamic>? _data = null;
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<ClinicalFormsResponseModel>(
        Options(
              method: 'GET',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'clinical-forms',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = ClinicalFormsResponseModel.fromJson(_result.data!);
    return value;
  }

  @override
  Future<ClinicalFormResponseModel> getOneClinicalForm(int formId) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final Map<String, dynamic>? _data = null;
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<ClinicalFormResponseModel>(
        Options(
              method: 'GET',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'clinical-forms/${formId}',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = ClinicalFormResponseModel.fromJson(_result.data!);
    return value;
  }

  @override
  Future<ClinicalSubmissionsResponseModel>
  getMyClinicalFormSubmissions() async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final Map<String, dynamic>? _data = null;
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<ClinicalSubmissionsResponseModel>(
        Options(
              method: 'GET',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'clinical-forms/my-submissions',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = ClinicalSubmissionsResponseModel.fromJson(_result.data!);
    return value;
  }

  @override
  Future<ClinicalSubmissionResponseModel> getOneClinicalFormSubmission(
    int submissionId,
  ) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final Map<String, dynamic>? _data = null;
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<ClinicalSubmissionResponseModel>(
        Options(
              method: 'GET',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'clinical-forms/my-submissions/${submissionId}',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = ClinicalSubmissionResponseModel.fromJson(_result.data!);
    return value;
  }

  @override
  Future<ClinicalSubmissionResponseModel> submitClinicalForm(
    int formId,
    List<String> answers,
    String status,
  ) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final _data = {
      'answers[]': answers,
      'status': status,
    };
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<ClinicalSubmissionResponseModel>(
        Options(
              method: 'POST',
              headers: _headers,
              extra: _extra,
              contentType: 'application/x-www-form-urlencoded',
            )
            .compose(
              _dio.options,
              'clinical-forms/${formId}/submit',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = ClinicalSubmissionResponseModel.fromJson(_result.data!);
    return value;
  }

  @override
  Future<ClinicalSubmissionResponseModel> updateClinicalFormSubmission(
    int submissionId,
    List<String> answers,
    String status,
  ) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final _data = {
      'answers[]': answers,
      'status': status,
    };
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<ClinicalSubmissionResponseModel>(
        Options(
              method: 'PUT',
              headers: _headers,
              extra: _extra,
              contentType: 'application/x-www-form-urlencoded',
            )
            .compose(
              _dio.options,
              'clinical-forms/my-submissions/${submissionId}',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = ClinicalSubmissionResponseModel.fromJson(_result.data!);
    return value;
  }

  @override
  Future<BaseResponseModel> deleteClinicalFormSubmission(
    int submissionId,
  ) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final Map<String, dynamic>? _data = null;
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<BaseResponseModel>(
        Options(
              method: 'DELETE',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'clinical-forms/my-submissions/${submissionId}',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = BaseResponseModel.fromJson(_result.data!);
    return value;
  }

  @override
  Future<ProfileResponseModel> getProfile() async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final Map<String, dynamic>? _data = null;
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<ProfileResponseModel>(
        Options(
              method: 'GET',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'get-profile',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = ProfileResponseModel.fromJson(_result.data!);
    return value;
  }

  @override
  Future<ProfileResponseModel> updateProfile(Map<String, dynamic> body) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final _data = <String, dynamic>{};
    _data.addAll(body);
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<ProfileResponseModel>(
        Options(
              method: 'PUT',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'update-profile',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = ProfileResponseModel.fromJson(_result.data!);
    return value;
  }

  @override
  Future<ProfileResponseModel> verifyIdentity(
    String idNumber,
    File attachment,
  ) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final _data = FormData();
    _data.fields.add(
      MapEntry(
        'id_number',
        idNumber,
      ),
    );
    _data.files.add(
      MapEntry(
        'attachment',
        MultipartFile.fromFileSync(
          attachment.path,
          filename: attachment.path.split(Platform.pathSeparator).last,
        ),
      ),
    );
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<ProfileResponseModel>(
        Options(
              method: 'POST',
              headers: _headers,
              extra: _extra,
              contentType: 'multipart/form-data',
            )
            .compose(
              _dio.options,
              'verify-identity',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = ProfileResponseModel.fromJson(_result.data!);
    return value;
  }

  @override
  Future<DoctorStatusResponseModel> getDoctorStatus() async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final Map<String, dynamic>? _data = null;
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<DoctorStatusResponseModel>(
        Options(
              method: 'GET',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'doctor/status',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = DoctorStatusResponseModel.fromJson(_result.data!);
    return value;
  }

  @override
  Future<DoctorStatusResponseModel> updateDoctorStatus(String status) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final _data = {'status': status};
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<DoctorStatusResponseModel>(
        Options(
              method: 'PUT',
              headers: _headers,
              extra: _extra,
              contentType: 'application/x-www-form-urlencoded',
            )
            .compose(
              _dio.options,
              'doctor/status',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = DoctorStatusResponseModel.fromJson(_result.data!);
    return value;
  }

  @override
  Future<DoctorStatisticsResponseModel> getDoctorStatistics() async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final Map<String, dynamic>? _data = null;
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<DoctorStatisticsResponseModel>(
        Options(
              method: 'GET',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'doctor/statistics',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = DoctorStatisticsResponseModel.fromJson(_result.data!);
    return value;
  }

  @override
  Future<DoctorProfileResponseModel> getDoctorProfile() async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final Map<String, dynamic>? _data = null;
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<DoctorProfileResponseModel>(
        Options(
              method: 'GET',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'doctor/profile',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = DoctorProfileResponseModel.fromJson(_result.data!);
    return value;
  }

  @override
  Future<DoctorPatientsResponseModel> getDoctorPatients() async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final Map<String, dynamic>? _data = null;
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<DoctorPatientsResponseModel>(
        Options(
              method: 'GET',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'doctor/patients',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = DoctorPatientsResponseModel.fromJson(_result.data!);
    return value;
  }

  @override
  Future<DoctorPatientsResponseModel> searchPatients(String query) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{r'q': query};
    final _headers = <String, dynamic>{};
    final Map<String, dynamic>? _data = null;
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<DoctorPatientsResponseModel>(
        Options(
              method: 'GET',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'doctor/patients/search?q',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = DoctorPatientsResponseModel.fromJson(_result.data!);
    return value;
  }

  @override
  Future<DoctorPatientProfileResponseModel> getDoctorPatientProfile(
    int id,
  ) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final Map<String, dynamic>? _data = null;
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<DoctorPatientProfileResponseModel>(
        Options(
              method: 'GET',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'doctor/patients/${id}',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = DoctorPatientProfileResponseModel.fromJson(_result.data!);
    return value;
  }

  @override
  Future<ScheduleResponseModel> getDoctorSchedule() async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final Map<String, dynamic>? _data = null;
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<ScheduleResponseModel>(
        Options(
              method: 'GET',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'doctor/schedule',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = ScheduleResponseModel.fromJson(_result.data!);
    return value;
  }

  @override
  Future<AddSlotsResponseModel> addDoctorSlots(AddSlotsRequestBody body) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final _data = <String, dynamic>{};
    _data.addAll(body.toJson());
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<AddSlotsResponseModel>(
        Options(
              method: 'POST',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'doctor/slots',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = AddSlotsResponseModel.fromJson(_result.data!);
    return value;
  }

  @override
  Future<BaseResponseModel> deleteDoctorSlot(int id) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final Map<String, dynamic>? _data = null;
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<BaseResponseModel>(
        Options(
              method: 'DELETE',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'doctor/slots/${id}',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = BaseResponseModel.fromJson(_result.data!);
    return value;
  }

  @override
  Future<GetNotificationsResponseModel> getNotifications(int page) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{r'page': page};
    final _headers = <String, dynamic>{};
    final Map<String, dynamic>? _data = null;
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<GetNotificationsResponseModel>(
        Options(
              method: 'GET',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'notifications',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = GetNotificationsResponseModel.fromJson(_result.data!);
    return value;
  }

  @override
  Future<BaseResponseModel> deleteNotification(String id) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final Map<String, dynamic>? _data = null;
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<BaseResponseModel>(
        Options(
              method: 'DELETE',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'notification/${id}',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = BaseResponseModel.fromJson(_result.data!);
    return value;
  }

  @override
  Future<NotificationsMarkedAsReadResponseModel>
  markNotificationsAsRead() async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final Map<String, dynamic>? _data = null;
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<NotificationsMarkedAsReadResponseModel>(
        Options(
              method: 'PATCH',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'notifications/read',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = NotificationsMarkedAsReadResponseModel.fromJson(
      _result.data!,
    );
    return value;
  }

  @override
  Future<AvailableAssignmentsResponseModel> getAvailableAssignments() async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final Map<String, dynamic>? _data = null;
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<AvailableAssignmentsResponseModel>(
        Options(
              method: 'GET',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'available-assignments',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = AvailableAssignmentsResponseModel.fromJson(_result.data!);
    return value;
  }

  @override
  Future<ActiveAssignmentResponseModel> getActiveAssignment() async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final Map<String, dynamic>? _data = null;
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<ActiveAssignmentResponseModel>(
        Options(
              method: 'GET',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'active-assignment',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = ActiveAssignmentResponseModel.fromJson(_result.data!);
    return value;
  }

  @override
  Future<AcceptAssignmentResponseModel> acceptAssignment(
    Map<String, dynamic> body,
  ) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final _data = <String, dynamic>{};
    _data.addAll(body);
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<AcceptAssignmentResponseModel>(
        Options(
              method: 'POST',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'accept-assignment',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = AcceptAssignmentResponseModel.fromJson(_result.data!);
    return value;
  }

  @override
  Future<AcceptAssignmentResponseModel> declineAssignment(
    Map<String, dynamic> body,
  ) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final _data = <String, dynamic>{};
    _data.addAll(body);
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<AcceptAssignmentResponseModel>(
        Options(
              method: 'POST',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'decline-assignment',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = AcceptAssignmentResponseModel.fromJson(_result.data!);
    return value;
  }

  @override
  Future<VisitDetailsResponseModel> getVisitDetails(int id) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final Map<String, dynamic>? _data = null;
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<VisitDetailsResponseModel>(
        Options(
              method: 'GET',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'doctor/visits/${id}',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = VisitDetailsResponseModel.fromJson(_result.data!);
    return value;
  }

  @override
  Future<VisitArriveResponseModel> markAsArrived(
    int id,
    Map<String, dynamic> body,
  ) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final _data = <String, dynamic>{};
    _data.addAll(body);
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<VisitArriveResponseModel>(
        Options(
              method: 'PATCH',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'doctor/visits/${id}/arrive',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = VisitArriveResponseModel.fromJson(_result.data!);
    return value;
  }

  @override
  Future<VisitStartResponseModel> startTreatment(int id) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final Map<String, dynamic>? _data = null;
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<VisitStartResponseModel>(
        Options(
              method: 'PATCH',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'doctor/visits/${id}/start',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = VisitStartResponseModel.fromJson(_result.data!);
    return value;
  }

  @override
  Future<VisitCompleteResponseModel> completeTreatment(int id) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final Map<String, dynamic>? _data = null;
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<VisitCompleteResponseModel>(
        Options(
              method: 'PATCH',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'doctor/visits/${id}/complete',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = VisitCompleteResponseModel.fromJson(_result.data!);
    return value;
  }

  @override
  Future<VisitTrackingResponseModel> getVisitTracking(int id) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final Map<String, dynamic>? _data = null;
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<VisitTrackingResponseModel>(
        Options(
              method: 'GET',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'doctor/visits/${id}/tracking',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = VisitTrackingResponseModel.fromJson(_result.data!);
    return value;
  }

  @override
  Future<VisitVitalsResponseModel> recordVitals(
    int id,
    Map<String, dynamic> body,
  ) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final _data = <String, dynamic>{};
    _data.addAll(body);
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<VisitVitalsResponseModel>(
        Options(
              method: 'POST',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'doctor/visits/${id}/vitals',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = VisitVitalsResponseModel.fromJson(_result.data!);
    return value;
  }

  @override
  Future<VisitReportResponseModel> submitReport(
    int id,
    Map<String, dynamic> body,
  ) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final _data = <String, dynamic>{};
    _data.addAll(body);
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<VisitReportResponseModel>(
        Options(
              method: 'POST',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'doctor/visits/${id}/report',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = VisitReportResponseModel.fromJson(_result.data!);
    return value;
  }

  @override
  Future<BaseResponseModel> deleteAccount() async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final Map<String, dynamic>? _data = null;
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<BaseResponseModel>(
        Options(
              method: 'POST',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'delete-account',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = BaseResponseModel.fromJson(_result.data!);
    return value;
  }

  @override
  Future<BaseResponseModel> logout() async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final Map<String, dynamic>? _data = null;
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<BaseResponseModel>(
        Options(
              method: 'POST',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'logout',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = BaseResponseModel.fromJson(_result.data!);
    return value;
  }

  @override
  Future<Map<String, dynamic>> getActiveCase() async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final Map<String, dynamic>? _data = null;
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<Map<String, dynamic>>(
        Options(
              method: 'GET',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'doctor/active-case',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = _result.data!;
    return value;
  }

  @override
  Future<Map<String, dynamic>> getAiInsights() async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final Map<String, dynamic>? _data = null;
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<Map<String, dynamic>>(
        Options(
              method: 'GET',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'doctor/ai-insights',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = _result.data!;
    return value;
  }

  @override
  Future<Map<String, dynamic>> getLiveArea() async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final Map<String, dynamic>? _data = null;
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<Map<String, dynamic>>(
        Options(
              method: 'GET',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'doctor/live-area',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = _result.data!;
    return value;
  }

  @override
  Future<Map<String, dynamic>> getWellness() async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final Map<String, dynamic>? _data = null;
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<Map<String, dynamic>>(
        Options(
              method: 'GET',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'doctor/wellness',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = _result.data!;
    return value;
  }

  @override
  Future<Map<String, dynamic>> getRewards() async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final Map<String, dynamic>? _data = null;
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<Map<String, dynamic>>(
        Options(
              method: 'GET',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'doctor/rewards',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = _result.data!;
    return value;
  }

  @override
  Future<Map<String, dynamic>> redeemReward(Map<String, dynamic> body) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final _data = <String, dynamic>{};
    _data.addAll(body);
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<Map<String, dynamic>>(
        Options(
              method: 'POST',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'doctor/rewards/redeem',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = _result.data!;
    return value;
  }

  @override
  Future<Map<String, dynamic>> getPriorityAlerts() async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final Map<String, dynamic>? _data = null;
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<Map<String, dynamic>>(
        Options(
              method: 'GET',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'doctor/priority-alerts',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = _result.data!;
    return value;
  }

  @override
  Future<BaseResponseModel> markAllAlertsRead() async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final Map<String, dynamic>? _data = null;
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<BaseResponseModel>(
        Options(
              method: 'PATCH',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'doctor/priority-alerts/mark-all-read',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = BaseResponseModel.fromJson(_result.data!);
    return value;
  }

  @override
  Future<BaseResponseModel> dismissAlert(int id) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final Map<String, dynamic>? _data = null;
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<BaseResponseModel>(
        Options(
              method: 'PATCH',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'doctor/priority-alerts/${id}/dismiss',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = BaseResponseModel.fromJson(_result.data!);
    return value;
  }

  @override
  Future<BaseResponseModel> dispatchEmergency(Map<String, dynamic> body) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final _data = <String, dynamic>{};
    _data.addAll(body);
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<BaseResponseModel>(
        Options(
              method: 'POST',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'emergency/dispatch',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = BaseResponseModel.fromJson(_result.data!);
    return value;
  }

  @override
  Future<Map<String, dynamic>> getUnreadNotificationsCount() async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final Map<String, dynamic>? _data = null;
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<Map<String, dynamic>>(
        Options(
              method: 'GET',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'notifications/unread-count',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = _result.data!;
    return value;
  }

  @override
  Future<BaseResponseModel> markNotificationAsRead(String id) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final Map<String, dynamic>? _data = null;
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<BaseResponseModel>(
        Options(
              method: 'POST',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'notifications/${id}/read',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = BaseResponseModel.fromJson(_result.data!);
    return value;
  }

  @override
  Future<Map<String, dynamic>> getEarnings() async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final Map<String, dynamic>? _data = null;
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<Map<String, dynamic>>(
        Options(
              method: 'GET',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'doctor/earnings',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = _result.data!;
    return value;
  }

  @override
  Future<Map<String, dynamic>> getEarningsWeeklyChart() async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final Map<String, dynamic>? _data = null;
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<Map<String, dynamic>>(
        Options(
              method: 'GET',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'doctor/earnings/weekly-chart',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = _result.data!;
    return value;
  }

  @override
  Future<Map<String, dynamic>> getPayoutMethods() async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final Map<String, dynamic>? _data = null;
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<Map<String, dynamic>>(
        Options(
              method: 'GET',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'doctor/payout-methods',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = _result.data!;
    return value;
  }

  @override
  Future<Map<String, dynamic>> addPayoutMethod(
    Map<String, dynamic> body,
  ) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final _data = <String, dynamic>{};
    _data.addAll(body);
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<Map<String, dynamic>>(
        Options(
              method: 'POST',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'doctor/payout-methods',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = _result.data!;
    return value;
  }

  @override
  Future<BaseResponseModel> deletePayoutMethod(String id) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final Map<String, dynamic>? _data = null;
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<BaseResponseModel>(
        Options(
              method: 'DELETE',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'doctor/payout-methods/${id}',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = BaseResponseModel.fromJson(_result.data!);
    return value;
  }

  @override
  Future<Map<String, dynamic>> requestPayout(Map<String, dynamic> body) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final _data = <String, dynamic>{};
    _data.addAll(body);
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<Map<String, dynamic>>(
        Options(
              method: 'POST',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'doctor/payout-requests',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = _result.data!;
    return value;
  }

  @override
  Future<Map<String, dynamic>> getTransactions() async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final Map<String, dynamic>? _data = null;
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<Map<String, dynamic>>(
        Options(
              method: 'GET',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'doctor/transactions',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = _result.data!;
    return value;
  }

  @override
  Future<Map<String, dynamic>> getPendingPayments() async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final Map<String, dynamic>? _data = null;
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<Map<String, dynamic>>(
        Options(
              method: 'GET',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'doctor/pending-payments',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = _result.data!;
    return value;
  }

  @override
  Future<Map<String, dynamic>> getCredentials() async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final Map<String, dynamic>? _data = null;
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<Map<String, dynamic>>(
        Options(
              method: 'GET',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'doctor/credentials',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = _result.data!;
    return value;
  }

  @override
  Future<Map<String, dynamic>> addCredential(
    String type,
    String name,
    String? expiryDate,
    File attachment,
  ) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final _data = FormData();
    _data.fields.add(
      MapEntry(
        'type',
        type,
      ),
    );
    _data.fields.add(
      MapEntry(
        'name',
        name,
      ),
    );
    if (expiryDate != null) {
      _data.fields.add(
        MapEntry(
          'expiry_date',
          expiryDate,
        ),
      );
    }
    _data.files.add(
      MapEntry(
        'attachment',
        MultipartFile.fromFileSync(
          attachment.path,
          filename: attachment.path.split(Platform.pathSeparator).last,
        ),
      ),
    );
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<Map<String, dynamic>>(
        Options(
              method: 'POST',
              headers: _headers,
              extra: _extra,
              contentType: 'multipart/form-data',
            )
            .compose(
              _dio.options,
              'doctor/credentials',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = _result.data!;
    return value;
  }

  @override
  Future<BaseResponseModel> deleteCredential(int id) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final Map<String, dynamic>? _data = null;
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<BaseResponseModel>(
        Options(
              method: 'DELETE',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'doctor/credentials/${id}',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = BaseResponseModel.fromJson(_result.data!);
    return value;
  }

  @override
  Future<Map<String, dynamic>> getCredentialsHistory() async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final Map<String, dynamic>? _data = null;
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<Map<String, dynamic>>(
        Options(
              method: 'GET',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'doctor/credentials/history',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = _result.data!;
    return value;
  }

  @override
  Future<Map<String, dynamic>> getCredentialsReport() async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final Map<String, dynamic>? _data = null;
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<Map<String, dynamic>>(
        Options(
              method: 'GET',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'doctor/credentials/report',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = _result.data!;
    return value;
  }

  @override
  Future<Map<String, dynamic>> getQualityScore() async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final Map<String, dynamic>? _data = null;
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<Map<String, dynamic>>(
        Options(
              method: 'GET',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'doctor/quality-score',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = _result.data!;
    return value;
  }

  @override
  Future<Map<String, dynamic>> getWeeklyGoals() async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final Map<String, dynamic>? _data = null;
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<Map<String, dynamic>>(
        Options(
              method: 'GET',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'doctor/weekly-goals',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = _result.data!;
    return value;
  }

  @override
  Future<Map<String, dynamic>> updateWeeklyGoals(
    Map<String, dynamic> body,
  ) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final _data = <String, dynamic>{};
    _data.addAll(body);
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<Map<String, dynamic>>(
        Options(
              method: 'PUT',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'doctor/weekly-goals',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = _result.data!;
    return value;
  }

  @override
  Future<Map<String, dynamic>> getReviews() async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final Map<String, dynamic>? _data = null;
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<Map<String, dynamic>>(
        Options(
              method: 'GET',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'doctor/reviews',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = _result.data!;
    return value;
  }

  @override
  Future<Map<String, dynamic>> getPerformanceTrend() async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final Map<String, dynamic>? _data = null;
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<Map<String, dynamic>>(
        Options(
              method: 'GET',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'doctor/performance-trend',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = _result.data!;
    return value;
  }

  @override
  Future<Map<String, dynamic>> getAvailability() async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final Map<String, dynamic>? _data = null;
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<Map<String, dynamic>>(
        Options(
              method: 'GET',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'doctor/availability',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = _result.data!;
    return value;
  }

  @override
  Future<Map<String, dynamic>> updateAvailability(
    Map<String, dynamic> body,
  ) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final _data = <String, dynamic>{};
    _data.addAll(body);
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<Map<String, dynamic>>(
        Options(
              method: 'POST',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'doctor/availability',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = _result.data!;
    return value;
  }

  @override
  Future<Map<String, dynamic>> getBreaks() async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final Map<String, dynamic>? _data = null;
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<Map<String, dynamic>>(
        Options(
              method: 'GET',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'doctor/breaks',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = _result.data!;
    return value;
  }

  @override
  Future<Map<String, dynamic>> addBreak(Map<String, dynamic> body) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final _data = <String, dynamic>{};
    _data.addAll(body);
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<Map<String, dynamic>>(
        Options(
              method: 'POST',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'doctor/breaks',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = _result.data!;
    return value;
  }

  @override
  Future<Map<String, dynamic>> updateBreak(
    int id,
    Map<String, dynamic> body,
  ) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final _data = <String, dynamic>{};
    _data.addAll(body);
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<Map<String, dynamic>>(
        Options(
              method: 'PUT',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'doctor/breaks/${id}',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = _result.data!;
    return value;
  }

  @override
  Future<BaseResponseModel> deleteBreak(int id) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final Map<String, dynamic>? _data = null;
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<BaseResponseModel>(
        Options(
              method: 'DELETE',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'doctor/breaks/${id}',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = BaseResponseModel.fromJson(_result.data!);
    return value;
  }

  @override
  Future<Map<String, dynamic>> getTimeOff() async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final Map<String, dynamic>? _data = null;
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<Map<String, dynamic>>(
        Options(
              method: 'GET',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'doctor/time-off',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = _result.data!;
    return value;
  }

  @override
  Future<Map<String, dynamic>> addTimeOff(Map<String, dynamic> body) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final _data = <String, dynamic>{};
    _data.addAll(body);
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<Map<String, dynamic>>(
        Options(
              method: 'POST',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'doctor/time-off',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = _result.data!;
    return value;
  }

  @override
  Future<BaseResponseModel> deleteTimeOff(int id) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final Map<String, dynamic>? _data = null;
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<BaseResponseModel>(
        Options(
              method: 'DELETE',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'doctor/time-off/${id}',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = BaseResponseModel.fromJson(_result.data!);
    return value;
  }

  @override
  Future<Map<String, dynamic>> getCoverage() async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final Map<String, dynamic>? _data = null;
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<Map<String, dynamic>>(
        Options(
              method: 'GET',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'doctor/coverage',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = _result.data!;
    return value;
  }

  @override
  Future<Map<String, dynamic>> updateCoverage(Map<String, dynamic> body) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final _data = <String, dynamic>{};
    _data.addAll(body);
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<Map<String, dynamic>>(
        Options(
              method: 'PUT',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'doctor/coverage',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = _result.data!;
    return value;
  }

  @override
  Future<Map<String, dynamic>> getDaySummary() async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final Map<String, dynamic>? _data = null;
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<Map<String, dynamic>>(
        Options(
              method: 'GET',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'doctor/day-summary',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = _result.data!;
    return value;
  }

  @override
  Future<Map<String, dynamic>> getPatientConditions(int id) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final Map<String, dynamic>? _data = null;
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<Map<String, dynamic>>(
        Options(
              method: 'GET',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'doctor/patients/${id}/conditions',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = _result.data!;
    return value;
  }

  @override
  Future<Map<String, dynamic>> addPatientCondition(
    int id,
    Map<String, dynamic> body,
  ) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final _data = <String, dynamic>{};
    _data.addAll(body);
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<Map<String, dynamic>>(
        Options(
              method: 'POST',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'doctor/patients/${id}/conditions',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = _result.data!;
    return value;
  }

  @override
  Future<BaseResponseModel> deletePatientCondition(
    int id,
    int conditionId,
  ) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final Map<String, dynamic>? _data = null;
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<BaseResponseModel>(
        Options(
              method: 'DELETE',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'doctor/patients/${id}/conditions/${conditionId}',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = BaseResponseModel.fromJson(_result.data!);
    return value;
  }

  @override
  Future<Map<String, dynamic>> getPatientMedications(int id) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final Map<String, dynamic>? _data = null;
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<Map<String, dynamic>>(
        Options(
              method: 'GET',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'doctor/patients/${id}/medications',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = _result.data!;
    return value;
  }

  @override
  Future<Map<String, dynamic>> getPatientEmergencyContact(int id) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final Map<String, dynamic>? _data = null;
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<Map<String, dynamic>>(
        Options(
              method: 'GET',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'doctor/patients/${id}/emergency-contact',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = _result.data!;
    return value;
  }

  @override
  Future<Map<String, dynamic>> getPatientConsents(int id) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final Map<String, dynamic>? _data = null;
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<Map<String, dynamic>>(
        Options(
              method: 'GET',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'doctor/patients/${id}/consents',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = _result.data!;
    return value;
  }

  @override
  Future<Map<String, dynamic>> getPatientVitalsHistory(int id) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final Map<String, dynamic>? _data = null;
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<Map<String, dynamic>>(
        Options(
              method: 'GET',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'doctor/patients/${id}/vitals-history',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = _result.data!;
    return value;
  }

  @override
  Future<Map<String, dynamic>> getPatientAiFlags(int id) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final Map<String, dynamic>? _data = null;
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<Map<String, dynamic>>(
        Options(
              method: 'GET',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'doctor/patients/${id}/ai-flags',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = _result.data!;
    return value;
  }

  @override
  Future<Map<String, dynamic>> getPatientSharedFiles(int id) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final Map<String, dynamic>? _data = null;
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<Map<String, dynamic>>(
        Options(
              method: 'GET',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'doctor/patients/${id}/shared-files',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = _result.data!;
    return value;
  }

  @override
  Future<Map<String, dynamic>> getPatientNotes(int id) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final Map<String, dynamic>? _data = null;
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<Map<String, dynamic>>(
        Options(
              method: 'GET',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'doctor/patients/${id}/notes',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = _result.data!;
    return value;
  }

  @override
  Future<Map<String, dynamic>> addPatientNote(
    int id,
    Map<String, dynamic> body,
  ) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final _data = <String, dynamic>{};
    _data.addAll(body);
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<Map<String, dynamic>>(
        Options(
              method: 'POST',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'doctor/patients/${id}/notes',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = _result.data!;
    return value;
  }

  @override
  Future<Map<String, dynamic>> updatePatientNote(
    int id,
    int noteId,
    Map<String, dynamic> body,
  ) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final _data = <String, dynamic>{};
    _data.addAll(body);
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<Map<String, dynamic>>(
        Options(
              method: 'PUT',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'doctor/patients/${id}/notes/${noteId}',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = _result.data!;
    return value;
  }

  @override
  Future<BaseResponseModel> deletePatientNote(
    int id,
    int noteId,
  ) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final Map<String, dynamic>? _data = null;
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<BaseResponseModel>(
        Options(
              method: 'DELETE',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'doctor/patients/${id}/notes/${noteId}',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = BaseResponseModel.fromJson(_result.data!);
    return value;
  }

  @override
  Future<BaseResponseModel> markMedicationTaken(
    int id,
    int medicationId,
  ) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final Map<String, dynamic>? _data = null;
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<BaseResponseModel>(
        Options(
              method: 'POST',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'doctor/patients/${id}/medications/${medicationId}/mark-taken',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = BaseResponseModel.fromJson(_result.data!);
    return value;
  }

  @override
  Future<BaseResponseModel> skipMedication(
    int id,
    int medicationId,
  ) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final Map<String, dynamic>? _data = null;
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<BaseResponseModel>(
        Options(
              method: 'POST',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'doctor/patients/${id}/medications/${medicationId}/skip',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = BaseResponseModel.fromJson(_result.data!);
    return value;
  }

  @override
  Future<Map<String, dynamic>> getPatientTimeline(int id) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final Map<String, dynamic>? _data = null;
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<Map<String, dynamic>>(
        Options(
              method: 'GET',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'emr/patients/${id}/timeline',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = _result.data!;
    return value;
  }

  @override
  Future<Map<String, dynamic>> getPatientCarePlans(int id) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final Map<String, dynamic>? _data = null;
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<Map<String, dynamic>>(
        Options(
              method: 'GET',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'emr/patients/${id}/care-plans',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = _result.data!;
    return value;
  }

  @override
  Future<Map<String, dynamic>> addPatientCarePlan(
    int id,
    Map<String, dynamic> body,
  ) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final _data = <String, dynamic>{};
    _data.addAll(body);
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<Map<String, dynamic>>(
        Options(
              method: 'POST',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'emr/patients/${id}/care-plans',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = _result.data!;
    return value;
  }

  @override
  Future<Map<String, dynamic>> getVisitLabRequests(int id) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final Map<String, dynamic>? _data = null;
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<Map<String, dynamic>>(
        Options(
              method: 'GET',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'doctor/visits/${id}/lab-requests',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = _result.data!;
    return value;
  }

  @override
  Future<Map<String, dynamic>> submitVisitLabRequest(
    int id,
    Map<String, dynamic> body,
  ) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final _data = <String, dynamic>{};
    _data.addAll(body);
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<Map<String, dynamic>>(
        Options(
              method: 'POST',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'doctor/visits/${id}/lab-requests',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = _result.data!;
    return value;
  }

  @override
  Future<Map<String, dynamic>> getVisitRadiologyRequests(int id) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final Map<String, dynamic>? _data = null;
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<Map<String, dynamic>>(
        Options(
              method: 'GET',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'doctor/visits/${id}/radiology-requests',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = _result.data!;
    return value;
  }

  @override
  Future<Map<String, dynamic>> submitVisitRadiologyRequest(
    int id,
    Map<String, dynamic> body,
  ) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final _data = <String, dynamic>{};
    _data.addAll(body);
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<Map<String, dynamic>>(
        Options(
              method: 'POST',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'doctor/visits/${id}/radiology-requests',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = _result.data!;
    return value;
  }

  @override
  Future<Map<String, dynamic>> getLabTestsCatalogue() async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final Map<String, dynamic>? _data = null;
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<Map<String, dynamic>>(
        Options(
              method: 'GET',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'lab-tests/catalogue',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = _result.data!;
    return value;
  }

  @override
  Future<Map<String, dynamic>> getRadiologyScanTypes() async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final Map<String, dynamic>? _data = null;
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<Map<String, dynamic>>(
        Options(
              method: 'GET',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'radiology/scan-types',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = _result.data!;
    return value;
  }

  @override
  Future<Map<String, dynamic>> getRadiologyAnatomicalRegions() async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final Map<String, dynamic>? _data = null;
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<Map<String, dynamic>>(
        Options(
              method: 'GET',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'radiology/anatomical-regions',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = _result.data!;
    return value;
  }

  @override
  Future<Map<String, dynamic>> generateSoapNote(
    Map<String, dynamic> body,
  ) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final _data = <String, dynamic>{};
    _data.addAll(body);
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<Map<String, dynamic>>(
        Options(
              method: 'POST',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'ai/soap-note/generate',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = _result.data!;
    return value;
  }

  @override
  Future<Map<String, dynamic>> getVisitSoapNote(int id) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final Map<String, dynamic>? _data = null;
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<Map<String, dynamic>>(
        Options(
              method: 'GET',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'doctor/visits/${id}/soap-note',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = _result.data!;
    return value;
  }

  @override
  Future<Map<String, dynamic>> updateVisitSoapNote(
    int id,
    Map<String, dynamic> body,
  ) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final _data = <String, dynamic>{};
    _data.addAll(body);
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<Map<String, dynamic>>(
        Options(
              method: 'PUT',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'doctor/visits/${id}/soap-note',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = _result.data!;
    return value;
  }

  @override
  Future<Map<String, dynamic>> finalizeVisitSoapNote(int id) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final Map<String, dynamic>? _data = null;
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<Map<String, dynamic>>(
        Options(
              method: 'POST',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'doctor/visits/${id}/soap-note/finalize',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = _result.data!;
    return value;
  }

  @override
  Future<Map<String, dynamic>> getDdxSuggestions(int id) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final Map<String, dynamic>? _data = null;
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<Map<String, dynamic>>(
        Options(
              method: 'GET',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'doctor/visits/${id}/ddx-suggestions',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = _result.data!;
    return value;
  }

  @override
  Future<Map<String, dynamic>> getVisitMedications(int id) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final Map<String, dynamic>? _data = null;
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<Map<String, dynamic>>(
        Options(
              method: 'GET',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'doctor/visits/${id}/medications',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = _result.data!;
    return value;
  }

  @override
  Future<Map<String, dynamic>> addVisitMedication(
    int id,
    Map<String, dynamic> body,
  ) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final _data = <String, dynamic>{};
    _data.addAll(body);
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<Map<String, dynamic>>(
        Options(
              method: 'POST',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'doctor/visits/${id}/medications',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = _result.data!;
    return value;
  }

  @override
  Future<Map<String, dynamic>> administerVisitMedication(
    int id,
    Map<String, dynamic> body,
  ) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final _data = <String, dynamic>{};
    _data.addAll(body);
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<Map<String, dynamic>>(
        Options(
              method: 'POST',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'doctor/visits/${id}/medications/administer',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = _result.data!;
    return value;
  }

  @override
  Future<Map<String, dynamic>> updateVisitMedication(
    int id,
    int medicationId,
    Map<String, dynamic> body,
  ) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final _data = <String, dynamic>{};
    _data.addAll(body);
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<Map<String, dynamic>>(
        Options(
              method: 'PUT',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'doctor/visits/${id}/medications/${medicationId}',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = _result.data!;
    return value;
  }

  @override
  Future<Map<String, dynamic>> searchMedications(String query) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{r'q': query};
    final _headers = <String, dynamic>{};
    final Map<String, dynamic>? _data = null;
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<Map<String, dynamic>>(
        Options(
              method: 'GET',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'medications/search',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = _result.data!;
    return value;
  }

  @override
  Future<Map<String, dynamic>> getPatientDocumentation(int id) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final Map<String, dynamic>? _data = null;
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<Map<String, dynamic>>(
        Options(
              method: 'GET',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'doctor/patients/${id}/documentation',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = _result.data!;
    return value;
  }

  @override
  Future<Map<String, dynamic>> addPatientDocumentation(
    int id,
    Map<String, dynamic> body,
  ) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final _data = <String, dynamic>{};
    _data.addAll(body);
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<Map<String, dynamic>>(
        Options(
              method: 'POST',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'doctor/patients/${id}/documentation',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = _result.data!;
    return value;
  }

  @override
  Future<Map<String, dynamic>> addDocumentationAttachment(
    int id,
    int documentationId,
    File attachment,
  ) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final _data = FormData();
    _data.files.add(
      MapEntry(
        'attachment',
        MultipartFile.fromFileSync(
          attachment.path,
          filename: attachment.path.split(Platform.pathSeparator).last,
        ),
      ),
    );
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<Map<String, dynamic>>(
        Options(
              method: 'POST',
              headers: _headers,
              extra: _extra,
              contentType: 'multipart/form-data',
            )
            .compose(
              _dio.options,
              'doctor/patients/${id}/documentation/${documentationId}/attachments',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = _result.data!;
    return value;
  }

  @override
  Future<Map<String, dynamic>> getVisitPhotos(int id) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final Map<String, dynamic>? _data = null;
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<Map<String, dynamic>>(
        Options(
              method: 'GET',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'doctor/visits/${id}/photos',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = _result.data!;
    return value;
  }

  @override
  Future<Map<String, dynamic>> addVisitPhoto(
    int id,
    File photo,
  ) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final _data = FormData();
    _data.files.add(
      MapEntry(
        'photo',
        MultipartFile.fromFileSync(
          photo.path,
          filename: photo.path.split(Platform.pathSeparator).last,
        ),
      ),
    );
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<Map<String, dynamic>>(
        Options(
              method: 'POST',
              headers: _headers,
              extra: _extra,
              contentType: 'multipart/form-data',
            )
            .compose(
              _dio.options,
              'doctor/visits/${id}/photos',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = _result.data!;
    return value;
  }

  @override
  Future<Map<String, dynamic>> updateVisitVitals(
    int id,
    int vitalsId,
    Map<String, dynamic> body,
  ) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final _data = <String, dynamic>{};
    _data.addAll(body);
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<Map<String, dynamic>>(
        Options(
              method: 'PATCH',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'doctor/visits/${id}/vitals/${vitalsId}',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = _result.data!;
    return value;
  }

  @override
  Future<Map<String, dynamic>> verifyPatient(
    int id,
    Map<String, dynamic> body,
  ) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final _data = <String, dynamic>{};
    _data.addAll(body);
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<Map<String, dynamic>>(
        Options(
              method: 'POST',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'doctor/visits/${id}/verify-patient',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = _result.data!;
    return value;
  }

  @override
  Future<Map<String, dynamic>> getCancellationReasons() async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final Map<String, dynamic>? _data = null;
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<Map<String, dynamic>>(
        Options(
              method: 'GET',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'doctor/visits/cancellation-reasons',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = _result.data!;
    return value;
  }

  @override
  Future<BaseResponseModel> cannotProceedWithVisit(
    int id,
    Map<String, dynamic> body,
  ) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final _data = <String, dynamic>{};
    _data.addAll(body);
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<BaseResponseModel>(
        Options(
              method: 'POST',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'doctor/visits/${id}/cannot-proceed',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = BaseResponseModel.fromJson(_result.data!);
    return value;
  }

  @override
  Future<Map<String, dynamic>> getVitalInstructions(int id) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final Map<String, dynamic>? _data = null;
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<Map<String, dynamic>>(
        Options(
              method: 'GET',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'doctor/visits/${id}/vital-instructions',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = _result.data!;
    return value;
  }

  @override
  Future<BaseResponseModel> markEnRoute(int id) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final Map<String, dynamic>? _data = null;
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<BaseResponseModel>(
        Options(
              method: 'PATCH',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'doctor/visits/${id}/en-route',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = BaseResponseModel.fromJson(_result.data!);
    return value;
  }

  @override
  Future<BaseResponseModel> updateVisitLocation(
    int id,
    Map<String, dynamic> body,
  ) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final _data = <String, dynamic>{};
    _data.addAll(body);
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<BaseResponseModel>(
        Options(
              method: 'POST',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'doctor/visits/${id}/location',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = BaseResponseModel.fromJson(_result.data!);
    return value;
  }

  @override
  Future<Map<String, dynamic>> getVisitOutcomeReasons() async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final Map<String, dynamic>? _data = null;
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<Map<String, dynamic>>(
        Options(
              method: 'GET',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'doctor/visit-outcome-reasons',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = _result.data!;
    return value;
  }

  @override
  Future<Map<String, dynamic>> submitCompletionReport(
    int id,
    Map<String, dynamic> body,
  ) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final _data = <String, dynamic>{};
    _data.addAll(body);
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<Map<String, dynamic>>(
        Options(
              method: 'POST',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'doctor/visits/${id}/completion-report',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = _result.data!;
    return value;
  }

  @override
  Future<Map<String, dynamic>> updateCompletionReport(
    int id,
    Map<String, dynamic> body,
  ) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final _data = <String, dynamic>{};
    _data.addAll(body);
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<Map<String, dynamic>>(
        Options(
              method: 'PUT',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'doctor/visits/${id}/completion-report',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = _result.data!;
    return value;
  }

  @override
  Future<Map<String, dynamic>> escalateVisit(
    int id,
    Map<String, dynamic> body,
  ) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final _data = <String, dynamic>{};
    _data.addAll(body);
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<Map<String, dynamic>>(
        Options(
              method: 'POST',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'doctor/visits/${id}/escalation',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = _result.data!;
    return value;
  }

  @override
  Future<Map<String, dynamic>> getCompletionStatus(int id) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final Map<String, dynamic>? _data = null;
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<Map<String, dynamic>>(
        Options(
              method: 'GET',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'doctor/visits/${id}/completion-status',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = _result.data!;
    return value;
  }

  @override
  Future<Map<String, dynamic>> getIvFluidsCatalogue() async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final Map<String, dynamic>? _data = null;
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<Map<String, dynamic>>(
        Options(
              method: 'GET',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'iv-fluids',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = _result.data!;
    return value;
  }

  @override
  Future<Map<String, dynamic>> submitIvReport(
    int id,
    Map<String, dynamic> body,
  ) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final _data = <String, dynamic>{};
    _data.addAll(body);
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<Map<String, dynamic>>(
        Options(
              method: 'POST',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'doctor/visits/${id}/iv-report',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = _result.data!;
    return value;
  }

  @override
  Future<Map<String, dynamic>> getVisitProcedures(int id) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final Map<String, dynamic>? _data = null;
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<Map<String, dynamic>>(
        Options(
              method: 'GET',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'doctor/visits/${id}/procedures',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = _result.data!;
    return value;
  }

  @override
  Future<Map<String, dynamic>> updateVisitProcedure(
    int id,
    int procedureId,
    Map<String, dynamic> body,
  ) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final _data = <String, dynamic>{};
    _data.addAll(body);
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<Map<String, dynamic>>(
        Options(
              method: 'PATCH',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'doctor/visits/${id}/procedures/${procedureId}',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = _result.data!;
    return value;
  }

  @override
  Future<Map<String, dynamic>> getVisitTasks(int id) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final Map<String, dynamic>? _data = null;
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<Map<String, dynamic>>(
        Options(
              method: 'GET',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'doctor/visits/${id}/tasks',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = _result.data!;
    return value;
  }

  @override
  Future<Map<String, dynamic>> completeVisitTask(
    int id,
    int taskId,
  ) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final Map<String, dynamic>? _data = null;
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<Map<String, dynamic>>(
        Options(
              method: 'PATCH',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'doctor/visits/${id}/tasks/${taskId}/complete',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = _result.data!;
    return value;
  }

  @override
  Future<Map<String, dynamic>> getRoute() async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final Map<String, dynamic>? _data = null;
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<Map<String, dynamic>>(
        Options(
              method: 'GET',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'doctor/route',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = _result.data!;
    return value;
  }

  @override
  Future<Map<String, dynamic>> reorderRoute(Map<String, dynamic> body) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final _data = <String, dynamic>{};
    _data.addAll(body);
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<Map<String, dynamic>>(
        Options(
              method: 'POST',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'doctor/route/reorder',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = _result.data!;
    return value;
  }

  @override
  Future<Map<String, dynamic>> updateDoctorProfile(
    Map<String, dynamic> body,
  ) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final _data = <String, dynamic>{};
    _data.addAll(body);
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<Map<String, dynamic>>(
        Options(
              method: 'PUT',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'doctor/profile',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = _result.data!;
    return value;
  }

  @override
  Future<Map<String, dynamic>> updateDoctorAvatar(File avatar) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final _data = FormData();
    _data.files.add(
      MapEntry(
        'avatar',
        MultipartFile.fromFileSync(
          avatar.path,
          filename: avatar.path.split(Platform.pathSeparator).last,
        ),
      ),
    );
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<Map<String, dynamic>>(
        Options(
              method: 'POST',
              headers: _headers,
              extra: _extra,
              contentType: 'multipart/form-data',
            )
            .compose(
              _dio.options,
              'doctor/profile/avatar',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = _result.data!;
    return value;
  }

  @override
  Future<Map<String, dynamic>> addSpecialization(
    Map<String, dynamic> body,
  ) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final _data = <String, dynamic>{};
    _data.addAll(body);
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<Map<String, dynamic>>(
        Options(
              method: 'POST',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'doctor/specializations',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = _result.data!;
    return value;
  }

  @override
  Future<BaseResponseModel> deleteSpecialization(int id) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final Map<String, dynamic>? _data = null;
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<BaseResponseModel>(
        Options(
              method: 'DELETE',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'doctor/specializations/${id}',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = BaseResponseModel.fromJson(_result.data!);
    return value;
  }

  RequestOptions _setStreamType<T>(RequestOptions requestOptions) {
    if (T != dynamic &&
        !(requestOptions.responseType == ResponseType.bytes ||
            requestOptions.responseType == ResponseType.stream)) {
      if (T == String) {
        requestOptions.responseType = ResponseType.plain;
      } else {
        requestOptions.responseType = ResponseType.json;
      }
    }
    return requestOptions;
  }

  String _combineBaseUrls(
    String dioBaseUrl,
    String? baseUrl,
  ) {
    if (baseUrl == null || baseUrl.trim().isEmpty) {
      return dioBaseUrl;
    }

    final url = Uri.parse(baseUrl);

    if (url.isAbsolute) {
      return url.toString();
    }

    return Uri.parse(dioBaseUrl).resolveUri(url).toString();
  }
}
