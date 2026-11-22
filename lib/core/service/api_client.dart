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
import 'package:hospedale_provider_app/features/main_nurse/account/data/models/nurse_profile_model.dart';
import 'package:hospedale_provider_app/features/main_nurse/clinical/data/models/nurse_journal_model.dart';
import 'package:hospedale_provider_app/features/main_nurse/dashboard/data/models/nurse_dashboard_stats_model.dart';
import 'package:hospedale_provider_app/features/main_nurse/visits/data/models/nurse_visit_model.dart';
import 'package:hospedale_provider_app/features/notifications/data/models/get_notifications_response_model.dart';
import 'package:hospedale_provider_app/features/notifications/data/models/notifications_marked_as_read_response_model.dart';
import 'package:hospedale_provider_app/features/shared/call/data/models/call_token_model.dart';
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
    @Field('role') String role,
    @Field('fcm_token') String? fcmToken,
  );

  @POST(ApiConstants.loginAppleApi)
  @FormUrlEncoded()
  Future<LoginResponseModel> loginWithApple(
    @Field('apple_id') String appleId,
    @Field('name') String name,
    @Field('email') String email,
    @Field('identity_token') String identityToken,
    @Field('date_of_birth') String dateOfBirth,
    @Field('gender') String gender,
    @Field('role') String role,
    @Field('fcm_token') String? fcmToken,
  );

  @POST(ApiConstants.registerApi)
  Future<RegisterResponseModel> register(
    @Body() Map<String, dynamic> body,
  );

  @POST(ApiConstants.forgotPasswordApi)
  @FormUrlEncoded()
  Future<dynamic> forgotPassword(
    @Field('email') String email,
  );

  @POST(ApiConstants.resetPasswordApi)
  @FormUrlEncoded()
  Future<BaseResponseModel> resetPassword(
    @Field('email') String email,
    @Field('otp') String otp,
    @Field('password') String password,
    @Field('password_confirmation') String passwordConfirmation,
  );

  @POST(ApiConstants.updateFcmTokenApi)
  @FormUrlEncoded()
  Future<BaseResponseModel> updateFcmToken(
    @Field('fcm_token') String fcmToken,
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

  @GET(ApiConstants.doctorReportsApi)
  Future<dynamic> getDoctorPatientReports(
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
  Future<dynamic> getActiveCase();

  @GET(ApiConstants.doctorAiInsightsApi)
  Future<dynamic> getAiInsights();

  @GET(ApiConstants.doctorLiveAreaApi)
  Future<dynamic> getLiveArea();

  @GET(ApiConstants.doctorWellnessApi)
  Future<dynamic> getWellness();

  @GET(ApiConstants.doctorRecentActivityApi)
  Future<dynamic> getRecentActivity();

  @GET(ApiConstants.doctorRewardsApi)
  Future<dynamic> getRewards();

  @POST(ApiConstants.doctorRedeemRewardApi)
  Future<dynamic> redeemReward(
    @Body() Map<String, dynamic> body,
  );

  @GET(ApiConstants.doctorPriorityAlertsApi)
  Future<dynamic> getPriorityAlerts();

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
  Future<dynamic> getUnreadNotificationsCount();

  @POST(ApiConstants.notificationReadApi)
  Future<BaseResponseModel> markNotificationAsRead(
    @Path("id") String id,
  );

  // ── Earnings & Payouts ─────────────────────────────────────────────
  @GET(ApiConstants.doctorEarningsApi)
  Future<dynamic> getEarnings();

  @GET(ApiConstants.doctorEarningsWeeklyChartApi)
  Future<dynamic> getEarningsWeeklyChart();

  @GET(ApiConstants.doctorPayoutMethodsApi)
  Future<dynamic> getPayoutMethods();

  @POST(ApiConstants.doctorPayoutMethodsApi)
  Future<dynamic> addPayoutMethod(
    @Body() Map<String, dynamic> body,
  );

  @DELETE(ApiConstants.doctorDeletePayoutMethodApi)
  Future<BaseResponseModel> deletePayoutMethod(
    @Path("id") String id,
  );

  @POST(ApiConstants.doctorPayoutRequestsApi)
  Future<dynamic> requestPayout(
    @Body() Map<String, dynamic> body,
  );

  @GET(ApiConstants.doctorTransactionsApi)
  Future<dynamic> getTransactions();

  @GET(ApiConstants.doctorPendingPaymentsApi)
  Future<dynamic> getPendingPayments();

  // ── Professional Credentials ───────────────────────────────────────
  @GET(ApiConstants.doctorCredentialsApi)
  Future<dynamic> getCredentials();

  @POST(ApiConstants.doctorCredentialsApi)
  @MultiPart()
  Future<dynamic> addCredential(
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
  Future<dynamic> getCredentialsHistory();

  @GET(ApiConstants.doctorCredentialsReportApi)
  Future<dynamic> getCredentialsReport();

  // ── Quality Score ───────────────────────────────────────────────────
  @GET(ApiConstants.doctorQualityScoreApi)
  Future<dynamic> getQualityScore();

  @GET(ApiConstants.doctorWeeklyGoalsApi)
  Future<dynamic> getWeeklyGoals();

  @PUT(ApiConstants.doctorWeeklyGoalsApi)
  Future<dynamic> updateWeeklyGoals(
    @Body() Map<String, dynamic> body,
  );

  @GET(ApiConstants.doctorReviewsApi)
  Future<dynamic> getReviews();

  @GET(ApiConstants.doctorPerformanceTrendApi)
  Future<dynamic> getPerformanceTrend();

  // ── Availability ─────────────────────────────────────────────────────
  @GET(ApiConstants.doctorAvailabilityApi)
  Future<dynamic> getAvailability();

  @POST(ApiConstants.doctorAvailabilityApi)
  Future<dynamic> updateAvailability(
    @Body() Map<String, dynamic> body,
  );

  @GET(ApiConstants.doctorBreaksApi)
  Future<dynamic> getBreaks();

  @POST(ApiConstants.doctorBreaksApi)
  Future<dynamic> addBreak(
    @Body() Map<String, dynamic> body,
  );

  @PUT(ApiConstants.doctorUpdateBreakApi)
  Future<dynamic> updateBreak(
    @Path("id") int id,
    @Body() Map<String, dynamic> body,
  );

  @DELETE(ApiConstants.doctorDeleteBreakApi)
  Future<BaseResponseModel> deleteBreak(
    @Path("id") int id,
  );

  @GET(ApiConstants.doctorTimeOffApi)
  Future<dynamic> getTimeOff();

  @POST(ApiConstants.doctorTimeOffApi)
  Future<dynamic> addTimeOff(
    @Body() Map<String, dynamic> body,
  );

  @DELETE(ApiConstants.doctorDeleteTimeOffApi)
  Future<BaseResponseModel> deleteTimeOff(
    @Path("id") int id,
  );

  @GET(ApiConstants.doctorCoverageApi)
  Future<dynamic> getCoverage();

  @PUT(ApiConstants.doctorCoverageApi)
  Future<dynamic> updateCoverage(
    @Body() Map<String, dynamic> body,
  );

  @GET(ApiConstants.doctorDaySummaryApi)
  Future<dynamic> getDaySummary();

  // ── Patient profile (extended EMR) ──────────────────────────────────
  @GET(ApiConstants.doctorPatientConditionsApi)
  Future<dynamic> getPatientConditions(
    @Path("id") int id,
  );

  @POST(ApiConstants.doctorPatientConditionsApi)
  Future<dynamic> addPatientCondition(
    @Path("id") int id,
    @Body() Map<String, dynamic> body,
  );

  @DELETE(ApiConstants.doctorDeletePatientConditionApi)
  Future<BaseResponseModel> deletePatientCondition(
    @Path("id") int id,
    @Path("conditionId") int conditionId,
  );

  @GET(ApiConstants.doctorPatientMedicationsApi)
  Future<dynamic> getPatientMedications(
    @Path("id") int id,
  );

  @GET(ApiConstants.doctorPatientEmergencyContactApi)
  Future<dynamic> getPatientEmergencyContact(
    @Path("id") int id,
  );

  @GET(ApiConstants.doctorPatientConsentsApi)
  Future<dynamic> getPatientConsents(
    @Path("id") int id,
  );

  @GET(ApiConstants.doctorPatientVitalsHistoryApi)
  Future<dynamic> getPatientVitalsHistory(
    @Path("id") int id,
  );

  @GET(ApiConstants.doctorPatientAiFlagsApi)
  Future<dynamic> getPatientAiFlags(
    @Path("id") int id,
  );

  @GET(ApiConstants.doctorPatientSharedFilesApi)
  Future<dynamic> getPatientSharedFiles(
    @Path("id") int id,
  );

  @GET(ApiConstants.doctorPatientNotesApi)
  Future<dynamic> getPatientNotes(
    @Path("id") int id,
  );

  @POST(ApiConstants.doctorPatientNotesApi)
  Future<dynamic> addPatientNote(
    @Path("id") int id,
    @Body() Map<String, dynamic> body,
  );

  @PUT(ApiConstants.doctorUpdatePatientNoteApi)
  Future<dynamic> updatePatientNote(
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
  Future<dynamic> getPatientTimeline(
    @Path("id") int id,
  );

  @GET(ApiConstants.emrPatientCarePlansApi)
  Future<dynamic> getPatientCarePlans(
    @Path("id") int id,
  );

  @POST(ApiConstants.emrPatientCarePlansApi)
  Future<dynamic> addPatientCarePlan(
    @Path("id") int id,
    @Body() Map<String, dynamic> body,
  );

  // ── Service requests (visit-scoped) ─────────────────────────────────
  @GET(ApiConstants.doctorVisitLabRequestsApi)
  Future<dynamic> getVisitLabRequests(
    @Path("id") int id,
  );

  @POST(ApiConstants.doctorVisitLabRequestsApi)
  Future<dynamic> submitVisitLabRequest(
    @Path("id") int id,
    @Body() Map<String, dynamic> body,
  );

  @GET(ApiConstants.doctorVisitRadiologyRequestsApi)
  Future<dynamic> getVisitRadiologyRequests(
    @Path("id") int id,
  );

  @POST(ApiConstants.doctorVisitRadiologyRequestsApi)
  Future<dynamic> submitVisitRadiologyRequest(
    @Path("id") int id,
    @Body() Map<String, dynamic> body,
  );

  @GET(ApiConstants.labTestsCatalogueApi)
  Future<dynamic> getLabTestsCatalogue();

  @GET(ApiConstants.radiologyScanTypesApi)
  Future<dynamic> getRadiologyScanTypes();

  @GET(ApiConstants.radiologyAnatomicalRegionsApi)
  Future<dynamic> getRadiologyAnatomicalRegions();

  // ── AI SOAP note ──────────────────────────────────────────────────────
  @POST(ApiConstants.aiSoapNoteGenerateApi)
  Future<dynamic> generateSoapNote(
    @Body() Map<String, dynamic> body,
  );

  @GET(ApiConstants.doctorVisitSoapNoteApi)
  Future<dynamic> getVisitSoapNote(
    @Path("id") int id,
  );

  @PUT(ApiConstants.doctorVisitSoapNoteApi)
  Future<dynamic> updateVisitSoapNote(
    @Path("id") int id,
    @Body() Map<String, dynamic> body,
  );

  @POST(ApiConstants.doctorVisitSoapNoteFinalizeApi)
  Future<dynamic> finalizeVisitSoapNote(
    @Path("id") int id,
  );

  @GET(ApiConstants.doctorVisitDdxSuggestionsApi)
  Future<dynamic> getDdxSuggestions(
    @Path("id") int id,
  );

  // ── Medication administration (visit-scoped) ────────────────────────
  @GET(ApiConstants.doctorVisitMedicationsApi)
  Future<dynamic> getVisitMedications(
    @Path("id") int id,
  );

  @POST(ApiConstants.doctorVisitMedicationsApi)
  Future<dynamic> addVisitMedication(
    @Path("id") int id,
    @Body() Map<String, dynamic> body,
  );

  @POST(ApiConstants.doctorVisitMedicationsAdministerApi)
  Future<dynamic> administerVisitMedication(
    @Path("id") int id,
    @Body() Map<String, dynamic> body,
  );

  @PUT(ApiConstants.doctorVisitUpdateMedicationApi)
  Future<dynamic> updateVisitMedication(
    @Path("id") int id,
    @Path("medicationId") int medicationId,
    @Body() Map<String, dynamic> body,
  );

  @GET(ApiConstants.medicationsSearchApi)
  Future<dynamic> searchMedications(
    @Query("q") String query,
  );

  // ── Patient documentation ────────────────────────────────────────────
  @GET(ApiConstants.doctorPatientDocumentationApi)
  Future<dynamic> getPatientDocumentation(
    @Path("id") int id,
  );

  @POST(ApiConstants.doctorPatientDocumentationApi)
  Future<dynamic> addPatientDocumentation(
    @Path("id") int id,
    @Body() Map<String, dynamic> body,
  );

  @POST(ApiConstants.doctorPatientDocumentationAttachmentsApi)
  @MultiPart()
  Future<dynamic> addDocumentationAttachment(
    @Path("id") int id,
    @Path("documentationId") int documentationId,
    @Part(name: "attachment") File attachment,
  );

  @GET(ApiConstants.doctorVisitPhotosApi)
  Future<dynamic> getVisitPhotos(
    @Path("id") int id,
  );

  @POST(ApiConstants.doctorVisitPhotosApi)
  @MultiPart()
  Future<dynamic> addVisitPhoto(
    @Path("id") int id,
    @Part(name: "photo") File photo,
  );

  @PATCH(ApiConstants.doctorVisitVitalsUpdateApi)
  Future<dynamic> updateVisitVitals(
    @Path("id") int id,
    @Path("vitalsId") int vitalsId,
    @Body() Map<String, dynamic> body,
  );

  // ── Visit execution ──────────────────────────────────────────────────
  @POST(ApiConstants.doctorVisitVerifyPatientApi)
  Future<dynamic> verifyPatient(
    @Path("id") int id,
    @Body() Map<String, dynamic> body,
  );

  @GET(ApiConstants.doctorVisitCancellationReasonsApi)
  Future<dynamic> getCancellationReasons();

  @POST(ApiConstants.doctorVisitCannotProceedApi)
  Future<BaseResponseModel> cannotProceedWithVisit(
    @Path("id") int id,
    @Body() Map<String, dynamic> body,
  );

  @GET(ApiConstants.doctorVisitVitalInstructionsApi)
  Future<dynamic> getVitalInstructions(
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
  Future<dynamic> getVisitOutcomeReasons();

  @POST(ApiConstants.doctorVisitCompletionReportApi)
  Future<dynamic> submitCompletionReport(
    @Path("id") int id,
    @Body() Map<String, dynamic> body,
  );

  @PUT(ApiConstants.doctorVisitCompletionReportApi)
  Future<dynamic> updateCompletionReport(
    @Path("id") int id,
    @Body() Map<String, dynamic> body,
  );

  @POST(ApiConstants.doctorVisitEscalationApi)
  Future<dynamic> escalateVisit(
    @Path("id") int id,
    @Body() Map<String, dynamic> body,
  );

  @GET(ApiConstants.doctorVisitCompletionStatusApi)
  Future<dynamic> getCompletionStatus(
    @Path("id") int id,
  );

  // ── IV treatment ──────────────────────────────────────────────────────
  @GET(ApiConstants.ivFluidsCatalogueApi)
  Future<dynamic> getIvFluidsCatalogue();

  @POST(ApiConstants.doctorVisitIvReportApi)
  Future<dynamic> submitIvReport(
    @Path("id") int id,
    @Body() Map<String, dynamic> body,
  );

  // ── Procedures & Tasks ───────────────────────────────────────────────
  @GET(ApiConstants.doctorVisitProceduresApi)
  Future<dynamic> getVisitProcedures(
    @Path("id") int id,
  );

  @PATCH(ApiConstants.doctorVisitUpdateProcedureApi)
  Future<dynamic> updateVisitProcedure(
    @Path("id") int id,
    @Path("procedureId") int procedureId,
    @Body() Map<String, dynamic> body,
  );

  @GET(ApiConstants.doctorVisitTasksApi)
  Future<dynamic> getVisitTasks(
    @Path("id") int id,
  );

  @PATCH(ApiConstants.doctorVisitCompleteTaskApi)
  Future<dynamic> completeVisitTask(
    @Path("id") int id,
    @Path("taskId") int taskId,
  );

  // ── Trip routing & GPS tracking ─────────────────────────────────────
  @GET(ApiConstants.doctorRouteApi)
  Future<dynamic> getRoute();

  @POST(ApiConstants.doctorRouteReorderApi)
  Future<dynamic> reorderRoute(
    @Body() Map<String, dynamic> body,
  );

  // ── Profile (extended) ───────────────────────────────────────────────
  @PUT(ApiConstants.doctorUpdateProfileApi)
  Future<dynamic> updateDoctorProfile(
    @Body() Map<String, dynamic> body,
  );

  @POST(ApiConstants.doctorProfileAvatarApi)
  @MultiPart()
  Future<dynamic> updateDoctorAvatar(
    @Part(name: "avatar") File avatar,
  );

  @POST(ApiConstants.doctorSpecializationsApi)
  Future<dynamic> addSpecialization(
    @Body() Map<String, dynamic> body,
  );

  @DELETE(ApiConstants.doctorDeleteSpecializationApi)
  Future<BaseResponseModel> deleteSpecialization(
    @Path("id") int id,
  );

  // ── Nurse / Profile & Shifts ─────────────────────────────────────────
  @GET(ApiConstants.nurseProfileApi)
  Future<NurseProfileResponseModel> getNurseProfile();

  @PUT(ApiConstants.nurseProfileApi)
  Future<NurseProfileResponseModel> updateNurseProfile(
    @Body() Map<String, dynamic> body,
  );

  @GET(ApiConstants.nurseShiftStatusApi)
  Future<NurseShiftStatusResponseModel> getNurseShiftStatus();

  @POST(ApiConstants.nurseShiftClockInApi)
  Future<NurseShiftStatusResponseModel> nurseShiftClockIn(
    @Body() Map<String, dynamic> body,
  );

  @POST(ApiConstants.nurseShiftClockOutApi)
  Future<NurseShiftStatusResponseModel> nurseShiftClockOut(
    @Body() Map<String, dynamic> body,
  );

  @GET(ApiConstants.nurseAvailabilityApi)
  Future<NurseAvailabilityResponseModel> getNurseAvailability();

  @POST(ApiConstants.nurseAvailabilityApi)
  Future<NurseAvailabilityResponseModel> updateNurseAvailability(
    @Body() Map<String, dynamic> body,
  );

  @POST(ApiConstants.nurseEmergencyStandbyApi)
  Future<BaseResponseModel> updateNurseEmergencyStandby(
    @Body() Map<String, dynamic> body,
  );

  @GET(ApiConstants.nurseCredentialsApi)
  Future<NurseCredentialsResponseModel> getNurseCredentials();

  @POST(ApiConstants.nurseCredentialsApi)
  Future<NurseCredentialsResponseModel> addNurseCredential(
    @Body() Map<String, dynamic> body,
  );

  @DELETE(ApiConstants.nurseDeleteCredentialApi)
  Future<BaseResponseModel> deleteNurseCredential(@Path("id") int id);

  // ── Nurse / Dashboard & Map Route ────────────────────────────────────
  @GET(ApiConstants.nurseDashboardStatsApi)
  Future<NurseDashboardStatsResponseModel> getNurseDashboardStats();

  @GET(ApiConstants.nurseLiveAreaApi)
  Future<dynamic> getNurseLiveArea();

  @GET(ApiConstants.nurseRouteApi)
  Future<NurseRouteResponseModel> getNurseRoute(@Query("tab") String? tab);

  @POST(ApiConstants.nurseRouteOptimizeApi)
  Future<NurseRouteResponseModel> optimizeNurseRoute(
    @Body() Map<String, dynamic> body,
  );

  // ── Nurse / Waiting Patients & Quota ─────────────────────────────────
  @GET(ApiConstants.nurseWaitingPatientsApi)
  Future<NurseWaitingPatientsResponseModel> getNurseWaitingPatients(
    @Query("department") String? department,
    @Query("status") String? status,
  );

  @GET(ApiConstants.nursePatientSearchApi)
  Future<NursePatientSearchResponseModel> searchNursePatients(
    @Query("q") String query,
  );

  @POST(ApiConstants.nursePatientVerifyIdentityApi)
  Future<BaseResponseModel> verifyNursePatientIdentity(
    @Path("id") int id,
    @Body() Map<String, dynamic> body,
  );

  @GET(ApiConstants.nursePatientPackagesApi)
  Future<dynamic> getNursePatientPackages(@Path("id") int id);

  // ── Nurse / Visit Scheduling & List ──────────────────────────────────
  @POST(ApiConstants.nurseScheduleVisitApi)
  Future<BaseResponseModel> scheduleNurseVisit(
    @Body() Map<String, dynamic> body,
  );

  @GET(ApiConstants.nurseVisitsApi)
  Future<NurseVisitsResponseModel> getNurseVisits(
    @Query("date") String? date,
    @Query("status") String? status,
  );

  @GET(ApiConstants.nurseVisitCancellationReasonsApi)
  Future<dynamic> getNurseVisitCancellationReasons();

  @POST(ApiConstants.nurseVisitCannotProceedApi)
  Future<BaseResponseModel> nurseVisitCannotProceed(
    @Path("id") int id,
    @Body() Map<String, dynamic> body,
  );

  // ── Nurse / Patient 360 & Pre-Visit ──────────────────────────────────
  @GET(ApiConstants.nurseVisitDetailApi)
  Future<NurseVisitDetailResponseModel> getNurseVisitDetail(
    @Path("id") int id,
  );

  @GET(ApiConstants.nursePatientAllergyCrosscheckApi)
  Future<dynamic> getNursePatientAllergyCrosscheck(
    @Path("id") int id,
    @Query("medication_name") String? medicationName,
  );

  @GET(ApiConstants.nursePatientVitalsHistoryApi)
  Future<dynamic> getNursePatientVitalsHistory(
    @Path("id") int id,
  );

  // ── Nurse / Workflow State & GPS Tracking ────────────────────────────
  @PATCH(ApiConstants.nurseVisitStatusApi)
  Future<BaseResponseModel> updateNurseVisitStatus(
    @Path("id") int id,
    @Body() Map<String, dynamic> body,
  );

  @PUT(ApiConstants.nurseVisitLocationApi)
  Future<dynamic> updateNurseVisitLocation(
    @Path("id") int id,
    @Body() Map<String, dynamic> body,
  );

  // ── Nurse / Clinical Documentation & Procedures ──────────────────────
  @GET(ApiConstants.nurseClinicalWorkspaceApi)
  Future<dynamic> getNurseClinicalWorkspace();

  @POST(ApiConstants.nurseClinicalScanMedsApi)
  Future<dynamic> scanNurseClinicalMeds(@Body() Map<String, dynamic> body);

  @POST(ApiConstants.nurseClinicalNotesApi)
  Future<BaseResponseModel> addNurseClinicalNote(
    @Body() Map<String, dynamic> body,
  );

  @POST(ApiConstants.nurseVisitVitalsApi)
  Future<BaseResponseModel> recordNurseVisitVitals(
    @Path("id") int id,
    @Body() Map<String, dynamic> body,
  );

  @GET(ApiConstants.nurseVisitTasksApi)
  Future<NurseVisitTasksResponseModel> getNurseVisitTasks(
    @Path("id") int id,
  );

  @PATCH(ApiConstants.nurseVisitCompleteTaskApi)
  Future<BaseResponseModel> updateNurseVisitTask(
    @Path("id") int id,
    @Path("taskId") String taskId,
    @Body() Map<String, dynamic> body,
  );

  @GET(ApiConstants.nurseCataloguesApi)
  Future<dynamic> getNurseCatalogues();

  @POST(ApiConstants.nurseVisitCannulationApi)
  Future<BaseResponseModel> recordNurseVisitCannulation(
    @Path("id") int id,
    @Body() Map<String, dynamic> body,
  );

  @POST(ApiConstants.nurseVisitMedicationsAdministerApi)
  Future<BaseResponseModel> administerNurseVisitMedication(
    @Path("id") int id,
    @Body() Map<String, dynamic> body,
  );

  @POST(ApiConstants.nurseVisitWoundCareApi)
  Future<BaseResponseModel> recordNurseVisitWoundCare(
    @Path("id") int id,
    @Body() Map<String, dynamic> body,
  );

  @GET(ApiConstants.nurseVisitPhotosApi)
  Future<dynamic> getNurseVisitPhotos(
    @Path("id") int id,
  );

  @POST(ApiConstants.nurseVisitPhotosApi)
  Future<BaseResponseModel> addNurseVisitPhoto(
    @Path("id") int id,
    @Body() Map<String, dynamic> body,
  );

  @DELETE(ApiConstants.nurseVisitDeletePhotoApi)
  Future<BaseResponseModel> deleteNurseVisitPhoto(
    @Path("id") int id,
    @Path("photoId") int photoId,
  );

  // ── Nurse / Emergency SOS & Escalation ───────────────────────────────
  @POST(ApiConstants.nurseVisitEmergencyApi)
  Future<BaseResponseModel> triggerNurseVisitEmergency(
    @Path("id") int id,
    @Body() Map<String, dynamic> body,
  );

  @POST(ApiConstants.nurseVisitEscalateApi)
  Future<BaseResponseModel> escalateNurseVisit(
    @Path("id") int id,
    @Body() Map<String, dynamic> body,
  );

  // ── Nurse / Completion & Quota Deduction ─────────────────────────────
  @GET(ApiConstants.nurseVisitCompletionStatusApi)
  Future<dynamic> getNurseVisitCompletionStatus(
    @Path("id") int id,
  );

  @POST(ApiConstants.nurseVisitCompleteApi)
  Future<BaseResponseModel> completeNurseVisit(
    @Path("id") int id,
    @Body() Map<String, dynamic> body,
  );

  @POST(ApiConstants.nurseVisitReportApi)
  Future<BaseResponseModel> submitNurseVisitReport(
    @Path("id") int id,
    @Body() Map<String, dynamic> body,
  );

  @POST(ApiConstants.nurseVisitFollowUpApi)
  Future<BaseResponseModel> scheduleNurseVisitFollowUp(
    @Path("id") int id,
    @Body() Map<String, dynamic> body,
  );

  // ── Nurse / Journals & Offline Sync ──────────────────────────────────
  @GET(ApiConstants.nurseJournalFiltersApi)
  Future<NurseJournalFiltersResponseModel> getNurseJournalFilters();

  @GET(ApiConstants.nurseJournalsApi)
  Future<NurseJournalsResponseModel> getNurseJournals(
    @Query("site") String? site,
    @Query("department") String? department,
    @Query("q") String? query,
    @Query("page") int? page,
    @Query("per_page") int? perPage,
  );

  @GET(ApiConstants.nurseJournalDetailApi)
  Future<NurseJournalDetailResponseModel> getNurseJournalDetail(
    @Path("id") int id,
  );

  @POST(ApiConstants.nurseJournalsApi)
  Future<BaseResponseModel> createNurseJournal(
    @Body() Map<String, dynamic> body,
  );

  @POST(ApiConstants.nurseSyncOfflineApi)
  Future<dynamic> syncNurseOffline(
    @Body() Map<String, dynamic> body,
  );

  // ── Real-time consultation (Agora RTC + Pusher signaling) ────────────────
  @POST(ApiConstants.broadcastingAuthApi)
  @FormUrlEncoded()
  Future<dynamic> broadcastingAuth(
    @Field('socket_id') String socketId,
    @Field('channel_name') String channelName,
  );

  @GET(ApiConstants.bookingCallTokenApi)
  Future<CallTokenResponseModel> getCallToken(
    @Path("id") int id,
  );

  @POST(ApiConstants.bookingJoinCallApi)
  Future<dynamic> joinCall(
    @Path("id") int id,
  );

  @POST(ApiConstants.bookingEndCallApi)
  Future<dynamic> endCall(
    @Path("id") int id,
  );
}
