import 'dart:io';
import 'package:dio/dio.dart';
import 'package:hospedale_provider_app/core/constants/api_constants.dart';
import 'package:hospedale_provider_app/core/shared/models/base_response_model.dart';
import 'package:hospedale_provider_app/features/auth/login/data/models/login_response_model.dart';
import 'package:hospedale_provider_app/features/auth/profile/data/models/profile_response_model.dart';
import 'package:hospedale_provider_app/features/auth/register/data/models/register_response_model.dart';
import 'package:hospedale_provider_app/features/chat/data/models/chat_model.dart';
import 'package:hospedale_provider_app/features/main_doctor/home/data/models/available_assignments_response_model.dart';
import 'package:hospedale_provider_app/features/main_doctor/home/data/models/doctor_home_response_model.dart';
import 'package:hospedale_provider_app/features/main_doctor/home/data/models/visit_details_response_model.dart';
import 'package:hospedale_provider_app/features/main_doctor/home/data/models/visit_report_response_model.dart';
import 'package:hospedale_provider_app/features/main_doctor/home/data/models/visit_tracking_response_model.dart';
import 'package:hospedale_provider_app/features/main_doctor/home/data/models/visit_vitals_response_model.dart';
import 'package:hospedale_provider_app/features/main_doctor/patients/clinical_forms/data/models/clinical_forms_response_model.dart';
import 'package:hospedale_provider_app/features/main_doctor/patients/data/models/doctor_patients_response_model.dart';
import 'package:hospedale_provider_app/features/main_doctor/profile/data/models/doctor_profile_response_model.dart';
import 'package:hospedale_provider_app/features/main_doctor/schedule/data/models/add_slots_request_body.dart';
import 'package:hospedale_provider_app/features/main_doctor/schedule/data/models/schedule_response_model.dart';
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

  @POST(ApiConstants.deleteAccountApi)
  Future<BaseResponseModel> deleteAccount();

  @POST(ApiConstants.logoutApi)
  Future<BaseResponseModel> logout();

  // ── Doctor Home dashboard ──────────────────────────────────────────
  @GET(ApiConstants.doctorActiveCaseApi)
  Future<Map<String, dynamic>> getActiveCase();

  @GET(ApiConstants.doctorAiInsightsApi)
  Future<Map<String, dynamic>> getAiInsights();

  @GET(ApiConstants.doctorLiveAreaApi)
  Future<Map<String, dynamic>> getLiveArea();

  @GET(ApiConstants.doctorRewardsApi)
  Future<Map<String, dynamic>> getRewards();

  @POST(ApiConstants.doctorRedeemRewardApi)
  Future<Map<String, dynamic>> redeemReward(
    @Body() Map<String, dynamic> body,
  );

  @GET(ApiConstants.doctorPriorityAlertsApi)
  Future<Map<String, dynamic>> getPriorityAlerts();

  @PATCH(ApiConstants.doctorPriorityAlertsMarkAllReadApi)
  Future<BaseResponseModel> markAllAlertsRead();

  @PATCH(ApiConstants.doctorPriorityAlertDismissApi)
  Future<BaseResponseModel> dismissAlert(
    @Path("id") int id,
  );

  @POST(ApiConstants.emergencyDispatchApi)
  Future<BaseResponseModel> dispatchEmergency(
    @Body() Map<String, dynamic> body,
  );

  @GET(ApiConstants.notificationsUnreadCountApi)
  Future<Map<String, dynamic>> getUnreadNotificationsCount();

  @POST(ApiConstants.notificationReadApi)
  Future<BaseResponseModel> markNotificationAsRead(
    @Path("id") String id,
  );

  // ── Earnings & Payouts ─────────────────────────────────────────────
  @GET(ApiConstants.doctorEarningsApi)
  Future<Map<String, dynamic>> getEarnings();

  @GET(ApiConstants.doctorEarningsWeeklyChartApi)
  Future<Map<String, dynamic>> getEarningsWeeklyChart();

  @GET(ApiConstants.doctorPayoutMethodsApi)
  Future<Map<String, dynamic>> getPayoutMethods();

  @POST(ApiConstants.doctorPayoutMethodsApi)
  Future<Map<String, dynamic>> addPayoutMethod(
    @Body() Map<String, dynamic> body,
  );

  @DELETE(ApiConstants.doctorDeletePayoutMethodApi)
  Future<BaseResponseModel> deletePayoutMethod(
    @Path("id") String id,
  );

  @POST(ApiConstants.doctorPayoutRequestsApi)
  Future<Map<String, dynamic>> requestPayout(
    @Body() Map<String, dynamic> body,
  );

  @GET(ApiConstants.doctorTransactionsApi)
  Future<Map<String, dynamic>> getTransactions();

  @GET(ApiConstants.doctorPendingPaymentsApi)
  Future<Map<String, dynamic>> getPendingPayments();

  // ── Professional Credentials ───────────────────────────────────────
  @GET(ApiConstants.doctorCredentialsApi)
  Future<Map<String, dynamic>> getCredentials();

  @POST(ApiConstants.doctorCredentialsApi)
  @MultiPart()
  Future<Map<String, dynamic>> addCredential(
    @Part(name: "type") String type,
    @Part(name: "name") String name,
    @Part(name: "expiry_date") String? expiryDate,
    @Part(name: "attachment") File attachment,
  );

  @DELETE(ApiConstants.doctorDeleteCredentialApi)
  Future<BaseResponseModel> deleteCredential(
    @Path("id") int id,
  );

  @GET(ApiConstants.doctorCredentialsHistoryApi)
  Future<Map<String, dynamic>> getCredentialsHistory();

  @GET(ApiConstants.doctorCredentialsReportApi)
  Future<Map<String, dynamic>> getCredentialsReport();

  // ── Quality Score ───────────────────────────────────────────────────
  @GET(ApiConstants.doctorQualityScoreApi)
  Future<Map<String, dynamic>> getQualityScore();

  @GET(ApiConstants.doctorWeeklyGoalsApi)
  Future<Map<String, dynamic>> getWeeklyGoals();

  @PUT(ApiConstants.doctorWeeklyGoalsApi)
  Future<Map<String, dynamic>> updateWeeklyGoals(
    @Body() Map<String, dynamic> body,
  );

  @GET(ApiConstants.doctorReviewsApi)
  Future<Map<String, dynamic>> getReviews();

  @GET(ApiConstants.doctorPerformanceTrendApi)
  Future<Map<String, dynamic>> getPerformanceTrend();

  // ── Availability ─────────────────────────────────────────────────────
  @GET(ApiConstants.doctorAvailabilityApi)
  Future<Map<String, dynamic>> getAvailability();

  @POST(ApiConstants.doctorAvailabilityApi)
  Future<Map<String, dynamic>> updateAvailability(
    @Body() Map<String, dynamic> body,
  );

  @GET(ApiConstants.doctorBreaksApi)
  Future<Map<String, dynamic>> getBreaks();

  @POST(ApiConstants.doctorBreaksApi)
  Future<Map<String, dynamic>> addBreak(
    @Body() Map<String, dynamic> body,
  );

  @PUT(ApiConstants.doctorUpdateBreakApi)
  Future<Map<String, dynamic>> updateBreak(
    @Path("id") int id,
    @Body() Map<String, dynamic> body,
  );

  @DELETE(ApiConstants.doctorDeleteBreakApi)
  Future<BaseResponseModel> deleteBreak(
    @Path("id") int id,
  );

  @GET(ApiConstants.doctorTimeOffApi)
  Future<Map<String, dynamic>> getTimeOff();

  @POST(ApiConstants.doctorTimeOffApi)
  Future<Map<String, dynamic>> addTimeOff(
    @Body() Map<String, dynamic> body,
  );

  @DELETE(ApiConstants.doctorDeleteTimeOffApi)
  Future<BaseResponseModel> deleteTimeOff(
    @Path("id") int id,
  );

  @GET(ApiConstants.doctorCoverageApi)
  Future<Map<String, dynamic>> getCoverage();

  @PUT(ApiConstants.doctorCoverageApi)
  Future<Map<String, dynamic>> updateCoverage(
    @Body() Map<String, dynamic> body,
  );

  @GET(ApiConstants.doctorDaySummaryApi)
  Future<Map<String, dynamic>> getDaySummary();

  // ── Patient profile (extended EMR) ──────────────────────────────────
  @GET(ApiConstants.doctorPatientConditionsApi)
  Future<Map<String, dynamic>> getPatientConditions(
    @Path("id") int id,
  );

  @POST(ApiConstants.doctorPatientConditionsApi)
  Future<Map<String, dynamic>> addPatientCondition(
    @Path("id") int id,
    @Body() Map<String, dynamic> body,
  );

  @DELETE(ApiConstants.doctorDeletePatientConditionApi)
  Future<BaseResponseModel> deletePatientCondition(
    @Path("id") int id,
    @Path("conditionId") int conditionId,
  );

  @GET(ApiConstants.doctorPatientMedicationsApi)
  Future<Map<String, dynamic>> getPatientMedications(
    @Path("id") int id,
  );

  @GET(ApiConstants.doctorPatientEmergencyContactApi)
  Future<Map<String, dynamic>> getPatientEmergencyContact(
    @Path("id") int id,
  );

  @GET(ApiConstants.doctorPatientConsentsApi)
  Future<Map<String, dynamic>> getPatientConsents(
    @Path("id") int id,
  );

  @GET(ApiConstants.doctorPatientVitalsHistoryApi)
  Future<Map<String, dynamic>> getPatientVitalsHistory(
    @Path("id") int id,
  );

  @GET(ApiConstants.doctorPatientAiFlagsApi)
  Future<Map<String, dynamic>> getPatientAiFlags(
    @Path("id") int id,
  );

  @GET(ApiConstants.doctorPatientSharedFilesApi)
  Future<Map<String, dynamic>> getPatientSharedFiles(
    @Path("id") int id,
  );

  @GET(ApiConstants.doctorPatientNotesApi)
  Future<Map<String, dynamic>> getPatientNotes(
    @Path("id") int id,
  );

  @POST(ApiConstants.doctorPatientNotesApi)
  Future<Map<String, dynamic>> addPatientNote(
    @Path("id") int id,
    @Body() Map<String, dynamic> body,
  );

  @PUT(ApiConstants.doctorUpdatePatientNoteApi)
  Future<Map<String, dynamic>> updatePatientNote(
    @Path("id") int id,
    @Path("noteId") int noteId,
    @Body() Map<String, dynamic> body,
  );

  @DELETE(ApiConstants.doctorDeletePatientNoteApi)
  Future<BaseResponseModel> deletePatientNote(
    @Path("id") int id,
    @Path("noteId") int noteId,
  );

  @POST(ApiConstants.doctorMarkMedicationTakenApi)
  Future<BaseResponseModel> markMedicationTaken(
    @Path("id") int id,
    @Path("medicationId") int medicationId,
  );

  @POST(ApiConstants.doctorSkipMedicationApi)
  Future<BaseResponseModel> skipMedication(
    @Path("id") int id,
    @Path("medicationId") int medicationId,
  );

  // ── Unified Health Feed / Care Plan ─────────────────────────────────
  @GET(ApiConstants.emrPatientTimelineApi)
  Future<Map<String, dynamic>> getPatientTimeline(
    @Path("id") int id,
  );

  @GET(ApiConstants.emrPatientCarePlansApi)
  Future<Map<String, dynamic>> getPatientCarePlans(
    @Path("id") int id,
  );

  @POST(ApiConstants.emrPatientCarePlansApi)
  Future<Map<String, dynamic>> addPatientCarePlan(
    @Path("id") int id,
    @Body() Map<String, dynamic> body,
  );

  // ── Service requests (visit-scoped) ─────────────────────────────────
  @GET(ApiConstants.doctorVisitLabRequestsApi)
  Future<Map<String, dynamic>> getVisitLabRequests(
    @Path("id") int id,
  );

  @POST(ApiConstants.doctorVisitLabRequestsApi)
  Future<Map<String, dynamic>> submitVisitLabRequest(
    @Path("id") int id,
    @Body() Map<String, dynamic> body,
  );

  @GET(ApiConstants.doctorVisitRadiologyRequestsApi)
  Future<Map<String, dynamic>> getVisitRadiologyRequests(
    @Path("id") int id,
  );

  @POST(ApiConstants.doctorVisitRadiologyRequestsApi)
  Future<Map<String, dynamic>> submitVisitRadiologyRequest(
    @Path("id") int id,
    @Body() Map<String, dynamic> body,
  );

  @GET(ApiConstants.labTestsCatalogueApi)
  Future<Map<String, dynamic>> getLabTestsCatalogue();

  @GET(ApiConstants.radiologyScanTypesApi)
  Future<Map<String, dynamic>> getRadiologyScanTypes();

  @GET(ApiConstants.radiologyAnatomicalRegionsApi)
  Future<Map<String, dynamic>> getRadiologyAnatomicalRegions();

  // ── AI SOAP note ──────────────────────────────────────────────────────
  @POST(ApiConstants.aiSoapNoteGenerateApi)
  Future<Map<String, dynamic>> generateSoapNote(
    @Body() Map<String, dynamic> body,
  );

  @GET(ApiConstants.doctorVisitSoapNoteApi)
  Future<Map<String, dynamic>> getVisitSoapNote(
    @Path("id") int id,
  );

  @PUT(ApiConstants.doctorVisitSoapNoteApi)
  Future<Map<String, dynamic>> updateVisitSoapNote(
    @Path("id") int id,
    @Body() Map<String, dynamic> body,
  );

  @POST(ApiConstants.doctorVisitSoapNoteFinalizeApi)
  Future<Map<String, dynamic>> finalizeVisitSoapNote(
    @Path("id") int id,
  );

  @GET(ApiConstants.doctorVisitDdxSuggestionsApi)
  Future<Map<String, dynamic>> getDdxSuggestions(
    @Path("id") int id,
  );

  // ── Medication administration (visit-scoped) ────────────────────────
  @GET(ApiConstants.doctorVisitMedicationsApi)
  Future<Map<String, dynamic>> getVisitMedications(
    @Path("id") int id,
  );

  @POST(ApiConstants.doctorVisitMedicationsApi)
  Future<Map<String, dynamic>> addVisitMedication(
    @Path("id") int id,
    @Body() Map<String, dynamic> body,
  );

  @POST(ApiConstants.doctorVisitMedicationsAdministerApi)
  Future<Map<String, dynamic>> administerVisitMedication(
    @Path("id") int id,
    @Body() Map<String, dynamic> body,
  );

  @PUT(ApiConstants.doctorVisitUpdateMedicationApi)
  Future<Map<String, dynamic>> updateVisitMedication(
    @Path("id") int id,
    @Path("medicationId") int medicationId,
    @Body() Map<String, dynamic> body,
  );

  @GET(ApiConstants.medicationsSearchApi)
  Future<Map<String, dynamic>> searchMedications(
    @Query("q") String query,
  );

  // ── Patient documentation ────────────────────────────────────────────
  @GET(ApiConstants.doctorPatientDocumentationApi)
  Future<Map<String, dynamic>> getPatientDocumentation(
    @Path("id") int id,
  );

  @POST(ApiConstants.doctorPatientDocumentationApi)
  Future<Map<String, dynamic>> addPatientDocumentation(
    @Path("id") int id,
    @Body() Map<String, dynamic> body,
  );

  @POST(ApiConstants.doctorPatientDocumentationAttachmentsApi)
  @MultiPart()
  Future<Map<String, dynamic>> addDocumentationAttachment(
    @Path("id") int id,
    @Path("documentationId") int documentationId,
    @Part(name: "attachment") File attachment,
  );

  @GET(ApiConstants.doctorVisitPhotosApi)
  Future<Map<String, dynamic>> getVisitPhotos(
    @Path("id") int id,
  );

  @POST(ApiConstants.doctorVisitPhotosApi)
  @MultiPart()
  Future<Map<String, dynamic>> addVisitPhoto(
    @Path("id") int id,
    @Part(name: "photo") File photo,
  );

  @PATCH(ApiConstants.doctorVisitVitalsUpdateApi)
  Future<Map<String, dynamic>> updateVisitVitals(
    @Path("id") int id,
    @Path("vitalsId") int vitalsId,
    @Body() Map<String, dynamic> body,
  );

  // ── Visit execution ──────────────────────────────────────────────────
  @POST(ApiConstants.doctorVisitVerifyPatientApi)
  Future<Map<String, dynamic>> verifyPatient(
    @Path("id") int id,
    @Body() Map<String, dynamic> body,
  );

  @GET(ApiConstants.doctorVisitCancellationReasonsApi)
  Future<Map<String, dynamic>> getCancellationReasons();

  @POST(ApiConstants.doctorVisitCannotProceedApi)
  Future<BaseResponseModel> cannotProceedWithVisit(
    @Path("id") int id,
    @Body() Map<String, dynamic> body,
  );

  @GET(ApiConstants.doctorVisitVitalInstructionsApi)
  Future<Map<String, dynamic>> getVitalInstructions(
    @Path("id") int id,
  );

  @PATCH(ApiConstants.doctorVisitEnRouteApi)
  Future<BaseResponseModel> markEnRoute(
    @Path("id") int id,
  );

  @POST(ApiConstants.doctorVisitLocationApi)
  Future<BaseResponseModel> updateVisitLocation(
    @Path("id") int id,
    @Body() Map<String, dynamic> body,
  );

  // ── Visit completion ─────────────────────────────────────────────────
  @GET(ApiConstants.doctorVisitOutcomeReasonsApi)
  Future<Map<String, dynamic>> getVisitOutcomeReasons();

  @POST(ApiConstants.doctorVisitCompletionReportApi)
  Future<Map<String, dynamic>> submitCompletionReport(
    @Path("id") int id,
    @Body() Map<String, dynamic> body,
  );

  @PUT(ApiConstants.doctorVisitCompletionReportApi)
  Future<Map<String, dynamic>> updateCompletionReport(
    @Path("id") int id,
    @Body() Map<String, dynamic> body,
  );

  @POST(ApiConstants.doctorVisitEscalationApi)
  Future<Map<String, dynamic>> escalateVisit(
    @Path("id") int id,
    @Body() Map<String, dynamic> body,
  );

  @GET(ApiConstants.doctorVisitCompletionStatusApi)
  Future<Map<String, dynamic>> getCompletionStatus(
    @Path("id") int id,
  );

  // ── IV treatment ──────────────────────────────────────────────────────
  @GET(ApiConstants.ivFluidsCatalogueApi)
  Future<Map<String, dynamic>> getIvFluidsCatalogue();

  @POST(ApiConstants.doctorVisitIvReportApi)
  Future<Map<String, dynamic>> submitIvReport(
    @Path("id") int id,
    @Body() Map<String, dynamic> body,
  );

  // ── Procedures & Tasks ───────────────────────────────────────────────
  @GET(ApiConstants.doctorVisitProceduresApi)
  Future<Map<String, dynamic>> getVisitProcedures(
    @Path("id") int id,
  );

  @PATCH(ApiConstants.doctorVisitUpdateProcedureApi)
  Future<Map<String, dynamic>> updateVisitProcedure(
    @Path("id") int id,
    @Path("procedureId") int procedureId,
    @Body() Map<String, dynamic> body,
  );

  @GET(ApiConstants.doctorVisitTasksApi)
  Future<Map<String, dynamic>> getVisitTasks(
    @Path("id") int id,
  );

  @PATCH(ApiConstants.doctorVisitCompleteTaskApi)
  Future<Map<String, dynamic>> completeVisitTask(
    @Path("id") int id,
    @Path("taskId") int taskId,
  );

  // ── Trip routing & GPS tracking ─────────────────────────────────────
  @GET(ApiConstants.doctorRouteApi)
  Future<Map<String, dynamic>> getRoute();

  @POST(ApiConstants.doctorRouteReorderApi)
  Future<Map<String, dynamic>> reorderRoute(
    @Body() Map<String, dynamic> body,
  );

  // ── Profile (extended) ───────────────────────────────────────────────
  @PUT(ApiConstants.doctorUpdateProfileApi)
  Future<Map<String, dynamic>> updateDoctorProfile(
    @Body() Map<String, dynamic> body,
  );

  @POST(ApiConstants.doctorProfileAvatarApi)
  @MultiPart()
  Future<Map<String, dynamic>> updateDoctorAvatar(
    @Part(name: "avatar") File avatar,
  );

  @POST(ApiConstants.doctorSpecializationsApi)
  Future<Map<String, dynamic>> addSpecialization(
    @Body() Map<String, dynamic> body,
  );

  @DELETE(ApiConstants.doctorDeleteSpecializationApi)
  Future<BaseResponseModel> deleteSpecialization(
    @Path("id") int id,
  );
}
