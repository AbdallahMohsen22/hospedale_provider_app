// ---------------------------------------------------------------------------
// Route name constants for AppRouters.routeGenerator (router_generator.dart).
// Grouped by the area of the app that owns the destination, not by which
// role currently uses it - several "Doctor" routes below are pushed by both
// doctor and nurse screens today (see the "Shared Provider Routes" section),
// since the backend serves both roles from the same endpoints.
// ---------------------------------------------------------------------------

const String onBoardingRoute = '/onBoardingRoute';
const String mainViewPageRoute = '/mainView';
const String bottomNavBarPageRoute = '/bottomNavBar';

/// Auth
const String authPageRoute = '/auth';
const String loginPageRoute = '/login';
const String registerPageRoute = '/register';
const String officeRegisterPageRoute = '/officeRegister';
const String verifyAccountPageRoute = '/verifyAccount';
const String forgotPassPageRoute = '/forgotPass';
const String changePassPageRoute = '/changePass';
const String passwordResetSuccessPageRoute = '/passwordResetSuccess';

/// App Shell / Settings
const String settingsPageRoute = '/settingsView';
const String chatPageRoute = '/chatView';
const String privacyPolicyPageRoute = '/privacyPolicyView';
const String termsOfUsePageRoute = '/termsOfUseView';
const String notificationsPageRoute = '/notifications';

/// Shared Provider Routes
///
/// Reached from both the doctor's Home/Schedule/Patients tabs and the
/// nurse's Dashboard/Routes/Visits tabs - the visit/assignment lifecycle,
/// patient records, and profile are role-agnostic on the backend.
const String homeDoctorPageRoute = '/homeDoctor';
const String schedulePageRoute = '/schedule';
const String patientsPageRoute = '/patients';
const String profileDoctorPageRoute = '/profileDoctor';
const String editProfilePageRoute = '/editProfile';
const String newAssignmentPageRoute = '/newAssignment';
const String visitExecutionPageRoute = '/visitExecution';
const String visitTrackingPageRoute = '/visitTracking';
const String startTreatmentPageRoute = '/startTreatment';
const String vitalSignsEntryPageRoute = '/vitalSignsEntry';
const String visitReportPageRoute = '/visitReport';
const String ivTreatmentReportPageRoute = '/ivTreatmentReport';
const String patientProfilePageRoute = '/patientProfile';
const String availableAssignmentsPageRoute = '/availableAssignments';
const String recentActivityPageRoute = '/recentActivity';
const String visitsPageRoute = '/visits';
const String visitCompletionPageRoute = '/visitCompletion';
const String visitSummaryPageRoute = '/visitSummary';
const String earningsPageRoute = '/earnings';
const String credentialsPageRoute = '/credentials';
const String qualityScorePageRoute = '/qualityScore';
const String alertsPageRoute = '/alerts';
const String availabilityPageRoute = '/availability';
const String healthFeedPageRoute = '/healthFeed';
const String carePlanPageRoute = '/carePlan';
const String soapNoteViewPageRoute = '/soapNote';
const String medicationAdministrationPageRoute = '/medicationAdministration';
const String labTestRequestPageRoute = '/labTestRequest';
const String radiologyRequestPageRoute = '/radiologyRequest';
const String patientDocumentationPageRoute = '/patientDocumentation';
const String clinicalFormsPageRoute = '/clinicalFormsView';
const String videoCallPageRoute = '/videoCall';

/// Nurse-only Routes
///
/// Destinations that only exist for the nurse's own screens (Dashboard,
/// Routes, Visits, Clinical, Account) - everything else those tabs need is
/// already covered by the Shared Provider Routes above.
const String scheduleHomeVisitPageRoute = '/scheduleHomeVisit';
const String nurseVisitDetailPageRoute = '/nurseVisitDetail';
