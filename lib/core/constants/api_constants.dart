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
  // Patient
  static const patientBookingListApi = "my-bookings"; // GET
  static const patientBookingHistoryListApi = "patient/history"; // GET
  static const patientBookingDetailsApi = "my-bookings/{id}"; // GET
  static const patientCancleBookingApi = "bookings/{id}/cancel"; // PATCH
  static const patientReviewBookingApi = "bookings/{id}/review"; // POST
  static const patientQuickBookingApi = "quick-booking"; // POST
  static const patientBookNurseVisitApi = "book-nurse-visit"; // POST
  static const patientBookImagingVisitApi = "book-imagining-visit"; // POST
  static const patientBookOrthopedistVisitApi =
      "book-orthopedist-visit"; // POST
  static const patientBookHomeCareApi = "book-home-care"; // POST
  static const patientBookWithDoctorApi = "bookings"; // POST

  static const patientFamilyMembersApi = "patient/family"; // GET
  static const patientAddFamilyMembersApi = "patient/family"; // POST
  static const patientEditFamilyMembersApi = "patient/family/{id}"; // PUT
  static const patientDeleteFamilyMembersApi = "patient/family/{id}"; // DELETE

  static const chatListApi = "chats"; // GET
  static const chatMessagesApi = "chats/{id}/msgs"; // GET
  static const chatSendMessageApi = "chats/send"; // POST
  static const patientMyDoctorsApi =
      "patient/my-doctors"; // GET  get all doctors that patient has booked with and can chat with them
  static const addChatApi =
      "add/chat"; // POST  send doctor_id , message in request body to chat with doctor
  static const addSupportChatApi =
      "add/chat"; // POST  send chat_type = support , message in request body to chat with support

  static const feedbackApi = "feedback"; // POST
  static const getFeedbackListApi = "feedback"; // GET

  static const allAllergiesApi = "allergies"; // GET
  static const patientAllergiesApi = "patient/allergies"; // GET
  static const patientAddAllergiesApi = "patient/allergies"; // POST
  static const patientDeleteAllergiesApi = "patient/allergies/{id}"; // DELETE
  static const getEmrApi = "patient/emr"; // GET patient medical records
  static const getSavedLocationsApi = "saved-locations"; // GET
  static const addSavedLocationApi = "saved-locations"; // POST
  static const addMedicalFilesApi = "medical-files"; // POST
  static const getMedicalFilesApi = "medical-files"; // GET

  // Settings
  static const patientMedicalDataApi = "medical-data"; // GET
  static const patientAddMedicalDataApi = "medical-data"; // POST
  static const privacyPolicyApi = "privacy-policy"; // GET
  static const termsAndConditionsApi = "terms-and-conditions"; // GET
  static const contactUsApi = "contact-us"; // GET
  static const socialLinksApi = "social-links"; // GET
  static const offersApi = "offers"; // GET

  // Payments
  static const getPaymentsApi = "payments"; // GET
  static const checkoutPaymentApi = "payments/checkout"; // POST
  static const paymentDetailsApi = "payments/{id}"; // GET

  //Notifications
  static const getNotificationsApi = "notifications"; // GET
  static const deleteNotificationsApi = "notification/{id}"; // DELETE
  static const readNotificationsApi = "notifications/read"; // PATCH

  // Public
  static const patientSpecializationsApi = "specializations"; // GET
  static const patientServicesApi = "services"; // GET
  static const patientOneServiceDetailsApi = "services/{serviceId}"; // GET
  static const getProfileApi = "get-profile"; // GET
  static const updateProfileApi = "update-profile"; // PUT
  static const inviteFriendApi = "invite-friend"; // POST

  // Doctor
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

  // VitalSigns
  static const getPatientVitalsApi = "patient/vitals"; // GET
  static const addPatientVitalsApi = "patient/vitals"; // POST
  static const getLatestVitalsApi = "patient/vitals/latest"; // GET
  static const onePatientVitalDetailsApi = "patient/vitals/{id}"; // GET
  static const deletePatientVitalApi = "patient/vitals/{id}"; // DELETE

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
}
