import 'dart:io';
import 'package:dio/dio.dart';
import 'package:hospedale_provider_app/core/constants/api_constants.dart';
import 'package:hospedale_provider_app/features/auth/login/data/models/login_response_model.dart';
import 'package:hospedale_provider_app/features/auth/register/data/models/register_response_model.dart';
import 'package:hospedale_provider_app/features/main_doctor/home/data/models/available_assignments_response_model.dart';
import 'package:hospedale_provider_app/features/main_doctor/home/data/models/doctor_home_response_model.dart';
import 'package:hospedale_provider_app/features/main_doctor/home/data/models/visit_details_response_model.dart';
import 'package:hospedale_provider_app/features/main_doctor/home/data/models/visit_report_response_model.dart';
import 'package:hospedale_provider_app/features/main_doctor/home/data/models/visit_tracking_response_model.dart';
import 'package:hospedale_provider_app/features/main_doctor/home/data/models/visit_vitals_response_model.dart';
import 'package:hospedale_provider_app/features/main_doctor/patients/data/models/doctor_patients_response_model.dart';
import 'package:hospedale_provider_app/features/main_doctor/profile/data/models/doctor_profile_response_model.dart';
import 'package:hospedale_provider_app/features/main_doctor/schedule/data/models/add_slots_request_body.dart';
import 'package:hospedale_provider_app/features/main_doctor/schedule/data/models/schedule_response_model.dart';
import 'package:hospedale_provider_app/features/main_patient/allergies/data/models/allergy_model.dart';
import 'package:hospedale_provider_app/features/main_patient/bookings/data/models/booking_model.dart';
import 'package:hospedale_provider_app/features/main_patient/bookings/data/models/checkout_response_model.dart';
import 'package:hospedale_provider_app/features/main_patient/chat/data/models/chat_model.dart';
import 'package:hospedale_provider_app/features/main_patient/family/data/models/add_family_member_request_body.dart';
import 'package:hospedale_provider_app/features/main_patient/family/data/models/family_member_response_model.dart';
import 'package:hospedale_provider_app/features/main_patient/home/data/models/quick_booking_request_body.dart';
import 'package:hospedale_provider_app/features/main_patient/home/data/models/quick_booking_response_model.dart';
import 'package:hospedale_provider_app/features/main_patient/home/data/models/service_model.dart';
import 'package:hospedale_provider_app/features/main_patient/home/data/models/specialization_model.dart';
import 'package:hospedale_provider_app/features/main_patient/settings/data/models/contact_us_response_model.dart';
import 'package:hospedale_provider_app/features/main_patient/settings/data/models/clinical_forms_response_model.dart';
import 'package:hospedale_provider_app/features/main_patient/settings/data/models/feedback_response_model.dart';
import 'package:hospedale_provider_app/features/main_patient/settings/data/models/invite_friend_response_model.dart';
import 'package:hospedale_provider_app/features/main_patient/settings/data/models/medical_data_response_model.dart';
import 'package:hospedale_provider_app/features/main_patient/settings/data/models/medical_files_response_model.dart';
import 'package:hospedale_provider_app/features/main_patient/settings/data/models/profile_response_model.dart';
import 'package:hospedale_provider_app/features/main_patient/settings/data/models/emr_response_model.dart';
import 'package:hospedale_provider_app/features/main_patient/settings/data/models/vitals_response_model.dart';
import 'package:hospedale_provider_app/features/main_patient/settings/data/models/saved_location_model.dart';
import 'package:hospedale_provider_app/features/notifications/data/models/get_notifications_response_model.dart';
import 'package:hospedale_provider_app/features/notifications/data/models/notifications_marked_as_read_response_model.dart';
import 'package:retrofit/retrofit.dart';

part 'api_client.g.dart';

@RestApi(baseUrl: ApiConstants.apiBaseUrl)
abstract class ApiClient {
  factory ApiClient(Dio dio, {String baseUrl}) = _ApiClient;

  @POST(ApiConstants.loginApi)
  Future<LoginResponseModel> login(
    @Body() Map<String, dynamic> body,
  );

  @POST(ApiConstants.loginGoogleApi)
  @FormUrlEncoded()
  Future<LoginResponseModel> loginWithGoogle(
    @Field('google_id') String googleId,
    @Field('name') String name,
    @Field('email') String email,
    @Field('id_token') String idToken,
    @Field('date_of_birth') String dateOfBirth,
    @Field('gender') String gender,
    @Field('fcm_token') String? fcmToken,
  );

  @POST(ApiConstants.loginAppleApi)
  @FormUrlEncoded()
  Future<LoginResponseModel> loginWithApple(
    @Field('apple_id') String appleId,
    @Field('name') String name,
    @Field('email') String email,
    @Field('id_token') String idToken,
    @Field('date_of_birth') String dateOfBirth,
    @Field('gender') String gender,
    @Field('fcm_token') String? fcmToken,
  );

  @POST(ApiConstants.registerApi)
  Future<RegisterResponseModel> register(
    @Body() Map<String, dynamic> body,
  );

  @GET(ApiConstants.patientSpecializationsApi)
  Future<SpecializationResponse> getSpecializations();

  @GET(ApiConstants.patientServicesApi)
  Future<ServiceResponse> getServices({@Query('category_id') int? categoryId});

  @GET(ApiConstants.patientOneServiceDetailsApi)
  Future<OneServiceDetailsResponse> getServiceDetails(
    @Path('serviceId') int serviceId,
  );

  @POST(ApiConstants.patientQuickBookingApi)
  Future<QuickBookingResponseModel> quickBooking(
    @Body() QuickBookingRequestBody body,
  );

  @POST(ApiConstants.patientBookWithDoctorApi)
  Future<QuickBookingResponseModel> bookWithDoctor(
    @Body() QuickBookingRequestBody body,
  );

  @POST(ApiConstants.patientBookNurseVisitApi)
  Future<QuickBookingResponseModel> bookNurseVisit(
    @Body() QuickBookingRequestBody body,
  );

  @POST(ApiConstants.patientBookImagingVisitApi)
  Future<QuickBookingResponseModel> bookImagingVisit(
    @Body() QuickBookingRequestBody body,
  );

  @POST(ApiConstants.patientBookOrthopedistVisitApi)
  Future<QuickBookingResponseModel> bookOrthopedistVisit(
    @Body() QuickBookingRequestBody body,
  );

  @GET(ApiConstants.patientFamilyMembersApi)
  Future<FamilyMemberResponseModel> getFamilyMembers();

  @POST(ApiConstants.patientAddFamilyMembersApi)
  Future<AddFamilyMemberResponseModel> addFamilyMember(
    @Body() AddFamilyMemberRequestBody body,
  );

  @PUT(ApiConstants.patientEditFamilyMembersApi)
  Future<AddFamilyMemberResponseModel> updateFamilyMember(
    @Path("id") int id,
    @Body() AddFamilyMemberRequestBody body,
  );

  @DELETE(ApiConstants.patientDeleteFamilyMembersApi)
  Future<BaseResponseModel> deleteFamilyMember(
    @Path("id") int id,
  );

  @POST(ApiConstants.patientBookHomeCareApi)
  Future<QuickBookingResponseModel> bookHomeCare(
    @Body() QuickBookingRequestBody body,
  );

  @GET(ApiConstants.patientBookingListApi)
  Future<BookingResponse> getBookings(@Query("type") String type);

  @GET(ApiConstants.patientBookingHistoryListApi)
  Future<BookingResponse> getBookingHistory();

  @GET(ApiConstants.patientBookingDetailsApi)
  Future<BookingDetailsResponse> getBookingDetails(
    @Path("id") int id,
  );

  @PATCH(ApiConstants.patientCancleBookingApi)
  Future<CancelBookingResponseModel> cancelBooking(
    @Path("id") int id,
  );

  @POST(ApiConstants.patientReviewBookingApi)
  Future<BaseResponseModel> reviewBooking(
    @Path("id") int id,
    @Body() Map<String, dynamic> body,
  );

  @GET(ApiConstants.chatListApi)
  Future<ChatListResponse> getChats();

  @GET(ApiConstants.chatMessagesApi)
  Future<ChatMessagesResponse> getChatMessages(
    @Path("id") int id,
  );

  @POST(ApiConstants.chatSendMessageApi)
  Future<SendMessageResponse> sendMessage(
    @Body() Map<String, dynamic> body,
  );

  @GET(ApiConstants.patientMyDoctorsApi)
  Future<MyDoctorsResponse> getMyDoctors();

  @POST(ApiConstants.addChatApi)
  Future<AddChatResponse> startChat(
    @Body() Map<String, dynamic> body,
  );

  @GET(ApiConstants.allAllergiesApi)
  Future<AllergyResponse> getAllAllergies();

  @GET(ApiConstants.patientAllergiesApi)
  Future<AllergyResponse> getPatientAllergies();

  @POST(ApiConstants.patientAddAllergiesApi)
  Future<GeneralAllergyResponse> addPatientAllergy(
    @Body() Map<String, dynamic> body,
  );

  @DELETE(ApiConstants.patientDeleteAllergiesApi)
  Future<GeneralAllergyResponse> deletePatientAllergy(
    @Path("id") int id,
  );

  @GET(ApiConstants.patientMedicalDataApi)
  Future<MedicalDataResponseModel> getMedicalData();

  @POST(ApiConstants.patientAddMedicalDataApi)
  Future<BaseResponseModel> addMedicalData(
    @Body() Map<String, dynamic> body,
  );

  @GET(ApiConstants.getEmrApi)
  Future<EmrResponseModel> getEmr();

  @GET(ApiConstants.getPatientVitalsApi)
  Future<PatientVitalsResponseModel> getPatientVitals(
    @Query('page') int page,
  );

  @POST(ApiConstants.addPatientVitalsApi)
  @FormUrlEncoded()
  Future<SingleVitalResponseModel> addPatientVitals(
    @Field('temp_c') double tempC,
    @Field('bp_systolic') int? bpSystolic,
    @Field('bp_diastolic') int? bpDiastolic,
    @Field('heart_rate') int? heartRate,
    @Field('spo2') int? spo2,
    @Field('weight_kg') double? weightKg,
    @Field('glucose_mgdl') int? glucoseMgdl,
    @Field('pain_score') int? painScore,
    @Field('clinical_notes') String? clinicalNotes,
  );

  @GET(ApiConstants.getLatestVitalsApi)
  Future<SingleVitalResponseModel> getLatestVitals();

  @GET(ApiConstants.onePatientVitalDetailsApi)
  Future<SingleVitalResponseModel> getPatientVitalDetails(
    @Path('id') int id,
  );

  @DELETE(ApiConstants.deletePatientVitalApi)
  Future<BaseResponseModel> deletePatientVital(
    @Path('id') int id,
  );

  @GET(ApiConstants.getClinicalFormsApi)
  Future<ClinicalFormsResponseModel> getClinicalForms();

  @GET(ApiConstants.getOneClinicalFormsApi)
  Future<ClinicalFormResponseModel> getOneClinicalForm(
    @Path('formId') int formId,
  );

  @GET(ApiConstants.getMySubmissionsClinicalFormsApi)
  Future<ClinicalSubmissionsResponseModel> getMyClinicalFormSubmissions();

  @GET(ApiConstants.getOneMySubmissionsClinicalFormsApi)
  Future<ClinicalSubmissionResponseModel> getOneClinicalFormSubmission(
    @Path('submissionId') int submissionId,
  );

  @POST(ApiConstants.submitClinicalFormsApi)
  @FormUrlEncoded()
  Future<ClinicalSubmissionResponseModel> submitClinicalForm(
    @Path('formId') int formId,
    @Field('answers[]') List<String> answers,
    @Field('status') String status,
  );

  @PUT(ApiConstants.updateSubmissionApi)
  @FormUrlEncoded()
  Future<ClinicalSubmissionResponseModel> updateClinicalFormSubmission(
    @Path('submissionId') int submissionId,
    @Field('answers[]') List<String> answers,
    @Field('status') String status,
  );

  @DELETE(ApiConstants.deleteSubmissionApi)
  Future<BaseResponseModel> deleteClinicalFormSubmission(
    @Path('submissionId') int submissionId,
  );

  @GET(ApiConstants.contactUsApi)
  Future<ContactUsResponseModel> getContactUs();

  @GET(ApiConstants.getProfileApi)
  Future<ProfileResponseModel> getProfile();

  @PUT(ApiConstants.updateProfileApi)
  Future<ProfileResponseModel> updateProfile(
    @Body() Map<String, dynamic> body,
  );

  @POST(ApiConstants.verifyIdentityApi)
  @MultiPart()
  Future<ProfileResponseModel> verifyIdentity(
    @Part(name: "id_number") String idNumber,
    @Part(name: "attachment") File attachment,
  );

  @GET(ApiConstants.getSavedLocationsApi)
  Future<SavedLocationsResponseModel> getSavedLocations();

  @POST(ApiConstants.addSavedLocationApi)
  @FormUrlEncoded()
  Future<AddSavedLocationResponseModel> addSavedLocation(
    @Field('label') String label,
    @Field('address') String address,
    @Field('latitude') String? latitude,
    @Field('longitude') String? longitude,
    @Field('is_default') int isDefault,
  );

  @GET(ApiConstants.getFeedbackListApi)
  Future<FeedbackResponseModel> getFeedbackList();

  @POST(ApiConstants.feedbackApi)
  Future<SubmitFeedbackResponseModel> submitFeedback(
    @Body() Map<String, dynamic> body,
  );

  @POST(ApiConstants.inviteFriendApi)
  Future<InviteFriendResponseModel> inviteFriend(
    @Body() Map<String, dynamic> body,
  );

  @GET(ApiConstants.doctorStatusApi)
  Future<DoctorStatusResponseModel> getDoctorStatus();

  @PUT(ApiConstants.updateDoctorStatusApi)
  @FormUrlEncoded()
  Future<DoctorStatusResponseModel> updateDoctorStatus(
    @Field("status") String status,
  );

  @GET(ApiConstants.doctorStatisticsApi)
  Future<DoctorStatisticsResponseModel> getDoctorStatistics();

  @GET(ApiConstants.doctorProfileApi)
  Future<DoctorProfileResponseModel> getDoctorProfile();

  @GET(ApiConstants.doctorPatientsApi)
  Future<DoctorPatientsResponseModel> getDoctorPatients();

  @GET(ApiConstants.doctorPatientSearchApi)
  Future<DoctorPatientsResponseModel> searchPatients(
    @Query("q") String query,
  );

  @GET(ApiConstants.doctorPatientProfileApi)
  Future<DoctorPatientProfileResponseModel> getDoctorPatientProfile(
    @Path("id") int id,
  );

  @GET(ApiConstants.doctorScheduleApi)
  Future<ScheduleResponseModel> getDoctorSchedule();

  @POST(ApiConstants.doctorAddSlotsApi)
  Future<AddSlotsResponseModel> addDoctorSlots(
    @Body() AddSlotsRequestBody body,
  );

  @DELETE(ApiConstants.doctorDeleteSlotsApi)
  Future<BaseResponseModel> deleteDoctorSlot(
    @Path("id") int id,
  );

  @GET(ApiConstants.getNotificationsApi)
  Future<GetNotificationsResponseModel> getNotifications(
    @Query("page") int page,
  );

  @DELETE(ApiConstants.deleteNotificationsApi)
  Future<BaseResponseModel> deleteNotification(
    @Path("id") String id,
  );

  @PATCH(ApiConstants.readNotificationsApi)
  Future<NotificationsMarkedAsReadResponseModel> markNotificationsAsRead();

  @GET(ApiConstants.doctorAvailableAssignmentApi)
  Future<AvailableAssignmentsResponseModel> getAvailableAssignments();

  @GET(ApiConstants.doctorActiveAssignmentApi)
  Future<ActiveAssignmentResponseModel> getActiveAssignment();

  @POST(ApiConstants.doctorAcceptAssignmentApi)
  Future<AcceptAssignmentResponseModel> acceptAssignment(
    @Body() Map<String, dynamic> body,
  );

  @POST(ApiConstants.doctorDeclineAssignmentApi)
  Future<AcceptAssignmentResponseModel> declineAssignment(
    @Body() Map<String, dynamic> body,
  );

  @GET(ApiConstants.doctorVisitDetailsApi)
  Future<VisitDetailsResponseModel> getVisitDetails(
    @Path("id") int id,
  );

  @PATCH(ApiConstants.doctorVisitArriveApi)
  Future<VisitArriveResponseModel> markAsArrived(
    @Path("id") int id,
    @Body() Map<String, dynamic> body,
  );

  @PATCH(ApiConstants.doctorVisitStartApi)
  Future<VisitStartResponseModel> startTreatment(
    @Path("id") int id,
  );

  @PATCH(ApiConstants.doctorVisitCompleteApi)
  Future<VisitCompleteResponseModel> completeTreatment(
    @Path("id") int id,
  );

  @GET(ApiConstants.doctorVisitTrackingApi)
  Future<VisitTrackingResponseModel> getVisitTracking(
    @Path("id") int id,
  );

  @POST(ApiConstants.doctorVisitVitalsApi)
  Future<VisitVitalsResponseModel> recordVitals(
    @Path("id") int id,
    @Body() Map<String, dynamic> body,
  );

  @POST(ApiConstants.doctorVisitReportApi)
  Future<VisitReportResponseModel> submitReport(
    @Path("id") int id,
    @Body() Map<String, dynamic> body,
  );

  @POST(ApiConstants.checkoutPaymentApi)
  @FormUrlEncoded()
  Future<CheckoutResponseModel> checkoutPayment(
    @Field("visit_id") int visitId,
    @Field("method") String method,
    @Field("amount") String amount,
  );

  @POST(ApiConstants.deleteAccountApi)
  Future<BaseResponseModel> deleteAccount();

  @GET(ApiConstants.getMedicalFilesApi)
  Future<MedicalFilesResponseModel> getMedicalFiles();

  @POST(ApiConstants.addMedicalFilesApi)
  @MultiPart()
  Future<SingleMedicalFileResponseModel> addMedicalFile(
    @Part(name: "file") File file,
    @Part(name: "title") String title,
    @Part(name: "category") String category,
    @Part(name: "description") String description,
  );
}
