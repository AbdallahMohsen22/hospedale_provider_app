class ApiConstants {
  ApiConstants._();

  // API headers
  static const String applicationJson = "application/json";
  static const apiTimeOut = 60000;

  // API endpoints
  static const apiBaseUrl = "https://admin.hospedale.com/api/v1/";
  static const imageUrl = "https://admin.hospedale.com/";

  //ِAuth
  static const loginApi = "login";
  static const registerApi = "register";
  static const forgotPasswordApi = "forget-password";
  static const resetPasswordApi = "reset-password";
  static const verifyOtpApi = "otp-verification";
  static const loginGoogleApi = "login/google";
  static const loginAppleApi = "login/apple";
  static const logoutApi = "logout";
  static const deleteAccountApi = "delete-account";
  static const verifyIdentityApi = "verify-identity";
  static const updateFcmTokenApi =
      "fcm-token"; // POST  After login and registration send fcm_token in body and update on every login

  // Chat / messaging
  static const chatListApi = "chats"; // GET
  static const chatMessagesApi = "chats/{id}/msgs"; // GET
  static const chatSendMessageApi = "chats/send"; // POST
  static const patientMyDoctorsApi =
      "patient/my-doctors"; // GET  contacts a provider can start a chat with
  static const addChatApi =
      "add/chat"; // POST  send receiver_id, message in request body to start a chat
  static const addSupportChatApi =
      "add/chat"; // POST  send chat_type = support , message in request body to chat with support

  // Account
  static const getProfileApi = "get-profile"; // GET
  static const updateProfileApi = "update-profile"; // PUT

  //Notifications
  static const getNotificationsApi = "notifications"; // GET
  static const deleteNotificationsApi = "notification/{id}"; // DELETE
  static const readNotificationsApi = "notifications/read"; // PATCH

  // Static content
  static const privacyPolicyApi = "privacy-policy"; // GET
  static const termsAndConditionsApi = "terms-and-conditions"; // GET

  // Real-time consultation (Agora RTC media + Pusher call-lifecycle signaling)
  static const broadcastingAuthApi = "broadcasting/auth"; // POST
  static const bookingCallTokenApi = "bookings/{id}/call-token"; // GET
  static const bookingJoinCallApi = "bookings/{id}/join-call"; // POST
  static const bookingEndCallApi = "bookings/{id}/end-call"; // POST

  // Doctor / Nurse (provider)
  static const doctorSlotsApi = "doctors/{id}/slots"; // GET
  static const doctorStatusApi = "doctor/status"; // GET
  static const updateDoctorStatusApi = "doctor/status"; // PUT
  static const doctorStatisticsApi = "doctor/statistics"; // GET
  static const doctorProfileApi = "doctor/profile"; // GET
  static const doctorScheduleApi = "doctor/schedule"; // GET
  static const doctorAddSlotsApi = "doctor/slots"; // POST
  static const doctorDeleteSlotsApi = "doctor/slots/{id}"; // DELETE
  static const doctorAnalyticsApi = "doctor/analytics"; // GET
  static const doctorPatientsApi = "doctor/patients"; // GET
  static const doctorPatientSearchApi = "doctor/patients/search?q"; // GET
  static const doctorPatientProfileApi = "doctor/patients/{id}"; // GET
  static const doctorReportsApi = "doctor/patients/{id}/reports"; // GET
  static const doctorAvailableAssignmentApi = "available-assignments"; // GET
  static const doctorAcceptAssignmentApi = "accept-assignment"; // POST
  static const doctorDeclineAssignmentApi = "decline-assignment"; // POST
  static const doctorActiveAssignmentApi = "active-assignment"; // GET
  static const doctorVisitExecutionApi = "visit-execution"; // GET
  static const doctorVisitDetailsApi = "doctor/visits/{id}"; // GET
  static const doctorVisitArriveApi = "doctor/visits/{id}/arrive"; // PATCH
  static const doctorVisitStartApi = "doctor/visits/{id}/start"; // PATCH
  static const doctorVisitCompleteApi = "doctor/visits/{id}/complete"; // PATCH
  static const doctorVisitTrackingApi = "doctor/visits/{id}/tracking"; // GET
  static const doctorVisitVitalsApi = "doctor/visits/{id}/vitals"; // POST
  static const doctorVisitReportApi = "doctor/visits/{id}/report"; // POST

  // ClinicalForms
  static const getClinicalFormsApi = "clinical-forms"; // GET
  static const getOneClinicalFormsApi = "clinical-forms/{formId}"; // GET
  static const getMySubmissionsClinicalFormsApi =
      "clinical-forms/my-submissions"; // GET
  static const getOneMySubmissionsClinicalFormsApi =
      "clinical-forms/my-submissions/{submissionId}"; // GET
  static const submitClinicalFormsApi =
      "clinical-forms/{formId}/submit"; // POST
  static const updateSubmissionApi =
      "clinical-forms/my-submissions/{submissionId}"; // PUT
  static const deleteSubmissionApi =
      "clinical-forms/my-submissions/{submissionId}"; // DELETE

  // Doctor Home dashboard
  static const doctorActiveCaseApi = "doctor/active-case"; // GET
  static const doctorAiInsightsApi = "doctor/ai-insights"; // GET
  static const doctorLiveAreaApi = "doctor/live-area"; // GET
  static const doctorWellnessApi = "doctor/wellness"; // GET
  static const doctorRecentActivityApi = "doctor/recent-activity"; // GET
  static const doctorRewardsApi = "doctor/rewards"; // GET
  static const doctorRedeemRewardApi = "doctor/rewards/redeem"; // POST
  static const doctorPriorityAlertsApi = "doctor/priority-alerts"; // GET
  static const doctorPriorityAlertsMarkAllReadApi =
      "doctor/priority-alerts/mark-all-read"; // PATCH
  static const doctorPriorityAlertDismissApi =
      "doctor/priority-alerts/{id}/dismiss"; // PATCH
  static const emergencyDispatchApi = "emergency/dispatch"; // POST
  static const notificationsUnreadCountApi =
      "notifications/unread-count"; // GET
  static const notificationReadApi = "notifications/{id}/read"; // POST
  static const doctorNotificationsApi = "doctor/notifications"; // GET

  // Earnings & Payouts
  static const doctorEarningsApi = "doctor/earnings"; // GET
  static const doctorEarningsWeeklyChartApi =
      "doctor/earnings/weekly-chart"; // GET
  static const doctorPayoutMethodsApi = "doctor/payout-methods"; // GET/POST
  static const doctorDeletePayoutMethodApi =
      "doctor/payout-methods/{id}"; // DELETE
  static const doctorPayoutRequestsApi = "doctor/payout-requests"; // POST
  static const doctorTransactionsApi = "doctor/transactions"; // GET
  static const doctorPendingPaymentsApi = "doctor/pending-payments"; // GET

  // Professional Credentials
  static const doctorCredentialsApi = "doctor/credentials"; // GET/POST
  static const doctorDeleteCredentialApi = "doctor/credentials/{id}"; // DELETE
  static const doctorCredentialsHistoryApi =
      "doctor/credentials/history"; // GET
  static const doctorCredentialsReportApi = "doctor/credentials/report"; // GET

  // Quality Score
  static const doctorQualityScoreApi = "doctor/quality-score"; // GET
  static const doctorWeeklyGoalsApi = "doctor/weekly-goals"; // GET/PUT
  static const doctorReviewsApi = "doctor/reviews"; // GET
  static const doctorPerformanceTrendApi = "doctor/performance-trend"; // GET

  // Availability
  static const doctorAvailabilityApi = "doctor/availability"; // GET/POST
  static const doctorBreaksApi = "doctor/breaks"; // GET/POST
  static const doctorUpdateBreakApi = "doctor/breaks/{id}"; // PUT
  static const doctorDeleteBreakApi = "doctor/breaks/{id}"; // DELETE
  static const doctorTimeOffApi = "doctor/time-off"; // GET/POST
  static const doctorDeleteTimeOffApi = "doctor/time-off/{id}"; // DELETE
  static const doctorCoverageApi = "doctor/coverage"; // GET/PUT
  static const doctorDaySummaryApi = "doctor/day-summary"; // GET

  // Patient profile (extended EMR)
  static const doctorPatientConditionsApi =
      "doctor/patients/{id}/conditions"; // GET/POST
  static const doctorDeletePatientConditionApi =
      "doctor/patients/{id}/conditions/{conditionId}"; // DELETE
  static const doctorPatientMedicationsApi =
      "doctor/patients/{id}/medications"; // GET
  static const doctorPatientEmergencyContactApi =
      "doctor/patients/{id}/emergency-contact"; // GET
  static const doctorPatientConsentsApi =
      "doctor/patients/{id}/consents"; // GET
  static const doctorPatientVitalsHistoryApi =
      "doctor/patients/{id}/vitals-history"; // GET
  static const doctorPatientAiFlagsApi = "doctor/patients/{id}/ai-flags"; // GET
  static const doctorPatientSharedFilesApi =
      "doctor/patients/{id}/shared-files"; // GET
  static const doctorPatientNotesApi = "doctor/patients/{id}/notes"; // GET/POST
  static const doctorUpdatePatientNoteApi =
      "doctor/patients/{id}/notes/{noteId}"; // PUT
  static const doctorDeletePatientNoteApi =
      "doctor/patients/{id}/notes/{noteId}"; // DELETE
  static const doctorMarkMedicationTakenApi =
      "doctor/patients/{id}/medications/{medicationId}/mark-taken"; // POST
  static const doctorSkipMedicationApi =
      "doctor/patients/{id}/medications/{medicationId}/skip"; // POST

  // Unified Health Feed / Care Plan (EMR)
  static const emrPatientTimelineApi = "emr/patients/{id}/timeline"; // GET
  static const emrPatientCarePlansApi =
      "emr/patients/{id}/care-plans"; // GET/POST

  // Service requests (visit-scoped)
  static const doctorVisitLabRequestsApi =
      "doctor/visits/{id}/lab-requests"; // GET/POST
  static const doctorVisitRadiologyRequestsApi =
      "doctor/visits/{id}/radiology-requests"; // GET/POST
  static const labTestsCatalogueApi = "lab-tests/catalogue"; // GET
  static const radiologyScanTypesApi = "radiology/scan-types"; // GET
  static const radiologyAnatomicalRegionsApi =
      "radiology/anatomical-regions"; // GET

  // AI SOAP note
  static const aiSoapNoteGenerateApi = "ai/soap-note/generate"; // POST
  static const doctorVisitSoapNoteApi =
      "doctor/visits/{id}/soap-note"; // GET/PUT
  static const doctorVisitSoapNoteFinalizeApi =
      "doctor/visits/{id}/soap-note/finalize"; // POST
  static const doctorVisitDdxSuggestionsApi =
      "doctor/visits/{id}/ddx-suggestions"; // GET

  // Medication administration (visit-scoped)
  static const doctorVisitMedicationsApi =
      "doctor/visits/{id}/medications"; // GET/POST
  static const doctorVisitMedicationsAdministerApi =
      "doctor/visits/{id}/medications/administer"; // POST
  static const doctorVisitUpdateMedicationApi =
      "doctor/visits/{id}/medications/{medicationId}"; // PUT
  static const medicationsSearchApi = "medications/search"; // GET

  // Patient documentation
  static const doctorPatientDocumentationApi =
      "doctor/patients/{id}/documentation"; // GET/POST/PUT/DELETE
  static const doctorPatientDocumentationAttachmentsApi =
      "doctor/patients/{id}/documentation/{documentationId}/attachments"; // POST
  static const doctorVisitPhotosApi =
      "doctor/visits/{id}/photos"; // GET/POST/DELETE
  static const doctorVisitVitalsUpdateApi =
      "doctor/visits/{id}/vitals/{vitalsId}"; // PATCH

  // Visit execution
  static const doctorVisitVerifyPatientApi =
      "doctor/visits/{id}/verify-patient"; // POST
  static const doctorVisitCancellationReasonsApi =
      "doctor/visits/cancellation-reasons"; // GET
  static const doctorVisitCannotProceedApi =
      "doctor/visits/{id}/cannot-proceed"; // POST
  static const doctorVisitVitalInstructionsApi =
      "doctor/visits/{id}/vital-instructions"; // GET
  static const doctorVisitEnRouteApi = "doctor/visits/{id}/en-route"; // PATCH
  static const doctorVisitLocationApi = "doctor/visits/{id}/location"; // POST

  // Visit completion
  static const doctorVisitOutcomeReasonsApi =
      "doctor/visit-outcome-reasons"; // GET
  static const doctorVisitCompletionReportApi =
      "doctor/visits/{id}/completion-report"; // POST/PUT
  static const doctorVisitEscalationApi =
      "doctor/visits/{id}/escalation"; // POST
  static const doctorVisitCompletionStatusApi =
      "doctor/visits/{id}/completion-status"; // GET

  // IV treatment
  static const ivFluidsCatalogueApi = "iv-fluids"; // GET
  static const doctorVisitIvReportApi = "doctor/visits/{id}/iv-report"; // POST

  // Procedures & Tasks (visit-scoped checklist)
  static const doctorVisitProceduresApi =
      "doctor/visits/{id}/procedures"; // GET
  static const doctorVisitUpdateProcedureApi =
      "doctor/visits/{id}/procedures/{procedureId}"; // PATCH
  static const doctorVisitTasksApi = "doctor/visits/{id}/tasks"; // GET
  static const doctorVisitCompleteTaskApi =
      "doctor/visits/{id}/tasks/{taskId}/complete"; // PATCH

  // Trip routing & GPS tracking
  static const doctorRouteApi = "doctor/route"; // GET
  static const doctorRouteReorderApi = "doctor/route/reorder"; // POST
  static const trackingSessionStartApi = "tracking/session/start"; // POST
  static const trackingSessionUpdateApi = "tracking/session/update"; // POST
  static const trackingSessionEndApi = "tracking/session/end"; // POST

  // Profile (extended)
  static const doctorUpdateProfileApi = "doctor/profile"; // PUT
  static const doctorProfileAvatarApi = "doctor/profile/avatar"; // POST
  static const doctorSpecializationsApi = "doctor/specializations"; // POST
  static const doctorDeleteSpecializationApi =
      "doctor/specializations/{id}"; // DELETE

  /// Nurse Endpoints
  // Profile & Shifts
  static const nurseProfileApi = "nurse/profile"; // GET/PUT
  static const nurseShiftStatusApi = "nurse/shift/status"; // GET
  static const nurseShiftClockInApi = "nurse/shift/clock-in"; // POST
  static const nurseShiftClockOutApi = "nurse/shift/clock-out"; // POST
  static const nurseAvailabilityApi = "nurse/availability"; // GET/POST

  // Dashboard & Map Route
  static const nurseDashboardStatsApi = "nurse/dashboard-stats"; // GET
  static const nurseLiveAreaApi = "nurse/live-area"; // GET
  static const nurseRouteApi = "nurse/route"; // GET
  static const nurseRouteOptimizeApi = "nurse/route/optimize"; // POST

  // Emergency standby (distinct from the availability toggle's
  // emergency_standby field - a dedicated on/off endpoint)
  static const nurseEmergencyStandbyApi = "nurse/emergency-standby"; // POST

  // Own credentials (license/certification records the nurse manages) -
  // distinct from the read-only credentials array in the profile response
  static const nurseCredentialsApi = "nurse/credentials"; // GET/POST
  static const nurseDeleteCredentialApi = "nurse/credentials/{id}"; // DELETE

  // Waiting Patients & Quota
  static const nurseWaitingPatientsApi = "nurse/waiting-patients"; // GET
  static const nursePatientSearchApi = "nurse/patients/search"; // GET
  static const nursePatientPackagesApi = "nurse/patients/{id}/packages"; // GET
  static const nursePatientVerifyIdentityApi =
      "nurse/patients/{id}/verify-identity"; // POST

  // Visit Scheduling & List
  static const nurseScheduleVisitApi = "nurse/visits/schedule"; // POST
  static const nurseVisitsApi = "nurse/visits"; // GET
  static const nurseVisitCancellationReasonsApi =
      "nurse/visits/cancellation-reasons"; // GET
  static const nurseVisitCannotProceedApi =
      "nurse/visits/{id}/cannot-proceed"; // POST

  // Patient 360 & Pre-Visit
  static const nurseVisitDetailApi = "nurse/visits/{id}"; // GET
  static const nursePatientAllergyCrosscheckApi =
      "nurse/patients/{id}/allergy-crosscheck"; // GET
  static const nursePatientVitalsHistoryApi =
      "nurse/patients/{id}/vitals-history"; // GET

  // Workflow State & GPS Tracking
  static const nurseVisitStatusApi = "nurse/visits/{id}/status"; // PATCH
  static const nurseVisitLocationApi = "nurse/visits/{id}/location"; // PUT

  // Clinical Documentation & Procedures
  static const nurseClinicalWorkspaceApi = "nurse/clinical/workspace"; // GET
  static const nurseClinicalScanMedsApi = "nurse/clinical/scan-meds"; // POST
  static const nurseClinicalNotesApi = "nurse/clinical/notes"; // POST
  static const nurseVisitVitalsApi = "nurse/visits/{id}/vitals"; // POST
  static const nurseVisitTasksApi = "nurse/visits/{id}/tasks"; // GET
  static const nurseVisitCompleteTaskApi =
      "nurse/visits/{id}/tasks/{taskId}"; // PATCH
  static const nurseCataloguesApi = "nurse/catalogues"; // GET
  static const nurseVisitCannulationApi =
      "nurse/visits/{id}/cannulation"; // POST
  static const nurseVisitMedicationsAdministerApi =
      "nurse/visits/{id}/medications/administer"; // POST
  static const nurseVisitWoundCareApi = "nurse/visits/{id}/wound-care"; // POST
  static const nurseVisitPhotosApi = "nurse/visits/{id}/photos"; // GET/POST
  static const nurseVisitDeletePhotoApi =
      "nurse/visits/{id}/photos/{photoId}"; // DELETE

  // Emergency SOS & Escalation
  static const nurseVisitEmergencyApi = "nurse/visits/{id}/emergency"; // POST
  static const nurseVisitEscalateApi = "nurse/visits/{id}/escalate"; // POST

  // Completion & Quota Deduction
  static const nurseVisitCompletionStatusApi =
      "nurse/visits/{id}/completion-status"; // GET
  static const nurseVisitCompleteApi = "nurse/visits/{id}/complete"; // POST
  static const nurseVisitReportApi = "nurse/visits/{id}/report"; // POST
  static const nurseVisitFollowUpApi = "nurse/visits/{id}/follow-up"; // POST

  // Journals & Offline Sync
  static const nurseJournalFiltersApi = "nurse/journal-filters"; // GET
  static const nurseJournalsApi = "nurse/journals"; // GET/POST
  static const nurseJournalDetailApi = "nurse/journals/{id}"; // GET
  static const nurseSyncOfflineApi = "nurse/sync-offline"; // POST
}
