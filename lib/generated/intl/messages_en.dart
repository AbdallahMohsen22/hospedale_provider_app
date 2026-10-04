// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that provides messages for a en locale. All the
// messages from the main program should be duplicated here with the same
// function name.

// Ignore issues from commonly used lints in this file.
// ignore_for_file:unnecessary_brace_in_string_interps, unnecessary_new
// ignore_for_file:prefer_single_quotes,comment_references, directives_ordering
// ignore_for_file:annotate_overrides,prefer_generic_function_type_aliases
// ignore_for_file:unused_import, file_names, avoid_escaping_inner_quotes
// ignore_for_file:unnecessary_string_interpolations, unnecessary_string_escapes

import 'package:intl/intl.dart';
import 'package:intl/message_lookup_by_library.dart';

final messages = new MessageLookup();

typedef String MessageIfAbsent(String messageStr, List<dynamic> args);

class MessageLookup extends MessageLookupByLibrary {
  String get localeName => 'en';

  static String m0(errCode, err) => "Error: ${errCode}, ${err}";

  static String m1(errCode) => "Error ${errCode}";

  static String m2(location) => "${location} away from your location";

  static String m3(error) => "Could not detect location: ${error}";

  static String m4(value) => "Coding: ${value}";

  static String m5(phoneNumber) =>
      "Enter the 4 numbers that were sent to your phone number <a>${phoneNumber}</a>";

  static String m6(size) => "Size: ${size}";

  static String m7(errCode) => "Error: ${errCode}";

  static String m8(userName) => "Hello\n<a>${userName}</a>";

  static String m9(position) => "#${position} in Route";

  static String m10(time) => "You\'ll be able to join at ${time}";

  static String m11(date) => "Member since ${date}";

  static String m12(name, mins) => "Nurse ${name} is ${mins} mins away";

  static String m13(name) => "Logged in as ${name}";

  static String m14(phoneNumber) => "OTP is sent to <a>${phoneNumber}</a>";

  static String m15(dateTime) => "Booked on ${dateTime}";

  static String m16(id) => "#BK-${id}";

  static String m17(price) => "${price} <a>/Month</a>";

  static String m18(ratingCount) => "${ratingCount} Rating";

  static String m19(count) => "${count} ratings";

  static String m20(name) =>
      "Are you sure you want to remove ${name} from your family list?";

  static String m21(count) => "(${count} reviews)";

  static String m22(productId) =>
      "check out this ad https://akark.coddiv.com/product/${productId}";

  static String m23(date) => "Signed on ${date}";

  static String m24(count) => "${count} SLOTS";

  static String m25(count) =>
      "${Intl.plural(count, zero: 'just now', one: '1 second ago', other: '${count} seconds ago')}";

  static String m26(count) =>
      "${Intl.plural(count, one: '1 day ago', other: '${count} days ago')}";

  static String m27(count) =>
      "${Intl.plural(count, one: '1 hour ago', other: '${count} hours ago')}";

  static String m28(count) =>
      "${Intl.plural(count, one: '1 minute ago', other: '${count} minutes ago')}";

  static String m29(date) => "Uploaded at ${date}";

  static String m30(description, price, id) =>
      "Hello, I\'m interested in your property *${description}* listed at *${price} IQD*. Could you please provide more details? \nhttps://akark.coddiv.com/product/${id}";

  static String m31(years) => "${years} Years in Clinical Practice";

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
    "A_fee_of_SAR_will_be_deducted_from_your_card":
        MessageLookupByLibrary.simpleMessage(
          "A fee of SAR 3.67 will be deducted from your card to verify it. The amount will be refunded immediately.",
        ),
    "ErrorHandler_badGateway": MessageLookupByLibrary.simpleMessage(
      "Invalid data, please try again",
    ),
    "ErrorHandler_badRequestError": MessageLookupByLibrary.simpleMessage(
      "bad request. try again later",
    ),
    "ErrorHandler_cacheError": MessageLookupByLibrary.simpleMessage(
      "cache error, try again later",
    ),
    "ErrorHandler_conflictError": MessageLookupByLibrary.simpleMessage(
      "conflict found, try again later",
    ),
    "ErrorHandler_connectionError": MessageLookupByLibrary.simpleMessage(
      "Connection to server failed",
    ),
    "ErrorHandler_connectionTimeout": MessageLookupByLibrary.simpleMessage(
      "Connection timeout with the server",
    ),
    "ErrorHandler_connectionToServerFailed":
        MessageLookupByLibrary.simpleMessage(
          "Connection to the server failed due to internet connection",
        ),
    "ErrorHandler_defaultError": MessageLookupByLibrary.simpleMessage(
      "some thing went wrong, try again later",
    ),
    "ErrorHandler_forbiddenError": MessageLookupByLibrary.simpleMessage(
      "forbidden request. try again later",
    ),
    "ErrorHandler_internalServerError": MessageLookupByLibrary.simpleMessage(
      "some thing went wrong, try again later",
    ),
    "ErrorHandler_methodNotAllowedError": MessageLookupByLibrary.simpleMessage(
      "Unsupported, please try Again later",
    ),
    "ErrorHandler_movedPermanently": MessageLookupByLibrary.simpleMessage(
      "This URL is no longer available",
    ),
    "ErrorHandler_multipleChoices": MessageLookupByLibrary.simpleMessage(
      "Choose an option to continue",
    ),
    "ErrorHandler_noContent": MessageLookupByLibrary.simpleMessage(
      "success with not content",
    ),
    "ErrorHandler_noInternetError": MessageLookupByLibrary.simpleMessage(
      "Please check your internet connection",
    ),
    "ErrorHandler_notFoundError": MessageLookupByLibrary.simpleMessage(
      "url not found, try again later",
    ),
    "ErrorHandler_paymentRequired": MessageLookupByLibrary.simpleMessage(
      "Payment Required",
    ),
    "ErrorHandler_permanentRedirect": MessageLookupByLibrary.simpleMessage(
      "Permanent redirect, method and body will not change",
    ),
    "ErrorHandler_receiveTimeout": MessageLookupByLibrary.simpleMessage(
      "Receive timeout in connection with the server",
    ),
    "ErrorHandler_requestError": MessageLookupByLibrary.simpleMessage(
      "Request to the server was cancelled",
    ),
    "ErrorHandler_sendTimeout": MessageLookupByLibrary.simpleMessage(
      "Send timeout in connection with the server",
    ),
    "ErrorHandler_serviceUnavailable": MessageLookupByLibrary.simpleMessage(
      "Server is under maintenance",
    ),
    "ErrorHandler_somethingWentWrong": MessageLookupByLibrary.simpleMessage(
      "Something went wrong",
    ),
    "ErrorHandler_success": MessageLookupByLibrary.simpleMessage("success"),
    "ErrorHandler_timeoutError": MessageLookupByLibrary.simpleMessage(
      "time out, try again late",
    ),
    "ErrorHandler_tooManyRequests": MessageLookupByLibrary.simpleMessage(
      "Too many requests. Please try again later.",
    ),
    "ErrorHandler_unauthorizedError": MessageLookupByLibrary.simpleMessage(
      "user unauthorized, try again later",
    ),
    "ErrorHandler_unavailableForLegalReasons":
        MessageLookupByLibrary.simpleMessage(
          "Access to this resource is denied due to legal reasons.",
        ),
    "ErrorHandler_unknownError": MessageLookupByLibrary.simpleMessage(
      "some thing went wrong, try again later",
    ),
    "ErrorHandler_unknownErrorOccurred": MessageLookupByLibrary.simpleMessage(
      "Unknown error occurred",
    ),
    "ErrorHandler_unprocessableContentError":
        MessageLookupByLibrary.simpleMessage(
          "unprocessable data, check it and try again",
        ),
    "ErrorWidgets_errorCode": MessageLookupByLibrary.simpleMessage(
      "Error Code",
    ),
    "ErrorWidgets_errorContext": MessageLookupByLibrary.simpleMessage(
      "Error Context",
    ),
    "ErrorWidgets_errorOccurred": MessageLookupByLibrary.simpleMessage(
      "Error Occurred!",
    ),
    "ErrorWidgets_errorSummary": MessageLookupByLibrary.simpleMessage(
      "Error Summary",
    ),
    "ErrorWidgets_exception": MessageLookupByLibrary.simpleMessage("Exception"),
    "GeneralMessages_error": m0,
    "GeneralMessages_noImageAvailable": MessageLookupByLibrary.simpleMessage(
      "No image available",
    ),
    "GeneralMessages_stateError": m1,
    "New": MessageLookupByLibrary.simpleMessage("New"),
    "NoInternetWidget_checkInternetConnection":
        MessageLookupByLibrary.simpleMessage(
          "Something wrong with your connection, Please try again after a moment",
        ),
    "NoInternetWidget_noInternetConnection":
        MessageLookupByLibrary.simpleMessage("No Internet Connection"),
    "aboutUs": MessageLookupByLibrary.simpleMessage("About Us"),
    "about_app": MessageLookupByLibrary.simpleMessage("About the App"),
    "about_app_description": MessageLookupByLibrary.simpleMessage(
      "\"Taskora Provider\" is a comprehensive app that connects you with a wide range of professional home and technical service providers, all with ease and convenience. Whether you need a plumber, an appliance technician, an electronics expert, or any other service, the app offers a flexible and secure way to book the right service at your preferred time. Ragha Provider aims to simplify your daily life with its user-friendly interface, transparent provider ratings, and real-time order status updates.",
    ),
    "about_label": MessageLookupByLibrary.simpleMessage("About"),
    "accept_assignment": MessageLookupByLibrary.simpleMessage(
      "Accept Assignment",
    ),
    "accept_assignment_button": MessageLookupByLibrary.simpleMessage(
      "Accept Assignment",
    ),
    "accept_continue": MessageLookupByLibrary.simpleMessage(
      "Accept and Continue",
    ),
    "accept_label": MessageLookupByLibrary.simpleMessage("Accept"),
    "accept_visit": MessageLookupByLibrary.simpleMessage("Accept Visit"),
    "acceptance_rate": MessageLookupByLibrary.simpleMessage("Acceptance Rate"),
    "accepted_caps": MessageLookupByLibrary.simpleMessage("ACCEPTED"),
    "accepting_new_patients": MessageLookupByLibrary.simpleMessage(
      "Accepting New Patients",
    ),
    "account": MessageLookupByLibrary.simpleMessage("ACCOUNT"),
    "account_records": MessageLookupByLibrary.simpleMessage(
      "ACCOUNT & RECORDS",
    ),
    "account_settings": MessageLookupByLibrary.simpleMessage(
      "Account Settings",
    ),
    "active_assignment_caps": MessageLookupByLibrary.simpleMessage(
      "ACTIVE ASSIGNMENT",
    ),
    "active_badge": MessageLookupByLibrary.simpleMessage("ACTIVE"),
    "active_bookings": MessageLookupByLibrary.simpleMessage("Active Bookings"),
    "active_care_plan": MessageLookupByLibrary.simpleMessage(
      "ACTIVE CARE PLAN",
    ),
    "active_case_caps": MessageLookupByLibrary.simpleMessage("ACTIVE CASE"),
    "active_documents": MessageLookupByLibrary.simpleMessage(
      "Active Documents",
    ),
    "active_label": MessageLookupByLibrary.simpleMessage("ACTIVE"),
    "active_patient_workspace_label": MessageLookupByLibrary.simpleMessage(
      "Active Patient Workspace",
    ),
    "active_patients_label": MessageLookupByLibrary.simpleMessage(
      "Active Patients",
    ),
    "active_status_label": MessageLookupByLibrary.simpleMessage(
      "Active Status",
    ),
    "active_visit_none": MessageLookupByLibrary.simpleMessage("None"),
    "active_visit_yes": MessageLookupByLibrary.simpleMessage("In Progress"),
    "ad": MessageLookupByLibrary.simpleMessage("ad"),
    "adDescription": MessageLookupByLibrary.simpleMessage("Ad Description"),
    "adTitle": MessageLookupByLibrary.simpleMessage("Ad Title"),
    "addAnAd": MessageLookupByLibrary.simpleMessage("Add an ad"),
    "addImages": MessageLookupByLibrary.simpleMessage("Add Image(s)"),
    "addMore": MessageLookupByLibrary.simpleMessage("Add more"),
    "addPhotosOfYourProperty": MessageLookupByLibrary.simpleMessage(
      "Add <a>photos</a> of your property",
    ),
    "addYourReview": MessageLookupByLibrary.simpleMessage("Add your review"),
    "add_allergy_button": MessageLookupByLibrary.simpleMessage("Add Allergy"),
    "add_another_member": MessageLookupByLibrary.simpleMessage(
      "Add Another Member",
    ),
    "add_break": MessageLookupByLibrary.simpleMessage("Add Break"),
    "add_chat_subtitle": MessageLookupByLibrary.simpleMessage(
      "Start a chat with your doctor or support",
    ),
    "add_chat_title": MessageLookupByLibrary.simpleMessage("New Conversation"),
    "add_coupon_code": MessageLookupByLibrary.simpleMessage("Add Coupon Code"),
    "add_family_desc": MessageLookupByLibrary.simpleMessage(
      "Add family members to manage their health",
    ),
    "add_first_member": MessageLookupByLibrary.simpleMessage(
      "Add First Member",
    ),
    "add_label": MessageLookupByLibrary.simpleMessage("Add"),
    "add_locations_desc": MessageLookupByLibrary.simpleMessage(
      "Add locations like Home or Work to quickly book services.",
    ),
    "add_member": MessageLookupByLibrary.simpleMessage("Add Member"),
    "add_new_address": MessageLookupByLibrary.simpleMessage("Add New Address"),
    "add_new_allergy_title": MessageLookupByLibrary.simpleMessage(
      "Add New Allergy",
    ),
    "add_new_card": MessageLookupByLibrary.simpleMessage("Add New Card"),
    "add_new_goal": MessageLookupByLibrary.simpleMessage("+ Add New Goal"),
    "add_new_label": MessageLookupByLibrary.simpleMessage("+ Add New"),
    "add_new_location": MessageLookupByLibrary.simpleMessage(
      "Add New Location",
    ),
    "add_new_slot": MessageLookupByLibrary.simpleMessage("Add New Slot"),
    "add_note": MessageLookupByLibrary.simpleMessage("Add Note"),
    "add_other": MessageLookupByLibrary.simpleMessage("Add Other"),
    "add_other_condition": MessageLookupByLibrary.simpleMessage(
      "Add Other Condition",
    ),
    "add_other_condition_title": MessageLookupByLibrary.simpleMessage(
      "Add Other Condition",
    ),
    "add_other_label": MessageLookupByLibrary.simpleMessage("Add Other"),
    "add_saved_location_title": MessageLookupByLibrary.simpleMessage(
      "Add Saved Location",
    ),
    "add_specialization_hint": MessageLookupByLibrary.simpleMessage(
      "e.g. Pediatrics",
    ),
    "additional_clinical_notes": MessageLookupByLibrary.simpleMessage(
      "Additional clinical notes regarding reaction or administration quirks...",
    ),
    "additional_notes_hint": MessageLookupByLibrary.simpleMessage(
      "Enter any additional notes...",
    ),
    "address": MessageLookupByLibrary.simpleMessage("Address"),
    "addressDetails": MessageLookupByLibrary.simpleMessage("Address Details"),
    "address_details": MessageLookupByLibrary.simpleMessage("Address Details"),
    "address_hint": MessageLookupByLibrary.simpleMessage(
      "Address (Street, City)",
    ),
    "address_label": MessageLookupByLibrary.simpleMessage("Address"),
    "address_required": MessageLookupByLibrary.simpleMessage(
      "Address is required",
    ),
    "address_verification_desc": MessageLookupByLibrary.simpleMessage(
      "Verification of your addresses helps us match you with local providers.",
    ),
    "adjust_goals": MessageLookupByLibrary.simpleMessage("Adjust Goals ›"),
    "administration_details": MessageLookupByLibrary.simpleMessage(
      "Administration Details",
    ),
    "age_label": MessageLookupByLibrary.simpleMessage("Age"),
    "agree_terms": MessageLookupByLibrary.simpleMessage(
      "I agree to the Terms & Conditions",
    ),
    "ai_assistant_active": MessageLookupByLibrary.simpleMessage(
      "AI ASSISTANT ACTIVE",
    ),
    "ai_critical_flags": MessageLookupByLibrary.simpleMessage(
      "AI CRITICAL FLAGS",
    ),
    "ai_health_insight": MessageLookupByLibrary.simpleMessage(
      "AI Health Insight",
    ),
    "ai_score_label": MessageLookupByLibrary.simpleMessage("AI Score"),
    "airConditioning": MessageLookupByLibrary.simpleMessage("Air Conditioning"),
    "alerts": MessageLookupByLibrary.simpleMessage("Notifications"),
    "all": MessageLookupByLibrary.simpleMessage("All"),
    "allergies_label": MessageLookupByLibrary.simpleMessage("Allergies"),
    "allergy_warning_label": MessageLookupByLibrary.simpleMessage(
      "Allergy Warning",
    ),
    "allow_data_exchange": MessageLookupByLibrary.simpleMessage(
      "Allow data exchange with partners",
    ),
    "almostDoneContinueFillingOutTheInformation":
        MessageLookupByLibrary.simpleMessage(
          "Almost done. Continue filling out the information",
        ),
    "alreadyHaveAccount": MessageLookupByLibrary.simpleMessage(
      "Already have an account? ",
    ),
    "alreadyHaveAnAccount": MessageLookupByLibrary.simpleMessage(
      "Already have an account,",
    ),
    "already_have_account": MessageLookupByLibrary.simpleMessage(
      "Already have an account? ",
    ),
    "amount_label": MessageLookupByLibrary.simpleMessage("Amount"),
    "amount_reserved": MessageLookupByLibrary.simpleMessage(
      "Amount reserved via Xescrow",
    ),
    "and": MessageLookupByLibrary.simpleMessage(" and "),
    "apartment_label": MessageLookupByLibrary.simpleMessage("Apartment"),
    "apartment_number": MessageLookupByLibrary.simpleMessage(
      "Apartment Number",
    ),
    "apartment_number_hint": MessageLookupByLibrary.simpleMessage("Apart. #"),
    "app_brand_name": MessageLookupByLibrary.simpleMessage("Hospedale Nurse"),
    "app_version": MessageLookupByLibrary.simpleMessage("App Version"),
    "appointments_history": MessageLookupByLibrary.simpleMessage(
      "Appointments History",
    ),
    "approved": MessageLookupByLibrary.simpleMessage("Approved"),
    "areYouSureYouWantToCloseTheApp": MessageLookupByLibrary.simpleMessage(
      "Are you sure you want to close the app?",
    ),
    "areYouSureYouWantToDeleteYourAccount":
        MessageLookupByLibrary.simpleMessage(
          "Are you sure you want to delete your account?",
        ),
    "areYouWastingYourTimeLookingForSpareParts":
        MessageLookupByLibrary.simpleMessage(
          "Are you wasting your time looking for spare parts? \nAt Carak, we have collected the best and most affordable ones for youًً",
        ),
    "are_you_sure_exit": MessageLookupByLibrary.simpleMessage(
      "Are you sure you want to exit?",
    ),
    "arrived_at_location": MessageLookupByLibrary.simpleMessage(
      "Arrived at location.",
    ),
    "arrived_label": MessageLookupByLibrary.simpleMessage("Arrived"),
    "arrived_step": MessageLookupByLibrary.simpleMessage("Arrived"),
    "arthritis": MessageLookupByLibrary.simpleMessage("Arthritis"),
    "assessment_caps": MessageLookupByLibrary.simpleMessage("ASSESSMENT"),
    "assessment_diagnosis": MessageLookupByLibrary.simpleMessage(
      "Assessment / Diagnosis",
    ),
    "assessment_diagnosis_hint": MessageLookupByLibrary.simpleMessage(
      "Assessment / Diagnosis",
    ),
    "assign_substitute": MessageLookupByLibrary.simpleMessage(
      "Assign Substitute",
    ),
    "assigned_label": MessageLookupByLibrary.simpleMessage("Assigned"),
    "assigned_patients_label": MessageLookupByLibrary.simpleMessage(
      "Assigned Patients",
    ),
    "assigned_provider": MessageLookupByLibrary.simpleMessage(
      "Assigned Provider",
    ),
    "assigned_step": MessageLookupByLibrary.simpleMessage("Assigned"),
    "assist_desc": MessageLookupByLibrary.simpleMessage(
      "We\'re here to assist you with any questions or concerns you may have.",
    ),
    "asthma": MessageLookupByLibrary.simpleMessage("Asthma"),
    "auction": MessageLookupByLibrary.simpleMessage("Auction"),
    "auctions": MessageLookupByLibrary.simpleMessage("Auctions"),
    "authorization_medical_procedures": MessageLookupByLibrary.simpleMessage(
      "Authorization for medical procedures",
    ),
    "availability_available": MessageLookupByLibrary.simpleMessage("Available"),
    "availability_busy": MessageLookupByLibrary.simpleMessage("Busy"),
    "availability_offline": MessageLookupByLibrary.simpleMessage("Offline"),
    "availability_status_label": MessageLookupByLibrary.simpleMessage(
      "Availability",
    ),
    "availability_title": MessageLookupByLibrary.simpleMessage("Availability"),
    "available": MessageLookupByLibrary.simpleMessage("Available"),
    "available_assignments_caps": MessageLookupByLibrary.simpleMessage(
      "AVAILABLE ASSIGNMENTS",
    ),
    "available_balance_caps": MessageLookupByLibrary.simpleMessage(
      "AVAILABLE BALANCE",
    ),
    "available_caps": MessageLookupByLibrary.simpleMessage("AVAILABLE"),
    "available_for_payout_caps": MessageLookupByLibrary.simpleMessage(
      "AVAILABLE FOR PAYOUT",
    ),
    "available_label": MessageLookupByLibrary.simpleMessage("Available"),
    "available_label_caps": MessageLookupByLibrary.simpleMessage("AVAILABLE"),
    "available_services": MessageLookupByLibrary.simpleMessage(
      "Available Services",
    ),
    "average_rating": MessageLookupByLibrary.simpleMessage("Average Rating"),
    "awaiting_check_in": MessageLookupByLibrary.simpleMessage(
      "Awaiting Check-in",
    ),
    "awaiting_signature": MessageLookupByLibrary.simpleMessage(
      "Awaiting Signature",
    ),
    "awaiting_start": MessageLookupByLibrary.simpleMessage("Awaiting start"),
    "awaiting_verification": MessageLookupByLibrary.simpleMessage(
      "Awaiting Verification",
    ),
    "awayFromYourLocation": m2,
    "back": MessageLookupByLibrary.simpleMessage("Back"),
    "back_label": MessageLookupByLibrary.simpleMessage("Back"),
    "back_to_dashboard": MessageLookupByLibrary.simpleMessage(
      "Back to Dashboard",
    ),
    "back_to_dashboard_button": MessageLookupByLibrary.simpleMessage(
      "Back to Dashboard",
    ),
    "back_to_login_button": MessageLookupByLibrary.simpleMessage(
      "Back to Login",
    ),
    "back_to_sign_in": MessageLookupByLibrary.simpleMessage("Back to Sign In"),
    "bad": MessageLookupByLibrary.simpleMessage("Bad"),
    "balcony": MessageLookupByLibrary.simpleMessage("Balcony"),
    "balconyTerrace": MessageLookupByLibrary.simpleMessage("Balcony/Terrace"),
    "bank_card_number": MessageLookupByLibrary.simpleMessage(
      "Bank Card Number",
    ),
    "bank_details": MessageLookupByLibrary.simpleMessage("Bank Details"),
    "batch_number_caps": MessageLookupByLibrary.simpleMessage("BATCH NUMBER"),
    "bathroom": MessageLookupByLibrary.simpleMessage("Bathroom"),
    "bbqArea": MessageLookupByLibrary.simpleMessage("BBQ Area"),
    "beTheFirstToReviewThisProperty": MessageLookupByLibrary.simpleMessage(
      "Be the first to review this property",
    ),
    "bedroom": MessageLookupByLibrary.simpleMessage("Bedroom"),
    "bestConstructionCompanies": MessageLookupByLibrary.simpleMessage(
      "Best Construction Companies",
    ),
    "bikeStorage": MessageLookupByLibrary.simpleMessage("Bike Storage"),
    "bio_about": MessageLookupByLibrary.simpleMessage("Bio / About"),
    "bio_hint": MessageLookupByLibrary.simpleMessage(
      "Write something about yourself...",
    ),
    "bio_label": MessageLookupByLibrary.simpleMessage("Bio"),
    "biometric_vitals": MessageLookupByLibrary.simpleMessage(
      "Biometric Vitals",
    ),
    "blog": MessageLookupByLibrary.simpleMessage("Blog"),
    "blood_glucose": MessageLookupByLibrary.simpleMessage("Blood Glucose"),
    "blood_group": MessageLookupByLibrary.simpleMessage("Blood Group"),
    "blood_group_label": MessageLookupByLibrary.simpleMessage("Blood Group"),
    "blood_pressure": MessageLookupByLibrary.simpleMessage("Blood Pressure"),
    "blood_pressure_label": MessageLookupByLibrary.simpleMessage(
      "Blood Pressure",
    ),
    "blood_type_label": MessageLookupByLibrary.simpleMessage("Blood Type"),
    "book_now": MessageLookupByLibrary.simpleMessage("Book Now"),
    "book_visit": MessageLookupByLibrary.simpleMessage("Book Visit"),
    "booked_on": MessageLookupByLibrary.simpleMessage("Booked on"),
    "booking_fee_label": MessageLookupByLibrary.simpleMessage("Booking Fee"),
    "booking_successful": MessageLookupByLibrary.simpleMessage(
      "Booking successful!",
    ),
    "booking_total": MessageLookupByLibrary.simpleMessage("Booking Total"),
    "booking_total_label": MessageLookupByLibrary.simpleMessage(
      "Booking Total",
    ),
    "bookings": MessageLookupByLibrary.simpleMessage("Bookings"),
    "bookmarks": MessageLookupByLibrary.simpleMessage("Favorites"),
    "bp_diastolic_hint": MessageLookupByLibrary.simpleMessage("e.g. 80"),
    "bp_systolic_hint": MessageLookupByLibrary.simpleMessage("e.g. 120"),
    "bpm_unit": MessageLookupByLibrary.simpleMessage("BPM"),
    "brief": MessageLookupByLibrary.simpleMessage("Brief"),
    "buildingNumber": MessageLookupByLibrary.simpleMessage("Building Number"),
    "busy": MessageLookupByLibrary.simpleMessage("Busy"),
    "buy": MessageLookupByLibrary.simpleMessage("Buy"),
    "buyerInformation": MessageLookupByLibrary.simpleMessage(
      "Buyer information",
    ),
    "buyer_information": MessageLookupByLibrary.simpleMessage(
      "Buyer Information",
    ),
    "by_label": MessageLookupByLibrary.simpleMessage("By"),
    "cableTV": MessageLookupByLibrary.simpleMessage("Cable TV"),
    "cafeteria": MessageLookupByLibrary.simpleMessage("Cafeteria"),
    "call": MessageLookupByLibrary.simpleMessage("Call"),
    "callNow": MessageLookupByLibrary.simpleMessage("Call Now"),
    "callNowOnWhatsapp": MessageLookupByLibrary.simpleMessage(
      "Call now on Whatsapp",
    ),
    "call_action": MessageLookupByLibrary.simpleMessage("CALL"),
    "call_ended": MessageLookupByLibrary.simpleMessage("Call Ended"),
    "call_label": MessageLookupByLibrary.simpleMessage("Call"),
    "call_patient": MessageLookupByLibrary.simpleMessage("Call Patient"),
    "call_patient_button": MessageLookupByLibrary.simpleMessage("Call Patient"),
    "call_setup_failed": MessageLookupByLibrary.simpleMessage(
      "Could not start the call. Please try again.",
    ),
    "camera_permission_required": MessageLookupByLibrary.simpleMessage(
      "Camera permission is required for this video call.",
    ),
    "cancel": MessageLookupByLibrary.simpleMessage("cancel"),
    "cancel_booking": MessageLookupByLibrary.simpleMessage("Cancel Booking"),
    "cancel_button": MessageLookupByLibrary.simpleMessage("Cancel"),
    "cannot_proceed": MessageLookupByLibrary.simpleMessage("Cannot Proceed"),
    "cannot_proceed_button": MessageLookupByLibrary.simpleMessage(
      "Cannot Proceed",
    ),
    "cannot_proceed_label": MessageLookupByLibrary.simpleMessage(
      "Cannot Proceed",
    ),
    "carChargingStations": MessageLookupByLibrary.simpleMessage(
      "Car Charging Stations (EV Charging)",
    ),
    "carak": MessageLookupByLibrary.simpleMessage("Carak"),
    "card_method": MessageLookupByLibrary.simpleMessage("Card"),
    "card_method_desc": MessageLookupByLibrary.simpleMessage(
      "Pay securely with your credit/debit card",
    ),
    "card_number": MessageLookupByLibrary.simpleMessage("Card Number"),
    "care_package_label": MessageLookupByLibrary.simpleMessage("Care Package"),
    "care_plan_label": MessageLookupByLibrary.simpleMessage("Care Plan"),
    "case_id_label": MessageLookupByLibrary.simpleMessage("Case ID"),
    "case_prefix": MessageLookupByLibrary.simpleMessage("Case"),
    "cash_label": MessageLookupByLibrary.simpleMessage("Cash"),
    "cash_method": MessageLookupByLibrary.simpleMessage("Cash"),
    "cash_method_desc": MessageLookupByLibrary.simpleMessage(
      "Pay cash to the doctor upon arrival",
    ),
    "cash_subtitle": MessageLookupByLibrary.simpleMessage(
      "Pay at the home visit",
    ),
    "categories": MessageLookupByLibrary.simpleMessage("Categories"),
    "category": MessageLookupByLibrary.simpleMessage("Category"),
    "category_required": MessageLookupByLibrary.simpleMessage(
      "Category is required",
    ),
    "certify_documentation_accurate": MessageLookupByLibrary.simpleMessage(
      "I hereby certify that the clinical information provided above is accurate to the best of my knowledge and follows the established patient care protocol.",
    ),
    "changePassRequestSuccess": MessageLookupByLibrary.simpleMessage(
      "Your password changing request was sent to the admins, they will contact you soon",
    ),
    "changePassword": MessageLookupByLibrary.simpleMessage("Change Password"),
    "changeStatus": MessageLookupByLibrary.simpleMessage("Change Status"),
    "change_language": MessageLookupByLibrary.simpleMessage("Change Language"),
    "change_photo": MessageLookupByLibrary.simpleMessage("Change Photo"),
    "changedMyMind": MessageLookupByLibrary.simpleMessage("Changed my mind"),
    "chart_label": MessageLookupByLibrary.simpleMessage("Chart"),
    "chat": MessageLookupByLibrary.simpleMessage("Chat"),
    "chat_with_doctor": MessageLookupByLibrary.simpleMessage("My Doctor"),
    "chat_with_support": MessageLookupByLibrary.simpleMessage("Support"),
    "chats": MessageLookupByLibrary.simpleMessage("Chats"),
    "checkOutThisAd": MessageLookupByLibrary.simpleMessage("Check out this ad"),
    "checkPrivacy": MessageLookupByLibrary.simpleMessage(
      "By creating an account, you agree to our Terms of Use and Privacy Policy",
    ),
    "checklist_at_least_8": MessageLookupByLibrary.simpleMessage(
      "At least 8 characters long",
    ),
    "checklist_one_number": MessageLookupByLibrary.simpleMessage(
      "Include at least one number",
    ),
    "checklist_special_char": MessageLookupByLibrary.simpleMessage(
      "Include one special character (@#!)",
    ),
    "checkout_title": MessageLookupByLibrary.simpleMessage("Checkout"),
    "chief_complaint": MessageLookupByLibrary.simpleMessage("Chief Complaint"),
    "chief_complaint_hint": MessageLookupByLibrary.simpleMessage(
      "Chief Complaint",
    ),
    "choose_doctor_hint": MessageLookupByLibrary.simpleMessage(
      "Choose a doctor...",
    ),
    "choose_from_gallery": MessageLookupByLibrary.simpleMessage(
      "Choose from Gallery",
    ),
    "choose_from_list": MessageLookupByLibrary.simpleMessage(
      "Choose from list",
    ),
    "choose_payment_header": MessageLookupByLibrary.simpleMessage(
      "Choose Payment",
    ),
    "choose_payment_subtitle": MessageLookupByLibrary.simpleMessage(
      "Choose how you\'d like to pay for your home visit.",
    ),
    "chronic_conditions": MessageLookupByLibrary.simpleMessage(
      "Chronic Conditions",
    ),
    "chronic_conditions_label": MessageLookupByLibrary.simpleMessage(
      "Chronic Conditions",
    ),
    "chronological_journey": MessageLookupByLibrary.simpleMessage(
      "Chronological patient journey and medical history.",
    ),
    "city": MessageLookupByLibrary.simpleMessage("City"),
    "city_hint": MessageLookupByLibrary.simpleMessage("City"),
    "class_private": MessageLookupByLibrary.simpleMessage("Private"),
    "class_public": MessageLookupByLibrary.simpleMessage("Public"),
    "classification": MessageLookupByLibrary.simpleMessage("Classification"),
    "clear": MessageLookupByLibrary.simpleMessage("Clear"),
    "clear_pad": MessageLookupByLibrary.simpleMessage("Clear Pad"),
    "clinical_assessment_caps": MessageLookupByLibrary.simpleMessage(
      "CLINICAL ASSESSMENT",
    ),
    "clinical_findings": MessageLookupByLibrary.simpleMessage(
      "Clinical Findings",
    ),
    "clinical_findings_hint": MessageLookupByLibrary.simpleMessage(
      "Clinical Findings",
    ),
    "clinical_forms": MessageLookupByLibrary.simpleMessage("Clinical Forms"),
    "clinical_insights_history": MessageLookupByLibrary.simpleMessage(
      "Clinical Insights & History",
    ),
    "clinical_not_available_yet": MessageLookupByLibrary.simpleMessage(
      "No journals available yet - this feature is coming soon.",
    ),
    "clinical_notes": MessageLookupByLibrary.simpleMessage("Clinical Notes"),
    "clinical_notes_label": MessageLookupByLibrary.simpleMessage(
      "Clinical Notes",
    ),
    "clinical_portal_active": MessageLookupByLibrary.simpleMessage(
      "CLINICAL PORTAL ACTIVE",
    ),
    "clinical_portal_desc": MessageLookupByLibrary.simpleMessage(
      "Access your official medical records, clinical observations, and active prescriptions signed by your clinician.",
    ),
    "clinical_report": MessageLookupByLibrary.simpleMessage("Clinical Report"),
    "clinical_search_hint": MessageLookupByLibrary.simpleMessage(
      "Search by journal name, patient, or policy...",
    ),
    "clinical_timeline_label": MessageLookupByLibrary.simpleMessage(
      "Clinical Timeline",
    ),
    "clinically_signed": MessageLookupByLibrary.simpleMessage(
      "Clinically Signed",
    ),
    "clock_in_label": MessageLookupByLibrary.simpleMessage("Clock In"),
    "clock_out_label": MessageLookupByLibrary.simpleMessage("Clock Out"),
    "clocked_in_label": MessageLookupByLibrary.simpleMessage("Clocked In"),
    "clocked_out_label": MessageLookupByLibrary.simpleMessage("Clocked Out"),
    "clubhouse": MessageLookupByLibrary.simpleMessage("Clubhouse"),
    "codeResend": MessageLookupByLibrary.simpleMessage(
      "Code Resend Successfully",
    ),
    "codeResendError": MessageLookupByLibrary.simpleMessage(
      "Code Resend Error",
    ),
    "code_hint": MessageLookupByLibrary.simpleMessage("Code"),
    "come_back": MessageLookupByLibrary.simpleMessage("Come back"),
    "comment": MessageLookupByLibrary.simpleMessage("Comment"),
    "comments_optional": MessageLookupByLibrary.simpleMessage(
      "Comments (Optional)",
    ),
    "common_cancel": MessageLookupByLibrary.simpleMessage("Cancel"),
    "common_confirm": MessageLookupByLibrary.simpleMessage("Confirm"),
    "common_error": MessageLookupByLibrary.simpleMessage("Error"),
    "common_next": MessageLookupByLibrary.simpleMessage("Next"),
    "common_no": MessageLookupByLibrary.simpleMessage("No"),
    "common_ok": MessageLookupByLibrary.simpleMessage("OK"),
    "common_somethingWentWrong": MessageLookupByLibrary.simpleMessage(
      "Something went wrong. Please restart the app.",
    ),
    "common_success": MessageLookupByLibrary.simpleMessage("Success"),
    "common_yes": MessageLookupByLibrary.simpleMessage("Yes"),
    "communityGarden": MessageLookupByLibrary.simpleMessage("Community Garden"),
    "compareBetweenItems": MessageLookupByLibrary.simpleMessage(
      "compare between items",
    ),
    "complete_assessment": MessageLookupByLibrary.simpleMessage(
      "Complete Assessment",
    ),
    "complete_booking": MessageLookupByLibrary.simpleMessage(
      "Complete Booking",
    ),
    "complete_payment": MessageLookupByLibrary.simpleMessage(
      "Complete Payment",
    ),
    "complete_previous_step_first": MessageLookupByLibrary.simpleMessage(
      "Please complete the previous step first.",
    ),
    "complete_request": MessageLookupByLibrary.simpleMessage(
      "Complete Your Request",
    ),
    "complete_visit": MessageLookupByLibrary.simpleMessage("Complete Visit"),
    "complete_visit_btn": MessageLookupByLibrary.simpleMessage(
      "Complete Visit",
    ),
    "complete_visit_confirm_desc": MessageLookupByLibrary.simpleMessage(
      "Are you sure you want to mark this visit as completed? This action cannot be undone.",
    ),
    "complete_visit_label": MessageLookupByLibrary.simpleMessage(
      "Complete Visit",
    ),
    "completed_label": MessageLookupByLibrary.simpleMessage("Completed"),
    "completed_tab": MessageLookupByLibrary.simpleMessage("Completed"),
    "completed_visits_label": MessageLookupByLibrary.simpleMessage(
      "Completed Visits",
    ),
    "completion_rate": MessageLookupByLibrary.simpleMessage("Completion Rate"),
    "compliance_version": MessageLookupByLibrary.simpleMessage(
      "Compliance Version 4.2.0 • Last updated: October 24, 2023",
    ),
    "conciergeService": MessageLookupByLibrary.simpleMessage(
      "Concierge Service",
    ),
    "conferenceRooms": MessageLookupByLibrary.simpleMessage("Conference Rooms"),
    "confirm": MessageLookupByLibrary.simpleMessage("Confirm"),
    "confirmPassword": MessageLookupByLibrary.simpleMessage("CONFIRM PASSWORD"),
    "confirm_address_header": MessageLookupByLibrary.simpleMessage(
      "CONFIRM ADDRESS",
    ),
    "confirm_administration": MessageLookupByLibrary.simpleMessage(
      "Confirm Administration",
    ),
    "confirm_complete_treatment_desc": MessageLookupByLibrary.simpleMessage(
      "This will mark the treatment as complete for this visit.",
    ),
    "confirm_continue": MessageLookupByLibrary.simpleMessage(
      "Confirm & Continue",
    ),
    "confirm_location": MessageLookupByLibrary.simpleMessage(
      "Confirm Location",
    ),
    "confirm_mark_arrived_desc": MessageLookupByLibrary.simpleMessage(
      "This will mark you as arrived at the patient\'s location.",
    ),
    "confirm_new_password_hint": MessageLookupByLibrary.simpleMessage(
      "Repeat new password",
    ),
    "confirm_new_password_label": MessageLookupByLibrary.simpleMessage(
      "Confirm New Password",
    ),
    "confirm_order": MessageLookupByLibrary.simpleMessage("Confirm Order"),
    "confirm_password": MessageLookupByLibrary.simpleMessage(
      "Confirm Password",
    ),
    "confirm_pay": MessageLookupByLibrary.simpleMessage("Confirm & Pay"),
    "confirm_quick_booking": MessageLookupByLibrary.simpleMessage(
      "Confirm Quick Booking",
    ),
    "confirm_read": MessageLookupByLibrary.simpleMessage(
      "I confirm that I have read and agree to the ",
    ),
    "confirm_request": MessageLookupByLibrary.simpleMessage("Confirm Request"),
    "confirm_start_treatment_desc": MessageLookupByLibrary.simpleMessage(
      "This will start the treatment timer for this visit.",
    ),
    "connecting_call": MessageLookupByLibrary.simpleMessage("Connecting..."),
    "consent_confirmed": MessageLookupByLibrary.simpleMessage(
      "Consent for treatment confirmed and signed",
    ),
    "consent_confirmed_signed": MessageLookupByLibrary.simpleMessage(
      "Consent for treatment confirmed and signed",
    ),
    "consent_required": MessageLookupByLibrary.simpleMessage(
      "Please confirm patient consent before continuing",
    ),
    "consent_treatment_label": MessageLookupByLibrary.simpleMessage(
      "Consent to treatment",
    ),
    "consents_and_legal": MessageLookupByLibrary.simpleMessage(
      "Consents & Legal",
    ),
    "consents_legal_label": MessageLookupByLibrary.simpleMessage(
      "Consents & Legal",
    ),
    "constructionCompanies": MessageLookupByLibrary.simpleMessage(
      "Construction Companies",
    ),
    "contactUs": MessageLookupByLibrary.simpleMessage("Contact us"),
    "contact_medical": MessageLookupByLibrary.simpleMessage(
      "CONTACT & MEDICAL",
    ),
    "contact_provider": MessageLookupByLibrary.simpleMessage(
      "Contact Provider",
    ),
    "contact_support": MessageLookupByLibrary.simpleMessage("Contact Support"),
    "contact_us": MessageLookupByLibrary.simpleMessage("Contact Us"),
    "continueAsAGuest": MessageLookupByLibrary.simpleMessage(
      "Continue as a guest",
    ),
    "continueBtn": MessageLookupByLibrary.simpleMessage("Continue"),
    "continue_apple": MessageLookupByLibrary.simpleMessage(
      "Continue with Apple",
    ),
    "continue_google": MessageLookupByLibrary.simpleMessage(
      "Continue with Google",
    ),
    "continue_to_assessment": MessageLookupByLibrary.simpleMessage(
      "Continue to Assessment",
    ),
    "continue_to_booking": MessageLookupByLibrary.simpleMessage(
      "Continue to Booking",
    ),
    "copy_monday_to_all": MessageLookupByLibrary.simpleMessage(
      "Copy Monday to all",
    ),
    "could_not_launch_maps": MessageLookupByLibrary.simpleMessage(
      "Could not launch maps",
    ),
    "coupon_code": MessageLookupByLibrary.simpleMessage("Add Coupon Code"),
    "coverage_label": MessageLookupByLibrary.simpleMessage("Coverage"),
    "coverage_zones_label": MessageLookupByLibrary.simpleMessage(
      "Coverage Zones",
    ),
    "createAccount": MessageLookupByLibrary.simpleMessage("Create Account"),
    "createAd": MessageLookupByLibrary.simpleMessage("Create Ad"),
    "createAdFormIndividuals": MessageLookupByLibrary.simpleMessage(
      "Create Ad Form (Individuals)",
    ),
    "createNewAccount": MessageLookupByLibrary.simpleMessage(
      "Create new account",
    ),
    "create_account": MessageLookupByLibrary.simpleMessage("Create Account"),
    "create_new_password_desc": MessageLookupByLibrary.simpleMessage(
      "Your new password must be unique and\ndifferent from previous passwords used.",
    ),
    "create_new_password_title": MessageLookupByLibrary.simpleMessage(
      "Create New Password",
    ),
    "created_at_label": MessageLookupByLibrary.simpleMessage("Created at"),
    "credentials_label": MessageLookupByLibrary.simpleMessage("Credentials"),
    "credentials_subtitle": MessageLookupByLibrary.simpleMessage(
      "Manage your medical licenses, certifications, and compliance documentation.",
    ),
    "credentials_title": MessageLookupByLibrary.simpleMessage(
      "Professional Credentials",
    ),
    "critical_allergies_label": MessageLookupByLibrary.simpleMessage(
      "Critical Allergies",
    ),
    "critical_lab_result": MessageLookupByLibrary.simpleMessage(
      "Critical Lab Result",
    ),
    "critical_label": MessageLookupByLibrary.simpleMessage("Critical"),
    "current_balance_label": MessageLookupByLibrary.simpleMessage(
      "Current Balance",
    ),
    "current_medications": MessageLookupByLibrary.simpleMessage(
      "Current Medications",
    ),
    "current_medications_label": MessageLookupByLibrary.simpleMessage(
      "Current Medications",
    ),
    "current_orders": MessageLookupByLibrary.simpleMessage("Current Orders"),
    "current_status_label": MessageLookupByLibrary.simpleMessage(
      "Current Status",
    ),
    "custom_allergy_name": MessageLookupByLibrary.simpleMessage(
      "Custom Allergy Name",
    ),
    "cvv": MessageLookupByLibrary.simpleMessage("CVV"),
    "cvv_code": MessageLookupByLibrary.simpleMessage("CVV Code"),
    "dark_mode": MessageLookupByLibrary.simpleMessage("Dark Mode"),
    "data_collection_content": MessageLookupByLibrary.simpleMessage(
      "We collect information you provide directly to us when you create an account, update your profile, or communicate with us. This may include:\n\n• Identity data (Name, username, or similar identifier)\n• Contact data (Email address, billing address, telephone number)\n• Technical data (IP address, login data, browser type and version)",
    ),
    "data_collection_title": MessageLookupByLibrary.simpleMessage(
      "Data Collection",
    ),
    "data_completeness": MessageLookupByLibrary.simpleMessage(
      "Data Completeness",
    ),
    "data_review": MessageLookupByLibrary.simpleMessage("Data Review"),
    "data_security_content": MessageLookupByLibrary.simpleMessage(
      "We have put in place appropriate security measures to prevent your personal data from being accidentally lost, used, or accessed in an unauthorized way. We limit access to your personal data to those employees, agents, and contractors who have a business need to know.",
    ),
    "data_security_title": MessageLookupByLibrary.simpleMessage(
      "Data Security",
    ),
    "dateOfBirth": MessageLookupByLibrary.simpleMessage("DATE OF BIRTH"),
    "date_label": MessageLookupByLibrary.simpleMessage("Date"),
    "date_of_birth": MessageLookupByLibrary.simpleMessage("Date of Birth"),
    "day_of_week": MessageLookupByLibrary.simpleMessage("Day of Week"),
    "ddx_suggestions": MessageLookupByLibrary.simpleMessage("DDx Suggestions"),
    "decline_button": MessageLookupByLibrary.simpleMessage("Decline"),
    "decline_label": MessageLookupByLibrary.simpleMessage("Decline"),
    "delete": MessageLookupByLibrary.simpleMessage("Delete"),
    "deleteAccount": MessageLookupByLibrary.simpleMessage("Delete Account"),
    "deleteAd": MessageLookupByLibrary.simpleMessage("Delete Ad"),
    "delete_account": MessageLookupByLibrary.simpleMessage("Delete Account"),
    "delete_account_confirm": MessageLookupByLibrary.simpleMessage(
      "I agree to delete my account",
    ),
    "delete_account_desc": MessageLookupByLibrary.simpleMessage(
      "Deleting your account will remove all your personal information and medical records from our system. Are you sure you want to delete your account?",
    ),
    "delete_allergy_confirm": MessageLookupByLibrary.simpleMessage(
      "Are you sure you want to remove this allergy from your profile?",
    ),
    "delete_allergy_title": MessageLookupByLibrary.simpleMessage(
      "Delete Allergy",
    ),
    "delete_vital_confirm": MessageLookupByLibrary.simpleMessage(
      "Are you sure you want to delete this vital signs record?",
    ),
    "delivery_clinic": MessageLookupByLibrary.simpleMessage("Clinic"),
    "delivery_home": MessageLookupByLibrary.simpleMessage("Home"),
    "delivery_type": MessageLookupByLibrary.simpleMessage("Delivery Type"),
    "describe_reaction_hint": MessageLookupByLibrary.simpleMessage(
      "Describe your reaction...",
    ),
    "description": MessageLookupByLibrary.simpleMessage("Description"),
    "destination_label": MessageLookupByLibrary.simpleMessage("Destination"),
    "detect_location_error": m3,
    "diabetes": MessageLookupByLibrary.simpleMessage("Diabetes"),
    "diastolic": MessageLookupByLibrary.simpleMessage("Diastolic"),
    "diastolic_label": MessageLookupByLibrary.simpleMessage("Diastolic"),
    "didntReceiveTheVerificationCoderesendTheVerificationCode":
        MessageLookupByLibrary.simpleMessage(
          "Didn\'t receive the verification code? <a>Resend the verification code</a>",
        ),
    "didnt_receive_code": MessageLookupByLibrary.simpleMessage(
      "Didn\'t receive a code?",
    ),
    "directions_action": MessageLookupByLibrary.simpleMessage("Directions"),
    "directions_label": MessageLookupByLibrary.simpleMessage("Directions"),
    "dispatch_help": MessageLookupByLibrary.simpleMessage("Dispatch Help"),
    "displayAd": MessageLookupByLibrary.simpleMessage("Display Ad"),
    "distance_label": MessageLookupByLibrary.simpleMessage("Distance"),
    "distance_tracking_active": MessageLookupByLibrary.simpleMessage(
      "Distance tracking active.",
    ),
    "dizziness_option": MessageLookupByLibrary.simpleMessage("Dizziness"),
    "doNotLetTheCostStopYou": MessageLookupByLibrary.simpleMessage(
      "Don\'t let the cost stop you... with Cark, we\'ve fixed it for you",
    ),
    "doNotShowAgain": MessageLookupByLibrary.simpleMessage("Do not show again"),
    "dob_hint": MessageLookupByLibrary.simpleMessage("YYYY-MM-DD"),
    "dob_label": MessageLookupByLibrary.simpleMessage("DOB"),
    "dob_short": MessageLookupByLibrary.simpleMessage("DOB"),
    "doctor": MessageLookupByLibrary.simpleMessage("Doctor"),
    "doctor_info": MessageLookupByLibrary.simpleMessage("Doctor Information"),
    "doctor_label": MessageLookupByLibrary.simpleMessage("Doctor"),
    "doctor_signature": MessageLookupByLibrary.simpleMessage(
      "Doctor\'s Signature (Name)",
    ),
    "doctor_signature_hint": MessageLookupByLibrary.simpleMessage(
      "Doctor\'s Signature",
    ),
    "doctor_visit": MessageLookupByLibrary.simpleMessage("Doctor Visit"),
    "documentation_forms": MessageLookupByLibrary.simpleMessage(
      "Documentation & Forms",
    ),
    "documentation_label": MessageLookupByLibrary.simpleMessage(
      "Documentation",
    ),
    "documentation_submitted": MessageLookupByLibrary.simpleMessage(
      "Documentation submitted successfully",
    ),
    "dogPark": MessageLookupByLibrary.simpleMessage("Dog Park"),
    "done_btn": MessageLookupByLibrary.simpleMessage("Done"),
    "done_label": MessageLookupByLibrary.simpleMessage("Done"),
    "dontHaveAnAccount": MessageLookupByLibrary.simpleMessage(
      "Don\'t have an account,",
    ),
    "dont_have_account": MessageLookupByLibrary.simpleMessage(
      "Don\'t have an account? ",
    ),
    "dose_administered": MessageLookupByLibrary.simpleMessage(
      "Dose Administered",
    ),
    "dose_hint": MessageLookupByLibrary.simpleMessage("e.g. 40mg"),
    "dose_label": MessageLookupByLibrary.simpleMessage("Dose"),
    "down_from": MessageLookupByLibrary.simpleMessage("Down from"),
    "download_pdf": MessageLookupByLibrary.simpleMessage("Download PDF"),
    "drip_rate_caps": MessageLookupByLibrary.simpleMessage(
      "DRIP RATE (GTT/MIN)",
    ),
    "duration_label": MessageLookupByLibrary.simpleMessage("Duration"),
    "earnings_label": MessageLookupByLibrary.simpleMessage("EARNINGS ↗"),
    "earnings_label_caps": MessageLookupByLibrary.simpleMessage(
      "EARNINGS FOR THIS VISIT",
    ),
    "earnings_overview_label": MessageLookupByLibrary.simpleMessage("Earnings"),
    "earnings_section_label": MessageLookupByLibrary.simpleMessage("Earnings"),
    "earnings_stat": MessageLookupByLibrary.simpleMessage("EARNINGS ↗"),
    "earnings_this_visit_caps": MessageLookupByLibrary.simpleMessage(
      "EARNINGS FOR THIS VISIT",
    ),
    "earnings_this_visit_label": MessageLookupByLibrary.simpleMessage(
      "EARNINGS FOR THIS VISIT",
    ),
    "earnings_title": MessageLookupByLibrary.simpleMessage("Earnings"),
    "edit": MessageLookupByLibrary.simpleMessage("Edit"),
    "edit_member": MessageLookupByLibrary.simpleMessage("Edit Member"),
    "edit_member_details": MessageLookupByLibrary.simpleMessage(
      "Edit Member Details",
    ),
    "edit_profile": MessageLookupByLibrary.simpleMessage("Edit Profile"),
    "edit_profile_button": MessageLookupByLibrary.simpleMessage("Edit Profile"),
    "electricity": MessageLookupByLibrary.simpleMessage("Electricity"),
    "elevator": MessageLookupByLibrary.simpleMessage("Elevator"),
    "email": MessageLookupByLibrary.simpleMessage("Email"),
    "emailAddress": MessageLookupByLibrary.simpleMessage("EMAIL ADDRESS"),
    "email_address": MessageLookupByLibrary.simpleMessage("Email Address"),
    "email_label": MessageLookupByLibrary.simpleMessage("Email"),
    "email_or_phone": MessageLookupByLibrary.simpleMessage(
      "Email or Mobile Number",
    ),
    "email_or_phone_hint": MessageLookupByLibrary.simpleMessage(
      "e.g. name@email.com or +1...",
    ),
    "email_or_phone_label": MessageLookupByLibrary.simpleMessage(
      "Email or Phone Number",
    ),
    "emergency_contact": MessageLookupByLibrary.simpleMessage(
      "Emergency Contact",
    ),
    "emergency_contact_label": MessageLookupByLibrary.simpleMessage(
      "Emergency Contact",
    ),
    "emergency_dispatch": MessageLookupByLibrary.simpleMessage(
      "Emergency Dispatch",
    ),
    "emergency_dispatch_desc": MessageLookupByLibrary.simpleMessage(
      "Enable high-priority status to signal your immediate availability for urgent critical care cases. You will be prioritized in the dispatch queue.",
    ),
    "emergency_services": MessageLookupByLibrary.simpleMessage(
      "Emergency services",
    ),
    "emergency_sos": MessageLookupByLibrary.simpleMessage("Emergency SOS"),
    "emergency_standby_label": MessageLookupByLibrary.simpleMessage(
      "Emergency Standby",
    ),
    "emr_coding_label": m4,
    "emr_instruction_status": MessageLookupByLibrary.simpleMessage(
      "Instruction / Status",
    ),
    "emr_recorded_value": MessageLookupByLibrary.simpleMessage(
      "Recorded Value",
    ),
    "emr_tab_all": MessageLookupByLibrary.simpleMessage("All"),
    "emr_tab_condition": MessageLookupByLibrary.simpleMessage("Conditions"),
    "emr_tab_medication_request": MessageLookupByLibrary.simpleMessage(
      "Prescriptions",
    ),
    "emr_tab_observation": MessageLookupByLibrary.simpleMessage("Observations"),
    "emr_tab_procedure": MessageLookupByLibrary.simpleMessage("Procedures"),
    "en_route_label": MessageLookupByLibrary.simpleMessage("En Route"),
    "en_route_step": MessageLookupByLibrary.simpleMessage("En Route"),
    "enabled": MessageLookupByLibrary.simpleMessage("Enabled"),
    "encryption_desc": MessageLookupByLibrary.simpleMessage(
      "All data is encrypted in transit and at rest using industry-standard AES-256 protocols.",
    ),
    "end_date": MessageLookupByLibrary.simpleMessage("End Date"),
    "end_time": MessageLookupByLibrary.simpleMessage("End Time"),
    "energyEfficientAppliances": MessageLookupByLibrary.simpleMessage(
      "Energy-Efficient Appliances",
    ),
    "engineeringOffices": MessageLookupByLibrary.simpleMessage(
      "Engineering Offices",
    ),
    "enterBasicDetails": MessageLookupByLibrary.simpleMessage(
      "Enter the area, purpose, type, and details",
    ),
    "enterConfirmationCode": MessageLookupByLibrary.simpleMessage(
      "Enter confirmation code",
    ),
    "enterNewPassword": MessageLookupByLibrary.simpleMessage(
      "Enter new password",
    ),
    "enterOtpCode": MessageLookupByLibrary.simpleMessage("Enter OTP Code"),
    "enterPriceCorrectly": MessageLookupByLibrary.simpleMessage(
      "Enter the price in the correct format (optional field)",
    ),
    "enterThe4NumbersThatWereSentToYourPhone": m5,
    "enterTheCode": MessageLookupByLibrary.simpleMessage("Enter the code"),
    "enter_address_details": MessageLookupByLibrary.simpleMessage(
      "Please enter your address details",
    ),
    "enter_city": MessageLookupByLibrary.simpleMessage("Please enter city"),
    "enter_clinical_indications": MessageLookupByLibrary.simpleMessage(
      "Enter clinical indications, ICD-10 codes, or specific instructions...",
    ),
    "enter_condition_name": MessageLookupByLibrary.simpleMessage(
      "Enter condition name",
    ),
    "enter_condition_name_hint": MessageLookupByLibrary.simpleMessage(
      "Enter condition name",
    ),
    "enter_house_number": MessageLookupByLibrary.simpleMessage(
      "Please enter house number",
    ),
    "enter_password_hint": MessageLookupByLibrary.simpleMessage(
      "Enter your password",
    ),
    "enter_phone_error": MessageLookupByLibrary.simpleMessage(
      "Please enter a phone number",
    ),
    "enter_phone_hint": MessageLookupByLibrary.simpleMessage(
      "Enter phone number (e.g. +201...)",
    ),
    "enter_street_name": MessageLookupByLibrary.simpleMessage(
      "Please enter street name",
    ),
    "environmentFacilities": MessageLookupByLibrary.simpleMessage(
      "Environment/Facilities",
    ),
    "error": MessageLookupByLibrary.simpleMessage("Error"),
    "errorHandler_badGateway": MessageLookupByLibrary.simpleMessage(
      "Invalid data. Please try again.",
    ),
    "errorHandler_badRequest": MessageLookupByLibrary.simpleMessage(
      "Bad request. Try again later.",
    ),
    "errorHandler_cacheError": MessageLookupByLibrary.simpleMessage(
      "Cache error. Try again later.",
    ),
    "errorHandler_conflict": MessageLookupByLibrary.simpleMessage(
      "Conflict found. Try again later.",
    ),
    "errorHandler_connectionError": MessageLookupByLibrary.simpleMessage(
      "Connection to the server failed.",
    ),
    "errorHandler_connectionTimeout": MessageLookupByLibrary.simpleMessage(
      "Connection timeout with the server.",
    ),
    "errorHandler_forbidden": MessageLookupByLibrary.simpleMessage(
      "Forbidden request. Try again later.",
    ),
    "errorHandler_genericError": MessageLookupByLibrary.simpleMessage(
      "Something went wrong. Please try again later.",
    ),
    "errorHandler_internalServerError": MessageLookupByLibrary.simpleMessage(
      "Something went wrong. Please try again later.",
    ),
    "errorHandler_methodNotAllowed": MessageLookupByLibrary.simpleMessage(
      "Unsupported. Please try again later.",
    ),
    "errorHandler_movedPermanently": MessageLookupByLibrary.simpleMessage(
      "This URL is no longer available.",
    ),
    "errorHandler_multipleChoices": MessageLookupByLibrary.simpleMessage(
      "Choose an option to continue.",
    ),
    "errorHandler_noContent": MessageLookupByLibrary.simpleMessage(
      "Success with no content.",
    ),
    "errorHandler_noInternet": MessageLookupByLibrary.simpleMessage(
      "Please check your internet connection.",
    ),
    "errorHandler_notFound": MessageLookupByLibrary.simpleMessage(
      "URL not found. Try again later.",
    ),
    "errorHandler_paymentRequired": MessageLookupByLibrary.simpleMessage(
      "Payment required.",
    ),
    "errorHandler_permanentRedirect": MessageLookupByLibrary.simpleMessage(
      "Permanent redirect. Method and body will not change.",
    ),
    "errorHandler_receiveTimeout": MessageLookupByLibrary.simpleMessage(
      "Receive timeout in connection with the server.",
    ),
    "errorHandler_requestCancelled": MessageLookupByLibrary.simpleMessage(
      "Request to the server was cancelled.",
    ),
    "errorHandler_sendTimeout": MessageLookupByLibrary.simpleMessage(
      "Send timeout in connection with the server.",
    ),
    "errorHandler_serviceUnavailable": MessageLookupByLibrary.simpleMessage(
      "Server is under maintenance.",
    ),
    "errorHandler_somethingWentWrong": MessageLookupByLibrary.simpleMessage(
      "Something went wrong.",
    ),
    "errorHandler_success": MessageLookupByLibrary.simpleMessage("Success"),
    "errorHandler_timeout": MessageLookupByLibrary.simpleMessage(
      "Request timed out. Try again later.",
    ),
    "errorHandler_tooManyRequests": MessageLookupByLibrary.simpleMessage(
      "Too many requests. Please try again later.",
    ),
    "errorHandler_unauthorized": MessageLookupByLibrary.simpleMessage(
      "User unauthorized. Try again later.",
    ),
    "errorHandler_unavailableForLegalReasons":
        MessageLookupByLibrary.simpleMessage(
          "Access denied due to legal reasons.",
        ),
    "errorHandler_unknownError": MessageLookupByLibrary.simpleMessage(
      "An unknown error occurred.",
    ),
    "errorHandler_unprocessableContent": MessageLookupByLibrary.simpleMessage(
      "Unprocessable data. Check and try again.",
    ),
    "errorWidgets_errorCode": MessageLookupByLibrary.simpleMessage(
      "Error Code",
    ),
    "errorWidgets_errorContext": MessageLookupByLibrary.simpleMessage(
      "Error Context",
    ),
    "errorWidgets_errorOccurred": MessageLookupByLibrary.simpleMessage(
      "An error occurred!",
    ),
    "errorWidgets_errorSummary": MessageLookupByLibrary.simpleMessage(
      "Error Summary",
    ),
    "errorWidgets_exception": MessageLookupByLibrary.simpleMessage("Exception"),
    "error_label": MessageLookupByLibrary.simpleMessage("Error"),
    "escalation_required_desc": MessageLookupByLibrary.simpleMessage(
      "Flag for immediate clinical follow-up",
    ),
    "escalation_required_label": MessageLookupByLibrary.simpleMessage(
      "Escalation Required",
    ),
    "est_time_label": MessageLookupByLibrary.simpleMessage("Est. Time"),
    "estimated_arrival": MessageLookupByLibrary.simpleMessage(
      "Estimated Arrival",
    ),
    "estimated_compensation": MessageLookupByLibrary.simpleMessage(
      "Estimated Compensation",
    ),
    "estimated_compensation_label": MessageLookupByLibrary.simpleMessage(
      "Estimated Compensation",
    ),
    "estimated_duration": MessageLookupByLibrary.simpleMessage(
      "ESTIMATED DURATION",
    ),
    "estimated_duration_label": MessageLookupByLibrary.simpleMessage(
      "ESTIMATED DURATION",
    ),
    "evaluations": MessageLookupByLibrary.simpleMessage("Evaluations"),
    "eventSpaces": MessageLookupByLibrary.simpleMessage("Event Spaces"),
    "excellent": MessageLookupByLibrary.simpleMessage("Excellent"),
    "excellent_provider": MessageLookupByLibrary.simpleMessage(
      "Excellent Provider",
    ),
    "exceptions_desc": MessageLookupByLibrary.simpleMessage(
      "If you are unable to proceed with this visit, please select a reason below.",
    ),
    "exceptions_label": MessageLookupByLibrary.simpleMessage("Exceptions"),
    "exp_label": MessageLookupByLibrary.simpleMessage("EXP."),
    "exp_stat": MessageLookupByLibrary.simpleMessage("EXP."),
    "experience_label": MessageLookupByLibrary.simpleMessage("Experience"),
    "expires_label": MessageLookupByLibrary.simpleMessage("Expires"),
    "expiring_soon": MessageLookupByLibrary.simpleMessage("Expiring Soon"),
    "expiring_soon_caps": MessageLookupByLibrary.simpleMessage("EXPIRING SOON"),
    "expiry_date": MessageLookupByLibrary.simpleMessage("Expiry Date"),
    "facebook": MessageLookupByLibrary.simpleMessage("Facebook"),
    "failed_load_allergies": MessageLookupByLibrary.simpleMessage(
      "Failed to load allergies",
    ),
    "failed_to_load_records": MessageLookupByLibrary.simpleMessage(
      "Failed to Load Records",
    ),
    "failed_to_select_location": MessageLookupByLibrary.simpleMessage(
      "Failed to select location",
    ),
    "fall_risk_caps": MessageLookupByLibrary.simpleMessage("FALL RISK"),
    "family_members": MessageLookupByLibrary.simpleMessage("Family Members"),
    "family_members_label": MessageLookupByLibrary.simpleMessage(
      "Family Members",
    ),
    "featured": MessageLookupByLibrary.simpleMessage("Featured"),
    "featuredAd": MessageLookupByLibrary.simpleMessage("Featured Ad"),
    "feedback": MessageLookupByLibrary.simpleMessage(
      "How was your experience with us?",
    ),
    "feedback_label": MessageLookupByLibrary.simpleMessage("Feedback"),
    "feedback_submitted": MessageLookupByLibrary.simpleMessage(
      "Feedback submitted successfully",
    ),
    "feedback_title": MessageLookupByLibrary.simpleMessage("Feedback"),
    "female": MessageLookupByLibrary.simpleMessage("Female"),
    "female_label": MessageLookupByLibrary.simpleMessage("Female"),
    "fencedYard": MessageLookupByLibrary.simpleMessage("Fenced Yard"),
    "fetching_clinical_records": MessageLookupByLibrary.simpleMessage(
      "Fetching clinical records...",
    ),
    "field_is_required": MessageLookupByLibrary.simpleMessage(
      "This field is required",
    ),
    "field_required": MessageLookupByLibrary.simpleMessage(
      "This field is required",
    ),
    "file_required": MessageLookupByLibrary.simpleMessage("File is required"),
    "file_size_label": m6,
    "finalize_encounter": MessageLookupByLibrary.simpleMessage(
      "Finalize Encounter",
    ),
    "findAHomeApartment": MessageLookupByLibrary.simpleMessage(
      "Find a Home, Apartment",
    ),
    "finish": MessageLookupByLibrary.simpleMessage("Finish"),
    "fireplace": MessageLookupByLibrary.simpleMessage("Fireplace"),
    "firstName": MessageLookupByLibrary.simpleMessage("First Name"),
    "first_step": MessageLookupByLibrary.simpleMessage("First Step"),
    "flatNumber": MessageLookupByLibrary.simpleMessage("Flat Number"),
    "follow_up_desc": MessageLookupByLibrary.simpleMessage(
      "A follow-up visit has been automatically scheduled for 48 hours from now based on your report findings.",
    ),
    "follow_up_needed": MessageLookupByLibrary.simpleMessage(
      "Follow-up Needed",
    ),
    "follow_up_needed_hint": MessageLookupByLibrary.simpleMessage(
      "Follow-up Needed",
    ),
    "follow_up_scheduled_desc": MessageLookupByLibrary.simpleMessage(
      "A follow-up visit has been automatically scheduled for 48 hours from now based on your report findings.",
    ),
    "follow_up_triggered": MessageLookupByLibrary.simpleMessage(
      "Follow-up Triggered",
    ),
    "follow_up_triggered_label": MessageLookupByLibrary.simpleMessage(
      "Follow-up Triggered",
    ),
    "follow_up_visit": MessageLookupByLibrary.simpleMessage("Follow-up Visit"),
    "forgot": MessageLookupByLibrary.simpleMessage("Forgot Password"),
    "forgotPasswordQuestion": MessageLookupByLibrary.simpleMessage(
      "Forgot password?",
    ),
    "forgotPasswordWord": MessageLookupByLibrary.simpleMessage(
      "Forgot password",
    ),
    "forgot_password": MessageLookupByLibrary.simpleMessage("Forgot Password?"),
    "forgot_password_desc": MessageLookupByLibrary.simpleMessage(
      "Enter your registered email address or phone\nnumber. We\'ll send you a link to reset your\npassword.",
    ),
    "forgot_password_q": MessageLookupByLibrary.simpleMessage(
      "Forgot Password?",
    ),
    "forgot_password_title": MessageLookupByLibrary.simpleMessage(
      "Forgot Password?",
    ),
    "freq_onetime": MessageLookupByLibrary.simpleMessage("One-time"),
    "freq_recurring": MessageLookupByLibrary.simpleMessage("Recurring"),
    "frequency": MessageLookupByLibrary.simpleMessage("Frequency"),
    "fri_short": MessageLookupByLibrary.simpleMessage("FRI"),
    "friends_phone": MessageLookupByLibrary.simpleMessage(
      "FRIEND\'S PHONE NUMBER",
    ),
    "fullName": MessageLookupByLibrary.simpleMessage("FULL NAME"),
    "full_name": MessageLookupByLibrary.simpleMessage("Full Name"),
    "full_name_hint": MessageLookupByLibrary.simpleMessage("e.g. Jonathan Doe"),
    "full_name_label": MessageLookupByLibrary.simpleMessage("Full Name"),
    "fullname_hint": MessageLookupByLibrary.simpleMessage("e.g. Jonathan Doe"),
    "fullyFurnished": MessageLookupByLibrary.simpleMessage("Fully Furnished"),
    "gardenYard": MessageLookupByLibrary.simpleMessage("Garden/Yard"),
    "gasSupply": MessageLookupByLibrary.simpleMessage("Gas Supply"),
    "gate_code_label": MessageLookupByLibrary.simpleMessage("Gate Code"),
    "gatedCommunity": MessageLookupByLibrary.simpleMessage("Gated Community"),
    "gender": MessageLookupByLibrary.simpleMessage("GENDER"),
    "gender_label": MessageLookupByLibrary.simpleMessage("Gender"),
    "general_error": m7,
    "general_label": MessageLookupByLibrary.simpleMessage("General"),
    "general_practitioner": MessageLookupByLibrary.simpleMessage(
      "General Practitioner",
    ),
    "glucose_hint": MessageLookupByLibrary.simpleMessage("e.g. 110"),
    "glucose_mgdl_label": MessageLookupByLibrary.simpleMessage(
      "Glucose (mg/dL)",
    ),
    "gold_member": MessageLookupByLibrary.simpleMessage("GOLD MEMBER"),
    "good": MessageLookupByLibrary.simpleMessage("Good"),
    "good_provider": MessageLookupByLibrary.simpleMessage("Good Provider"),
    "grandTotal": MessageLookupByLibrary.simpleMessage("Grand Total"),
    "grand_total": MessageLookupByLibrary.simpleMessage(
      "Grand Total (VAT included)",
    ),
    "great_provider": MessageLookupByLibrary.simpleMessage("Great Provider"),
    "greenBuildingCertification": MessageLookupByLibrary.simpleMessage(
      "Green Building Certification (LEED, ENERGY STAR)",
    ),
    "gymFitnessCenter": MessageLookupByLibrary.simpleMessage(
      "Gym/Fitness Center",
    ),
    "health_feed_label": MessageLookupByLibrary.simpleMessage("Health Feed"),
    "health_insurance": MessageLookupByLibrary.simpleMessage(
      "Health Insurance",
    ),
    "health_insurance_desc": MessageLookupByLibrary.simpleMessage(
      "Simplify your healthcare with integrated\ninsurance coverage tracking.",
    ),
    "health_profile_description": MessageLookupByLibrary.simpleMessage(
      "Help us provide better care by completing your health profile. This information is kept strictly confidential.",
    ),
    "healthcare_id": MessageLookupByLibrary.simpleMessage("Healthcare ID"),
    "healthcare_id_subtitle": MessageLookupByLibrary.simpleMessage(
      "Medical records & Insurance",
    ),
    "heart_disease": MessageLookupByLibrary.simpleMessage("Heart Disease"),
    "heart_health": MessageLookupByLibrary.simpleMessage("Heart Health"),
    "heart_oxygen": MessageLookupByLibrary.simpleMessage("Heart & Oxygen"),
    "heart_rate_bpm_label": MessageLookupByLibrary.simpleMessage(
      "Heart Rate (BPM)",
    ),
    "heart_rate_hint": MessageLookupByLibrary.simpleMessage("e.g. 75"),
    "heart_rate_label": MessageLookupByLibrary.simpleMessage("Heart Rate"),
    "heating": MessageLookupByLibrary.simpleMessage("Heating"),
    "hello": m8,
    "helloFillInTheDetailsOfYourProperty": MessageLookupByLibrary.simpleMessage(
      "Hello, Fill in the details of your <a>property</a>",
    ),
    "help_support_label": MessageLookupByLibrary.simpleMessage(
      "Help & Support",
    ),
    "help_us_better_care_desc": MessageLookupByLibrary.simpleMessage(
      "Help us provide better care by completing your health profile. This information is kept strictly confidential.",
    ),
    "highSpeedInternet": MessageLookupByLibrary.simpleMessage(
      "High-Speed Internet",
    ),
    "high_label": MessageLookupByLibrary.simpleMessage("High"),
    "hipaa_secure": MessageLookupByLibrary.simpleMessage(
      "HIPAA COMPLIANT • SECURE LOGIN",
    ),
    "history_coming_soon": MessageLookupByLibrary.simpleMessage(
      "History coming soon",
    ),
    "history_label": MessageLookupByLibrary.simpleMessage("History"),
    "history_present_illness": MessageLookupByLibrary.simpleMessage(
      "History of Present Illness",
    ),
    "history_present_illness_hint": MessageLookupByLibrary.simpleMessage(
      "History of Present Illness",
    ),
    "history_tab": MessageLookupByLibrary.simpleMessage("History"),
    "home": MessageLookupByLibrary.simpleMessage("Home"),
    "homeOffice": MessageLookupByLibrary.simpleMessage("Home Office"),
    "homeTheater": MessageLookupByLibrary.simpleMessage("Home Theater"),
    "home_care": MessageLookupByLibrary.simpleMessage("Home Care"),
    "home_hospitalization": MessageLookupByLibrary.simpleMessage(
      "Home hospitalization",
    ),
    "home_visit_address_label": MessageLookupByLibrary.simpleMessage("Address"),
    "home_visit_date_hint": MessageLookupByLibrary.simpleMessage("mm/dd/yyyy"),
    "home_visit_date_label": MessageLookupByLibrary.simpleMessage("Start Date"),
    "home_visit_date_required": MessageLookupByLibrary.simpleMessage(
      "Please select a date",
    ),
    "home_visit_label": MessageLookupByLibrary.simpleMessage("Home Visit"),
    "home_visit_not_available_yet": MessageLookupByLibrary.simpleMessage(
      "Home visit scheduling isn\'t connected to the backend yet - check back soon.",
    ),
    "home_visit_notes_hint": MessageLookupByLibrary.simpleMessage(
      "Any specific requirements or preparations...",
    ),
    "home_visit_notes_label": MessageLookupByLibrary.simpleMessage(
      "Visit Notes",
    ),
    "home_visit_patient_label": MessageLookupByLibrary.simpleMessage(
      "Patient Name",
    ),
    "home_visit_select_patient": MessageLookupByLibrary.simpleMessage(
      "Select or type patient name",
    ),
    "home_visit_select_patient_required": MessageLookupByLibrary.simpleMessage(
      "Please select a patient",
    ),
    "home_visit_time_hint": MessageLookupByLibrary.simpleMessage("--:-- --"),
    "home_visit_time_label": MessageLookupByLibrary.simpleMessage("Start Time"),
    "home_visit_time_required": MessageLookupByLibrary.simpleMessage(
      "Please select a time",
    ),
    "hospedale_platform": MessageLookupByLibrary.simpleMessage(
      "HOSPEDALE PLATFORM",
    ),
    "hospedale_support": MessageLookupByLibrary.simpleMessage(
      "Hospedale Support",
    ),
    "hospitalization_label": MessageLookupByLibrary.simpleMessage(
      "Hospitalization",
    ),
    "hours_24_48": MessageLookupByLibrary.simpleMessage("24-48 Hours"),
    "hours_4_6": MessageLookupByLibrary.simpleMessage("4-6 Hours"),
    "house_code": MessageLookupByLibrary.simpleMessage("House Code"),
    "house_label": MessageLookupByLibrary.simpleMessage("House"),
    "house_number": MessageLookupByLibrary.simpleMessage("House Number"),
    "house_number_hint": MessageLookupByLibrary.simpleMessage("House #"),
    "how_can_we_help": MessageLookupByLibrary.simpleMessage(
      "How can we help you?",
    ),
    "how_was_your_experience_with_us": MessageLookupByLibrary.simpleMessage(
      "How was your experience with us?",
    ),
    "how_we_use_data_content": MessageLookupByLibrary.simpleMessage(
      "We only use your personal data when the law allows us to. Most commonly, we use your data in the following circumstances:",
    ),
    "how_we_use_data_title": MessageLookupByLibrary.simpleMessage(
      "How We Use Your Data",
    ),
    "hypertension": MessageLookupByLibrary.simpleMessage("Hypertension"),
    "i_agree_on": MessageLookupByLibrary.simpleMessage("I agree on"),
    "i_am_a": MessageLookupByLibrary.simpleMessage("I AM A"),
    "id_number": MessageLookupByLibrary.simpleMessage("ID Number"),
    "id_photo_captured": MessageLookupByLibrary.simpleMessage(
      "ID photo captured and saved",
    ),
    "id_prefix": MessageLookupByLibrary.simpleMessage("ID"),
    "id_verified_caps": MessageLookupByLibrary.simpleMessage("VERIFIED"),
    "identity_verified": MessageLookupByLibrary.simpleMessage(
      "Identity Verified",
    ),
    "ignore": MessageLookupByLibrary.simpleMessage("Ignore"),
    "imaging": MessageLookupByLibrary.simpleMessage("Imaging"),
    "imaging_label": MessageLookupByLibrary.simpleMessage("Imaging"),
    "immediate_label": MessageLookupByLibrary.simpleMessage("Immediate"),
    "in_clinic_label": MessageLookupByLibrary.simpleMessage("In-Clinic"),
    "in_progress_tab": MessageLookupByLibrary.simpleMessage("In Progress"),
    "in_route_position": m9,
    "includePropertyImagesOnly": MessageLookupByLibrary.simpleMessage(
      "Include property-related images only (optional field)",
    ),
    "indicate_symptoms_hint": MessageLookupByLibrary.simpleMessage(
      "Indicate symptoms, diagnosis codes (ICD-10), or specific collection instructions...",
    ),
    "indoorPool": MessageLookupByLibrary.simpleMessage("Indoor Pool"),
    "insertion_site_caps": MessageLookupByLibrary.simpleMessage(
      "INSERTION SITE",
    ),
    "instagram": MessageLookupByLibrary.simpleMessage("Instagram"),
    "insured_badge": MessageLookupByLibrary.simpleMessage("INSURED"),
    "internetWiFi": MessageLookupByLibrary.simpleMessage("Internet/Wi-Fi"),
    "invitation_sent": MessageLookupByLibrary.simpleMessage(
      "Invitation sent successfully!",
    ),
    "invite_friend": MessageLookupByLibrary.simpleMessage("Invite a Friend"),
    "invite_friends_desc": MessageLookupByLibrary.simpleMessage(
      "Invite your friends to join and you both get \$10 credit when they make their first purchase.",
    ),
    "invite_friends_title": MessageLookupByLibrary.simpleMessage(
      "Invite Friends",
    ),
    "iqd": MessageLookupByLibrary.simpleMessage("IQD"),
    "issuer_label": MessageLookupByLibrary.simpleMessage("Issuer"),
    "itching_option": MessageLookupByLibrary.simpleMessage("Itching"),
    "iv_fluid_type_caps": MessageLookupByLibrary.simpleMessage("IV FLUID TYPE"),
    "iv_report_submitted": MessageLookupByLibrary.simpleMessage(
      "IV report submitted successfully",
    ),
    "iv_treatment_report_link": MessageLookupByLibrary.simpleMessage(
      "IV / Treatment Report",
    ),
    "iv_treatment_report_title": MessageLookupByLibrary.simpleMessage(
      "IV Treatment Report",
    ),
    "join": MessageLookupByLibrary.simpleMessage("Join"),
    "joinNetwork": MessageLookupByLibrary.simpleMessage(
      "Join our network of home healthcare services.\nStart by telling us a bit about yourself.",
    ),
    "join_consultation_action": MessageLookupByLibrary.simpleMessage(
      "Join Consultation",
    ),
    "join_network": MessageLookupByLibrary.simpleMessage(
      "Join our healthcare network and start managing your health journey today.",
    ),
    "join_window_opens_label": m10,
    "journal_department_label": MessageLookupByLibrary.simpleMessage(
      "Department",
    ),
    "journal_search_results_label": MessageLookupByLibrary.simpleMessage(
      "Search Results",
    ),
    "journal_signed_by_label": MessageLookupByLibrary.simpleMessage(
      "Signed by",
    ),
    "journal_site_label": MessageLookupByLibrary.simpleMessage("Site"),
    "keep_profile_updated_desc": MessageLookupByLibrary.simpleMessage(
      "Keep your profile updated for better care.",
    ),
    "key_skills_label": MessageLookupByLibrary.simpleMessage("Key Skills"),
    "kitchen": MessageLookupByLibrary.simpleMessage("Kitchen"),
    "lab_reports_findings": MessageLookupByLibrary.simpleMessage(
      "LAB REPORTS & FINDINGS",
    ),
    "lab_result": MessageLookupByLibrary.simpleMessage("Lab Result"),
    "label_hint": MessageLookupByLibrary.simpleMessage(
      "Label (e.g. Home, Work, Parents)",
    ),
    "label_required": MessageLookupByLibrary.simpleMessage("Label is required"),
    "lang_label": MessageLookupByLibrary.simpleMessage("LANG."),
    "lang_stat": MessageLookupByLibrary.simpleMessage("LANG."),
    "language": MessageLookupByLibrary.simpleMessage("Language"),
    "languages_spoken": MessageLookupByLibrary.simpleMessage(
      "Languages Spoken",
    ),
    "lastName": MessageLookupByLibrary.simpleMessage("Last Name"),
    "last_month": MessageLookupByLibrary.simpleMessage("last month"),
    "last_updated_legal": MessageLookupByLibrary.simpleMessage(
      "Last Updated: October 24, 2023",
    ),
    "last_visit": MessageLookupByLibrary.simpleMessage("Last visit"),
    "last_visit_label": MessageLookupByLibrary.simpleMessage("Last visit: "),
    "late_visits_30d": MessageLookupByLibrary.simpleMessage(
      "Late Visits (30d)",
    ),
    "late_warning_label": MessageLookupByLibrary.simpleMessage("Late Warning"),
    "late_warnings": MessageLookupByLibrary.simpleMessage("Late Warnings"),
    "latest_measurement": MessageLookupByLibrary.simpleMessage(
      "Latest Measurement",
    ),
    "latest_vitals_label": MessageLookupByLibrary.simpleMessage(
      "Latest Vitals",
    ),
    "launch_lexicon": MessageLookupByLibrary.simpleMessage("Launch Lexicon 🌐"),
    "laundryRoom": MessageLookupByLibrary.simpleMessage("Laundry Room"),
    "leave_your_message": MessageLookupByLibrary.simpleMessage(
      "Leave your message",
    ),
    "legalDivisions": MessageLookupByLibrary.simpleMessage("Legal Divisions"),
    "legal_agreements": MessageLookupByLibrary.simpleMessage(
      "Legal Agreements",
    ),
    "legal_rights_content": MessageLookupByLibrary.simpleMessage(
      "Under certain circumstances, you have rights under data protection laws in relation to your personal data, including the right to request access, correction, erasure, or restriction of processing.",
    ),
    "legal_rights_title": MessageLookupByLibrary.simpleMessage(
      "Your Legal Rights",
    ),
    "liability_indemnity_content": MessageLookupByLibrary.simpleMessage(
      "The platform is not liable for outcomes resulting from inaccurate information provided by the user or technical failures beyond our control.",
    ),
    "liability_indemnity_title": MessageLookupByLibrary.simpleMessage(
      "Liability & Indemnity",
    ),
    "license_label": MessageLookupByLibrary.simpleMessage("License"),
    "license_number_label": MessageLookupByLibrary.simpleMessage(
      "License Number",
    ),
    "live_label": MessageLookupByLibrary.simpleMessage("LIVE"),
    "livingRoom": MessageLookupByLibrary.simpleMessage("Living Room"),
    "loading": MessageLookupByLibrary.simpleMessage("Loading"),
    "loading_address": MessageLookupByLibrary.simpleMessage(
      "Loading address...",
    ),
    "loc_access_required": MessageLookupByLibrary.simpleMessage(
      "Location access required",
    ),
    "locating_you": MessageLookupByLibrary.simpleMessage("Locating you…"),
    "locationAndUtilities": MessageLookupByLibrary.simpleMessage(
      "Location and Utilities",
    ),
    "locationPermissionIsDenied": MessageLookupByLibrary.simpleMessage(
      "Location permission is denied.",
    ),
    "locationServiceIsDisabled": MessageLookupByLibrary.simpleMessage(
      "Location service is disabled.",
    ),
    "location_access_required": MessageLookupByLibrary.simpleMessage(
      "Location access required",
    ),
    "location_label": MessageLookupByLibrary.simpleMessage("LOCATION"),
    "location_label_caps": MessageLookupByLibrary.simpleMessage("LOCATION"),
    "location_saved": MessageLookupByLibrary.simpleMessage("Location saved"),
    "location_status": MessageLookupByLibrary.simpleMessage("Location Status"),
    "location_status_label": MessageLookupByLibrary.simpleMessage(
      "Location Status",
    ),
    "location_unavailable": MessageLookupByLibrary.simpleMessage(
      "Location unavailable",
    ),
    "logIn": MessageLookupByLibrary.simpleMessage("Log in"),
    "log_in": MessageLookupByLibrary.simpleMessage("Log In"),
    "log_medical_findings_desc": MessageLookupByLibrary.simpleMessage(
      "Log medical findings & treatment",
    ),
    "log_medication_desc": MessageLookupByLibrary.simpleMessage(
      "Log medication delivery and patient immediate response.",
    ),
    "log_vital_signs_desc": MessageLookupByLibrary.simpleMessage(
      "Log vital signs",
    ),
    "logged_by": MessageLookupByLibrary.simpleMessage("Logged by"),
    "login": MessageLookupByLibrary.simpleMessage("Login"),
    "login_button": MessageLookupByLibrary.simpleMessage("Login"),
    "logout": MessageLookupByLibrary.simpleMessage("Logout"),
    "logout_confirm": MessageLookupByLibrary.simpleMessage(
      "Are you sure you want to logout?",
    ),
    "low_label": MessageLookupByLibrary.simpleMessage("Low"),
    "low_risk": MessageLookupByLibrary.simpleMessage("Low Risk"),
    "loyalty_points": MessageLookupByLibrary.simpleMessage("Loyalty Points"),
    "maintenance_services": MessageLookupByLibrary.simpleMessage("Maintenance"),
    "male": MessageLookupByLibrary.simpleMessage("Male"),
    "male_label": MessageLookupByLibrary.simpleMessage("Male"),
    "manage_health_profiles": MessageLookupByLibrary.simpleMessage(
      "Manage health profiles and appointments",
    ),
    "manage_label": MessageLookupByLibrary.simpleMessage("Manage"),
    "map_not_available_yet": MessageLookupByLibrary.simpleMessage(
      "Live map isn\'t available yet",
    ),
    "mark_all_read": MessageLookupByLibrary.simpleMessage("Mark all read"),
    "mark_arrived": MessageLookupByLibrary.simpleMessage("Mark Arrived"),
    "mark_arrived_button": MessageLookupByLibrary.simpleMessage("Mark Arrived"),
    "marked_as_arrived": MessageLookupByLibrary.simpleMessage(
      "Marked as arrived",
    ),
    "marked_as_arrived_msg": MessageLookupByLibrary.simpleMessage(
      "Marked as arrived",
    ),
    "media_label": MessageLookupByLibrary.simpleMessage("Media"),
    "medical_credentials": MessageLookupByLibrary.simpleMessage(
      "Medical Credentials",
    ),
    "medical_credentials_hint": MessageLookupByLibrary.simpleMessage(
      "e.g. MBBS, MD Cardiology",
    ),
    "medical_data": MessageLookupByLibrary.simpleMessage("Medical Data"),
    "medical_data_title": MessageLookupByLibrary.simpleMessage("Medical data"),
    "medical_disclaimer_content": MessageLookupByLibrary.simpleMessage(
      "The content provided is for informational purposes only. It is not intended as a substitute for professional medical advice, diagnosis, or treatment. Always consult with a qualified healthcare provider regarding your specific medical conditions. Never disregard professional medical advice because of something you have read on this platform.",
    ),
    "medical_disclaimer_title": MessageLookupByLibrary.simpleMessage(
      "Medical Disclaimer",
    ),
    "medical_emergency": MessageLookupByLibrary.simpleMessage(
      "Medical emergency",
    ),
    "medical_file_category": MessageLookupByLibrary.simpleMessage("Category"),
    "medical_file_description": MessageLookupByLibrary.simpleMessage(
      "Description",
    ),
    "medical_file_title": MessageLookupByLibrary.simpleMessage("Title"),
    "medical_file_uploaded_success": MessageLookupByLibrary.simpleMessage(
      "Medical file uploaded successfully!",
    ),
    "medical_files": MessageLookupByLibrary.simpleMessage("Medical Files"),
    "medical_practitioner": MessageLookupByLibrary.simpleMessage(
      "Medical Practitioner",
    ),
    "medical_record": MessageLookupByLibrary.simpleMessage("Medical Record"),
    "medical_records": MessageLookupByLibrary.simpleMessage("Medical Records"),
    "medication_administration": MessageLookupByLibrary.simpleMessage(
      "Medication Administration",
    ),
    "medication_confirmed": MessageLookupByLibrary.simpleMessage(
      "Medication administration confirmed",
    ),
    "medication_name": MessageLookupByLibrary.simpleMessage("Medication Name"),
    "medication_name_hint": MessageLookupByLibrary.simpleMessage(
      "e.g. Furosemide",
    ),
    "medication_reconciliation": MessageLookupByLibrary.simpleMessage(
      "Medication Reconciliation",
    ),
    "medication_reconciliation_desc": MessageLookupByLibrary.simpleMessage(
      "Review and confirm current medications",
    ),
    "medication_update": MessageLookupByLibrary.simpleMessage(
      "Medication Update",
    ),
    "meeting_delivery": MessageLookupByLibrary.simpleMessage(
      "Meeting takes place between both parties to deliver the product",
    ),
    "member_added_success": MessageLookupByLibrary.simpleMessage(
      "Family member added successfully",
    ),
    "member_details": MessageLookupByLibrary.simpleMessage("Member Details"),
    "member_removed_success": MessageLookupByLibrary.simpleMessage(
      "Family member removed successfully",
    ),
    "member_since": m11,
    "member_updated_success": MessageLookupByLibrary.simpleMessage(
      "Family member updated successfully",
    ),
    "mentionAreaSize": MessageLookupByLibrary.simpleMessage(
      "Mention details such as the area/size",
    ),
    "message_action": MessageLookupByLibrary.simpleMessage("MESSAGE"),
    "message_hint_doctor": MessageLookupByLibrary.simpleMessage(
      "Hello doctor, I need help...",
    ),
    "message_hint_support": MessageLookupByLibrary.simpleMessage(
      "Hello support, I need assistance...",
    ),
    "message_label": MessageLookupByLibrary.simpleMessage("Message"),
    "message_write_subtitle": MessageLookupByLibrary.simpleMessage(
      "Write your first message",
    ),
    "messages_label": MessageLookupByLibrary.simpleMessage("Messages"),
    "mi_away_suffix": MessageLookupByLibrary.simpleMessage("mi away"),
    "microphone_permission_required": MessageLookupByLibrary.simpleMessage(
      "Microphone permission is required for this call.",
    ),
    "miles_away": MessageLookupByLibrary.simpleMessage("miles away"),
    "min_label": MessageLookupByLibrary.simpleMessage("MIN"),
    "mins_label": MessageLookupByLibrary.simpleMessage("mins"),
    "minutes_label": MessageLookupByLibrary.simpleMessage("Minutes"),
    "missing_report_label": MessageLookupByLibrary.simpleMessage(
      "Missing Report",
    ),
    "missing_reports": MessageLookupByLibrary.simpleMessage("Missing Reports"),
    "moderate_pain_label": MessageLookupByLibrary.simpleMessage("MODERATE"),
    "modernKitchen": MessageLookupByLibrary.simpleMessage("Modern Kitchen"),
    "mon_short": MessageLookupByLibrary.simpleMessage("MON"),
    "month": MessageLookupByLibrary.simpleMessage("Month"),
    "monthly_overview": MessageLookupByLibrary.simpleMessage(
      "Monthly Overview",
    ),
    "more": MessageLookupByLibrary.simpleMessage("More"),
    "multi_select": MessageLookupByLibrary.simpleMessage("MULTI-SELECT"),
    "multi_select_label": MessageLookupByLibrary.simpleMessage("MULTI-SELECT"),
    "myAds": MessageLookupByLibrary.simpleMessage("My Ads"),
    "my_allergies_title": MessageLookupByLibrary.simpleMessage("My Allergies"),
    "my_bookings": MessageLookupByLibrary.simpleMessage("My Bookings"),
    "my_current_location": MessageLookupByLibrary.simpleMessage(
      "My Current Location",
    ),
    "my_location": MessageLookupByLibrary.simpleMessage("My Location"),
    "my_route_label": MessageLookupByLibrary.simpleMessage("My Route"),
    "my_saved_locations": MessageLookupByLibrary.simpleMessage(
      "My Saved Locations",
    ),
    "na_value": MessageLookupByLibrary.simpleMessage("N/A"),
    "name": MessageLookupByLibrary.simpleMessage("Name"),
    "national_id_number": MessageLookupByLibrary.simpleMessage(
      "National ID Number",
    ),
    "nausea_option": MessageLookupByLibrary.simpleMessage("Nausea"),
    "navigate_action": MessageLookupByLibrary.simpleMessage("Navigate"),
    "navigate_label": MessageLookupByLibrary.simpleMessage("Navigate"),
    "need_help_contact": MessageLookupByLibrary.simpleMessage(
      "Need help? Contact Qospedale Support",
    ),
    "net_amount": MessageLookupByLibrary.simpleMessage("Net Amount"),
    "newAds": MessageLookupByLibrary.simpleMessage("New Ads"),
    "newPassword": MessageLookupByLibrary.simpleMessage("New Password"),
    "newPasswordConfirmation": MessageLookupByLibrary.simpleMessage(
      "New Password Confirmation",
    ),
    "new_assignment_title": MessageLookupByLibrary.simpleMessage(
      "New Assignment",
    ),
    "new_note_label": MessageLookupByLibrary.simpleMessage("New Note"),
    "new_password": MessageLookupByLibrary.simpleMessage("Enter New Password"),
    "new_password_hint": MessageLookupByLibrary.simpleMessage("HealthPass123"),
    "new_password_label": MessageLookupByLibrary.simpleMessage("New Password"),
    "next": MessageLookupByLibrary.simpleMessage("Next"),
    "next_follow_up": MessageLookupByLibrary.simpleMessage("NEXT FOLLOW-UP"),
    "next_visit_label": MessageLookupByLibrary.simpleMessage("Next Visit"),
    "nis_currency": MessageLookupByLibrary.simpleMessage("NIS"),
    "nis_label": MessageLookupByLibrary.simpleMessage("NIS"),
    "no": MessageLookupByLibrary.simpleMessage("No"),
    "noReviews": MessageLookupByLibrary.simpleMessage("No Reviews"),
    "noUnitsFound": MessageLookupByLibrary.simpleMessage("No units found"),
    "no_account": MessageLookupByLibrary.simpleMessage(
      "I don\'t have an account, create one",
    ),
    "no_active_assignment": MessageLookupByLibrary.simpleMessage(
      "No active assignment",
    ),
    "no_active_patient": MessageLookupByLibrary.simpleMessage(
      "No active patient right now",
    ),
    "no_active_visit_for_action": MessageLookupByLibrary.simpleMessage(
      "No active visit right now",
    ),
    "no_address_provided": MessageLookupByLibrary.simpleMessage(
      "No address provided",
    ),
    "no_address_selected": MessageLookupByLibrary.simpleMessage(
      "No address selected",
    ),
    "no_allergies_listed": MessageLookupByLibrary.simpleMessage(
      "No Allergies Listed",
    ),
    "no_allergies_recorded": MessageLookupByLibrary.simpleMessage(
      "No known allergies recorded",
    ),
    "no_allergies_reported": MessageLookupByLibrary.simpleMessage(
      "No allergies reported",
    ),
    "no_appointments": MessageLookupByLibrary.simpleMessage(
      "No appointments found",
    ),
    "no_available_assignments": MessageLookupByLibrary.simpleMessage(
      "No available assignments",
    ),
    "no_bio_available": MessageLookupByLibrary.simpleMessage(
      "No bio available.",
    ),
    "no_bookings_found": MessageLookupByLibrary.simpleMessage(
      "No bookings found",
    ),
    "no_chats_found": MessageLookupByLibrary.simpleMessage("No chats found"),
    "no_clinical_notes": MessageLookupByLibrary.simpleMessage(
      "No specific notes for this visit.",
    ),
    "no_clinical_records_found": MessageLookupByLibrary.simpleMessage(
      "No clinical records found",
    ),
    "no_daily_breakdown_yet": MessageLookupByLibrary.simpleMessage(
      "Daily breakdown not available yet",
    ),
    "no_data": MessageLookupByLibrary.simpleMessage("N/A"),
    "no_description": MessageLookupByLibrary.simpleMessage("No description"),
    "no_doctor_accepted": MessageLookupByLibrary.simpleMessage(
      "No doctor has accepted this visit yet",
    ),
    "no_doctors_description": MessageLookupByLibrary.simpleMessage(
      "Book an appointment first to start chatting",
    ),
    "no_doctors_found": MessageLookupByLibrary.simpleMessage(
      "No doctors found",
    ),
    "no_emergency_contact": MessageLookupByLibrary.simpleMessage(
      "No emergency contact on file",
    ),
    "no_feedback_available": MessageLookupByLibrary.simpleMessage(
      "No feedback available.",
    ),
    "no_feedback_yet": MessageLookupByLibrary.simpleMessage("No feedback yet"),
    "no_label": MessageLookupByLibrary.simpleMessage("No"),
    "no_latest_vital": MessageLookupByLibrary.simpleMessage(
      "No latest vital signs available.",
    ),
    "no_medical_files_found": MessageLookupByLibrary.simpleMessage(
      "No medical files found.",
    ),
    "no_members_added": MessageLookupByLibrary.simpleMessage(
      "No members added yet",
    ),
    "no_messages_yet": MessageLookupByLibrary.simpleMessage("No messages yet"),
    "no_notes_provided": MessageLookupByLibrary.simpleMessage(
      "No additional notes provided.",
    ),
    "no_notifications": MessageLookupByLibrary.simpleMessage(
      "No notifications yet",
    ),
    "no_options_available": MessageLookupByLibrary.simpleMessage(
      "No options available",
    ),
    "no_pain_label": MessageLookupByLibrary.simpleMessage("NO PAIN"),
    "no_patients_found": MessageLookupByLibrary.simpleMessage(
      "No patients found",
    ),
    "no_primary_address": MessageLookupByLibrary.simpleMessage(
      "No primary address selected",
    ),
    "no_reaction_option": MessageLookupByLibrary.simpleMessage("No reaction"),
    "no_recent_activity": MessageLookupByLibrary.simpleMessage(
      "No recent activity yet",
    ),
    "no_recent_payouts": MessageLookupByLibrary.simpleMessage(
      "No recent payouts",
    ),
    "no_recent_visits": MessageLookupByLibrary.simpleMessage(
      "No recent visits",
    ),
    "no_reviews_yet": MessageLookupByLibrary.simpleMessage(
      "No patient reviews yet",
    ),
    "no_routes_today": MessageLookupByLibrary.simpleMessage(
      "No visits scheduled for this day",
    ),
    "no_saved_locations": MessageLookupByLibrary.simpleMessage(
      "No saved locations yet.",
    ),
    "no_saved_locations_found": MessageLookupByLibrary.simpleMessage(
      "No saved locations found",
    ),
    "no_services_available": MessageLookupByLibrary.simpleMessage(
      "No services available",
    ),
    "no_services_moment": MessageLookupByLibrary.simpleMessage(
      "No services available at the moment",
    ),
    "no_slots_available": MessageLookupByLibrary.simpleMessage(
      "No slots available for this day",
    ),
    "no_specific_notes": MessageLookupByLibrary.simpleMessage(
      "No specific notes for this visit.",
    ),
    "no_stops_for_filter": MessageLookupByLibrary.simpleMessage(
      "No visits match this filter",
    ),
    "no_visit_details": MessageLookupByLibrary.simpleMessage(
      "No visit details available",
    ),
    "no_vitals_found": MessageLookupByLibrary.simpleMessage(
      "No vital signs recorded yet.",
    ),
    "no_waiting_patients": MessageLookupByLibrary.simpleMessage(
      "No patients waiting right now",
    ),
    "noiseReductionFeatures": MessageLookupByLibrary.simpleMessage(
      "Noise Reduction Features",
    ),
    "none_label": MessageLookupByLibrary.simpleMessage("None"),
    "normalAd": MessageLookupByLibrary.simpleMessage("Normal Ad"),
    "normal_label": MessageLookupByLibrary.simpleMessage("Normal"),
    "normal_priority": MessageLookupByLibrary.simpleMessage("NORMAL"),
    "not_available_from_backend": MessageLookupByLibrary.simpleMessage(
      "Not available yet",
    ),
    "not_paid_yet": MessageLookupByLibrary.simpleMessage(
      "Patient has not paid yet",
    ),
    "not_scheduled": MessageLookupByLibrary.simpleMessage("Not scheduled"),
    "not_verified": MessageLookupByLibrary.simpleMessage(
      "Identity Not Verified",
    ),
    "notes_hint": MessageLookupByLibrary.simpleMessage(
      "Optional clinical notes...",
    ),
    "notes_hint_family": MessageLookupByLibrary.simpleMessage(
      "Mention any chronic conditions, or medications...",
    ),
    "notes_label": MessageLookupByLibrary.simpleMessage("Notes"),
    "notification": MessageLookupByLibrary.simpleMessage("Notification"),
    "notification_preferences_label": MessageLookupByLibrary.simpleMessage(
      "Notification Preferences",
    ),
    "notifications": MessageLookupByLibrary.simpleMessage("Notifications"),
    "nurse": MessageLookupByLibrary.simpleMessage("Nurse"),
    "nurse_account_tab": MessageLookupByLibrary.simpleMessage("Account"),
    "nurse_away": m12,
    "nurse_clinical_tab": MessageLookupByLibrary.simpleMessage("Clinical"),
    "nurse_credential_suffix": MessageLookupByLibrary.simpleMessage("RN"),
    "nurse_dashboard_active_visit": MessageLookupByLibrary.simpleMessage(
      "Active Visit",
    ),
    "nurse_dashboard_greeting": m13,
    "nurse_dashboard_tab": MessageLookupByLibrary.simpleMessage("Dashboard"),
    "nurse_dashboard_title": MessageLookupByLibrary.simpleMessage(
      "Nurse Dashboard",
    ),
    "nurse_dashboard_todays_routes": MessageLookupByLibrary.simpleMessage(
      "Today\'s Routes",
    ),
    "nurse_dashboard_waiting_patients": MessageLookupByLibrary.simpleMessage(
      "Waiting Patients",
    ),
    "nurse_routes_tab": MessageLookupByLibrary.simpleMessage("Routes"),
    "nurse_visit": MessageLookupByLibrary.simpleMessage("Nurse Visit"),
    "nurse_visits_tab": MessageLookupByLibrary.simpleMessage("Visits"),
    "objective_caps": MessageLookupByLibrary.simpleMessage("OBJECTIVE"),
    "officeAddress": MessageLookupByLibrary.simpleMessage(
      "Real Estate Company address",
    ),
    "officeName": MessageLookupByLibrary.simpleMessage(
      "Real Estate Company name",
    ),
    "official_doc": MessageLookupByLibrary.simpleMessage("OFFICIAL DOCUMENT"),
    "offline": MessageLookupByLibrary.simpleMessage("Offline"),
    "offline_caps": MessageLookupByLibrary.simpleMessage("OFFLINE"),
    "oldPassword": MessageLookupByLibrary.simpleMessage("Old Password"),
    "on_call_caps": MessageLookupByLibrary.simpleMessage("ON CALL"),
    "on_call_label": MessageLookupByLibrary.simpleMessage("On-Call"),
    "on_site_service": MessageLookupByLibrary.simpleMessage("On-Site Service"),
    "on_the_way": MessageLookupByLibrary.simpleMessage("ON THE WAY"),
    "on_time_rate_label": MessageLookupByLibrary.simpleMessage("On-Time Rate"),
    "online_consultation_label": MessageLookupByLibrary.simpleMessage(
      "Online Consultation",
    ),
    "online_now": MessageLookupByLibrary.simpleMessage("Online now"),
    "open_maps": MessageLookupByLibrary.simpleMessage("Open Maps"),
    "open_maps_button": MessageLookupByLibrary.simpleMessage("Open Maps"),
    "optimize_label": MessageLookupByLibrary.simpleMessage("Optimize"),
    "orContinueWith": MessageLookupByLibrary.simpleMessage("OR CONTINUE WITH"),
    "or_continue_with": MessageLookupByLibrary.simpleMessage(
      "OR CONTINUE WITH",
    ),
    "or_label": MessageLookupByLibrary.simpleMessage("OR"),
    "order_accepted": MessageLookupByLibrary.simpleMessage(
      "The order delivery has been accepted",
    ),
    "order_code": MessageLookupByLibrary.simpleMessage("order_code"),
    "order_delivered": MessageLookupByLibrary.simpleMessage(
      "The order has been delivered",
    ),
    "order_details": MessageLookupByLibrary.simpleMessage("Order Details"),
    "order_pending": MessageLookupByLibrary.simpleMessage(
      "The order is being prepared",
    ),
    "order_priority": MessageLookupByLibrary.simpleMessage("Order Priority"),
    "order_ready": MessageLookupByLibrary.simpleMessage(
      "Your order is ready for delivery",
    ),
    "orders": MessageLookupByLibrary.simpleMessage("Orders"),
    "orthopedist": MessageLookupByLibrary.simpleMessage("Orthopedist"),
    "other": MessageLookupByLibrary.simpleMessage("Other"),
    "other_observations": MessageLookupByLibrary.simpleMessage(
      "Other Observations",
    ),
    "others": MessageLookupByLibrary.simpleMessage("Others"),
    "otpIsSendTo": m14,
    "otpMustBe6Digits": MessageLookupByLibrary.simpleMessage(
      "OTP must be 6 digits",
    ),
    "otpResentSuccessfully": MessageLookupByLibrary.simpleMessage(
      "OTP resent successfully",
    ),
    "otp_enter": MessageLookupByLibrary.simpleMessage("Enter OTP Code"),
    "outcome_complete": MessageLookupByLibrary.simpleMessage("Complete"),
    "outcome_incomplete": MessageLookupByLibrary.simpleMessage("Incomplete"),
    "outdoorSeating": MessageLookupByLibrary.simpleMessage("Outdoor Seating"),
    "oxygen_sat_label": MessageLookupByLibrary.simpleMessage("Oxygen Sat."),
    "oxygen_sat_short": MessageLookupByLibrary.simpleMessage("SPO2"),
    "oxygen_saturation_label": MessageLookupByLibrary.simpleMessage(
      "Oxygen Saturation",
    ),
    "packages": MessageLookupByLibrary.simpleMessage("Packages"),
    "paid": MessageLookupByLibrary.simpleMessage("Paid"),
    "paid_status": MessageLookupByLibrary.simpleMessage("PAID"),
    "pain_hint": MessageLookupByLibrary.simpleMessage("0 (none) – 10 (worst)"),
    "pain_label": MessageLookupByLibrary.simpleMessage("Pain Level"),
    "pain_level_label": MessageLookupByLibrary.simpleMessage("Pain Level"),
    "pain_score_label": MessageLookupByLibrary.simpleMessage("Pain Score"),
    "pain_score_required": MessageLookupByLibrary.simpleMessage(
      "Please select a pain score",
    ),
    "parking": MessageLookupByLibrary.simpleMessage(
      "Parking (Garage, Driveway, Covered Parking)",
    ),
    "parkingLot": MessageLookupByLibrary.simpleMessage("Parking Lot"),
    "password": MessageLookupByLibrary.simpleMessage("PASSWORD"),
    "passwordConfirmation": MessageLookupByLibrary.simpleMessage(
      "Password Confirmation",
    ),
    "passwordMustBeAtLeast8Characters": MessageLookupByLibrary.simpleMessage(
      "Password must be at least 8 characters",
    ),
    "password_label": MessageLookupByLibrary.simpleMessage("PASSWORD"),
    "password_min_length": MessageLookupByLibrary.simpleMessage(
      "Password must be at least 8 characters",
    ),
    "password_must_be_at_least_8_characters":
        MessageLookupByLibrary.simpleMessage(
          "Password must be at least 8 characters",
        ),
    "password_reset_success_desc": MessageLookupByLibrary.simpleMessage(
      "Your password has been updated. You can\nnow log in to your account with your new\ncredentials.",
    ),
    "password_reset_success_title": MessageLookupByLibrary.simpleMessage(
      "Password Reset Successful!",
    ),
    "password_strength_label": MessageLookupByLibrary.simpleMessage(
      "PASSWORD STRENGTH",
    ),
    "password_strength_medium": MessageLookupByLibrary.simpleMessage("Medium"),
    "password_strength_strong": MessageLookupByLibrary.simpleMessage("Strong"),
    "password_strength_weak": MessageLookupByLibrary.simpleMessage("Weak"),
    "passwordsDoNotMatch": MessageLookupByLibrary.simpleMessage(
      "Passwords do not match",
    ),
    "passwordsDoesNotMatch": MessageLookupByLibrary.simpleMessage(
      "Passwords does not match",
    ),
    "passwordsMatch": MessageLookupByLibrary.simpleMessage("Passwords match"),
    "passwords_do_not_match": MessageLookupByLibrary.simpleMessage(
      "Passwords do not match",
    ),
    "passwords_dont_match": MessageLookupByLibrary.simpleMessage(
      "Passwords do not match",
    ),
    "past": MessageLookupByLibrary.simpleMessage("Past"),
    "past_appointments": MessageLookupByLibrary.simpleMessage(
      "Past Appointments",
    ),
    "past_bookings": MessageLookupByLibrary.simpleMessage("Past Bookings"),
    "patient": MessageLookupByLibrary.simpleMessage("Patient"),
    "patient_address_caps": MessageLookupByLibrary.simpleMessage(
      "PATIENT ADDRESS",
    ),
    "patient_address_label": MessageLookupByLibrary.simpleMessage(
      "PATIENT ADDRESS",
    ),
    "patient_assessment": MessageLookupByLibrary.simpleMessage(
      "Patient Assessment",
    ),
    "patient_documentation": MessageLookupByLibrary.simpleMessage(
      "Patient Documentation",
    ),
    "patient_feedback": MessageLookupByLibrary.simpleMessage(
      "Patient Feedback",
    ),
    "patient_file_label": MessageLookupByLibrary.simpleMessage("Patient File"),
    "patient_files_label": MessageLookupByLibrary.simpleMessage(
      "Patient Files",
    ),
    "patient_info_label": MessageLookupByLibrary.simpleMessage("Patient Info"),
    "patient_information_label": MessageLookupByLibrary.simpleMessage(
      "Patient Information",
    ),
    "patient_information_title": MessageLookupByLibrary.simpleMessage(
      "Patient Information",
    ),
    "patient_label": MessageLookupByLibrary.simpleMessage("Patient"),
    "patient_not_home": MessageLookupByLibrary.simpleMessage(
      "Patient not home",
    ),
    "patient_profile_title": MessageLookupByLibrary.simpleMessage(
      "Patient Profile",
    ),
    "patient_rating_label": MessageLookupByLibrary.simpleMessage(
      "Patient Rating",
    ),
    "patient_reaction_log": MessageLookupByLibrary.simpleMessage(
      "Patient Reaction Log",
    ),
    "patient_verification": MessageLookupByLibrary.simpleMessage(
      "Patient Verification",
    ),
    "patient_verification_title": MessageLookupByLibrary.simpleMessage(
      "Patient Verification",
    ),
    "patient_verified_success": MessageLookupByLibrary.simpleMessage(
      "Patient verified successfully",
    ),
    "patient_vitals": MessageLookupByLibrary.simpleMessage("Patient Vitals"),
    "patients": MessageLookupByLibrary.simpleMessage("Patients"),
    "patients_label": MessageLookupByLibrary.simpleMessage("Patients"),
    "patients_title": MessageLookupByLibrary.simpleMessage("Patients"),
    "patients_waiting_count": MessageLookupByLibrary.simpleMessage(
      "Patients Waiting",
    ),
    "pay_now": MessageLookupByLibrary.simpleMessage("Pay Now"),
    "payment_back_to_home": MessageLookupByLibrary.simpleMessage(
      "Back to Home",
    ),
    "payment_booked_on": m15,
    "payment_booking_ref": m16,
    "payment_booking_summary": MessageLookupByLibrary.simpleMessage(
      "Booking Summary",
    ),
    "payment_checkout": MessageLookupByLibrary.simpleMessage(
      "Payment Checkout",
    ),
    "payment_contact_support": MessageLookupByLibrary.simpleMessage(
      "Contact Support",
    ),
    "payment_details": MessageLookupByLibrary.simpleMessage("Payment Details"),
    "payment_dispatch_label": MessageLookupByLibrary.simpleMessage("DISPATCH"),
    "payment_history_label": MessageLookupByLibrary.simpleMessage(
      "Payment History",
    ),
    "payment_info": MessageLookupByLibrary.simpleMessage("Payment Information"),
    "payment_label": MessageLookupByLibrary.simpleMessage("Payment"),
    "payment_method": MessageLookupByLibrary.simpleMessage("Payment Method"),
    "payment_method_label": MessageLookupByLibrary.simpleMessage(
      "Payment Method",
    ),
    "payment_method_title": MessageLookupByLibrary.simpleMessage(
      "Payment Method",
    ),
    "payment_questions_booking": MessageLookupByLibrary.simpleMessage(
      "Questions about your booking?",
    ),
    "payment_status": MessageLookupByLibrary.simpleMessage("Payment Status"),
    "payment_status_label": MessageLookupByLibrary.simpleMessage(
      "Payment Status",
    ),
    "payment_success": MessageLookupByLibrary.simpleMessage(
      "Payment processed successfully",
    ),
    "payment_success_subtitle": MessageLookupByLibrary.simpleMessage(
      "Your request has been received",
    ),
    "payment_success_title": MessageLookupByLibrary.simpleMessage(
      "Booking Successful",
    ),
    "payment_total_amount_label": MessageLookupByLibrary.simpleMessage(
      "TOTAL AMOUNT",
    ),
    "payment_view_my_bookings": MessageLookupByLibrary.simpleMessage(
      "View My Bookings",
    ),
    "payout_processing_note": MessageLookupByLibrary.simpleMessage(
      "Payouts are usually processed within 2-3 business days depending on your bank\'s policies.",
    ),
    "payout_requested": MessageLookupByLibrary.simpleMessage(
      "Payout Requested",
    ),
    "payout_requested_desc": MessageLookupByLibrary.simpleMessage(
      "Your funds are being processed and will be available soon.",
    ),
    "payout_to_bank": MessageLookupByLibrary.simpleMessage("Payout to Bank"),
    "pending": MessageLookupByLibrary.simpleMessage("Pending"),
    "pending_badge": MessageLookupByLibrary.simpleMessage("PENDING"),
    "pending_label": MessageLookupByLibrary.simpleMessage("Pending"),
    "pending_payout_label": MessageLookupByLibrary.simpleMessage("Pending"),
    "pending_reports_label": MessageLookupByLibrary.simpleMessage(
      "Pending Reports",
    ),
    "pending_verification": MessageLookupByLibrary.simpleMessage(
      "Verification Pending",
    ),
    "pending_verification_desc": MessageLookupByLibrary.simpleMessage(
      "Your document is currently being reviewed by our team. We\'ll update you soon.",
    ),
    "perMonth": MessageLookupByLibrary.simpleMessage("Per Month"),
    "personalAccount": MessageLookupByLibrary.simpleMessage("Personal Account"),
    "personal_details": MessageLookupByLibrary.simpleMessage(
      "Personal Details",
    ),
    "personal_details_description": MessageLookupByLibrary.simpleMessage(
      "Help us provide better care by completing your health profile. This information is kept strictly confidential.",
    ),
    "personal_details_title": MessageLookupByLibrary.simpleMessage(
      "Personal Details",
    ),
    "personal_info": MessageLookupByLibrary.simpleMessage(
      "Personal Information",
    ),
    "personal_info_subtitle": MessageLookupByLibrary.simpleMessage(
      "Name, Email, Phone",
    ),
    "personalization_desc": MessageLookupByLibrary.simpleMessage(
      "To tailor content and recommendations based on your preferences.",
    ),
    "personalization_title": MessageLookupByLibrary.simpleMessage(
      "Personalization",
    ),
    "petFriendlyFeatures": MessageLookupByLibrary.simpleMessage(
      "Pet-Friendly Features",
    ),
    "phone": MessageLookupByLibrary.simpleMessage("Phone"),
    "phoneNumber": MessageLookupByLibrary.simpleMessage("PHONE NUMBER"),
    "phoneNumberAlreadyRegistered": MessageLookupByLibrary.simpleMessage(
      "Phone number already registered",
    ),
    "phone_hint": MessageLookupByLibrary.simpleMessage("+201000000000"),
    "phone_label": MessageLookupByLibrary.simpleMessage("Phone"),
    "phone_number_hint": MessageLookupByLibrary.simpleMessage("+201000000000"),
    "phone_number_label": MessageLookupByLibrary.simpleMessage("PHONE NUMBER"),
    "photo_id_check": MessageLookupByLibrary.simpleMessage("Photo ID Check"),
    "photo_id_check_desc": MessageLookupByLibrary.simpleMessage(
      "Please verify the patient\'s identity using a government-issued ID.",
    ),
    "photo_id_check_title": MessageLookupByLibrary.simpleMessage(
      "Photo ID Check",
    ),
    "physical_examination": MessageLookupByLibrary.simpleMessage(
      "Physical Examination",
    ),
    "physical_examination_hint": MessageLookupByLibrary.simpleMessage(
      "Physical Examination",
    ),
    "physical_therapy": MessageLookupByLibrary.simpleMessage(
      "Physical therapy",
    ),
    "pinIsIncorrect": MessageLookupByLibrary.simpleMessage("Pin is incorrect"),
    "pinterest": MessageLookupByLibrary.simpleMessage("Pinterest"),
    "plan_caps": MessageLookupByLibrary.simpleMessage("PLAN"),
    "plan_of_care_update": MessageLookupByLibrary.simpleMessage(
      "Plan of Care Update",
    ),
    "plan_of_care_update_desc": MessageLookupByLibrary.simpleMessage(
      "Requires signature",
    ),
    "platinum": MessageLookupByLibrary.simpleMessage("PLATINUM"),
    "playground": MessageLookupByLibrary.simpleMessage("Playground"),
    "pleaseAcceptTheTermsAndConditions": MessageLookupByLibrary.simpleMessage(
      "Please accept the terms and conditions",
    ),
    "pleaseConfirmYourNewPassword": MessageLookupByLibrary.simpleMessage(
      "Please confirm your new password",
    ),
    "pleaseConfirmYourPassword": MessageLookupByLibrary.simpleMessage(
      "Please confirm your password",
    ),
    "pleaseEnterAValidEmail": MessageLookupByLibrary.simpleMessage(
      "Please enter a valid email",
    ),
    "pleaseEnterAValidPassword": MessageLookupByLibrary.simpleMessage(
      "Please enter a valid password",
    ),
    "pleaseEnterAValidPhoneNumber": MessageLookupByLibrary.simpleMessage(
      "Please enter a valid phone number",
    ),
    "pleaseEnterOtp": MessageLookupByLibrary.simpleMessage("Please enter OTP"),
    "pleaseEnterTheActivationCode": MessageLookupByLibrary.simpleMessage(
      "Please enter the activation code",
    ),
    "pleaseEnterYourConfirmPassword": MessageLookupByLibrary.simpleMessage(
      "Please enter your confirm password",
    ),
    "pleaseEnterYourEmail": MessageLookupByLibrary.simpleMessage(
      "Please enter your email",
    ),
    "pleaseEnterYourFirstName": MessageLookupByLibrary.simpleMessage(
      "Please enter your first name",
    ),
    "pleaseEnterYourLastName": MessageLookupByLibrary.simpleMessage(
      "Please enter your last name",
    ),
    "pleaseEnterYourName": MessageLookupByLibrary.simpleMessage(
      "Please enter your name",
    ),
    "pleaseEnterYourNewPassword": MessageLookupByLibrary.simpleMessage(
      "Please enter your new password",
    ),
    "pleaseEnterYourOldPassword": MessageLookupByLibrary.simpleMessage(
      "Please enter your old password",
    ),
    "pleaseEnterYourPassword": MessageLookupByLibrary.simpleMessage(
      "Please enter your password",
    ),
    "pleaseEnterYourPhoneNumber": MessageLookupByLibrary.simpleMessage(
      "Please enter your phone number",
    ),
    "pleaseSelectYourLocationFirst": MessageLookupByLibrary.simpleMessage(
      "Please select your location first",
    ),
    "please_confirm_password": MessageLookupByLibrary.simpleMessage(
      "Please confirm your password",
    ),
    "please_enter_email": MessageLookupByLibrary.simpleMessage(
      "Please enter your email",
    ),
    "please_enter_id_number": MessageLookupByLibrary.simpleMessage(
      "Please enter your ID number",
    ),
    "please_enter_message": MessageLookupByLibrary.simpleMessage(
      "Please enter a message",
    ),
    "please_enter_name": MessageLookupByLibrary.simpleMessage(
      "Please enter your name",
    ),
    "please_enter_password": MessageLookupByLibrary.simpleMessage(
      "Please enter your password",
    ),
    "please_enter_phone": MessageLookupByLibrary.simpleMessage(
      "Please enter your phone number",
    ),
    "please_enter_valid_email": MessageLookupByLibrary.simpleMessage(
      "Please enter a valid email",
    ),
    "please_fill_required_fields": MessageLookupByLibrary.simpleMessage(
      "Please fill in all required fields before continuing",
    ),
    "please_select_doctor": MessageLookupByLibrary.simpleMessage(
      "Please select a doctor",
    ),
    "please_select_document": MessageLookupByLibrary.simpleMessage(
      "Please select a document file first",
    ),
    "please_select_saved_location": MessageLookupByLibrary.simpleMessage(
      "Please select a saved location to proceed",
    ),
    "please_specify_hint": MessageLookupByLibrary.simpleMessage(
      "Please specify",
    ),
    "policy_number_label": MessageLookupByLibrary.simpleMessage(
      "Policy Number",
    ),
    "policy_questions": MessageLookupByLibrary.simpleMessage(
      "Questions about this policy?",
    ),
    "postCode": MessageLookupByLibrary.simpleMessage("Post Code"),
    "preferences": MessageLookupByLibrary.simpleMessage("PREFERENCES"),
    "preparing_your_call": MessageLookupByLibrary.simpleMessage(
      "Preparing your call...",
    ),
    "prescribed": MessageLookupByLibrary.simpleMessage("Prescribed"),
    "prescribed_medications_label": MessageLookupByLibrary.simpleMessage(
      "Prescribed Medications",
    ),
    "prescription": MessageLookupByLibrary.simpleMessage("Prescription"),
    "previous_orders": MessageLookupByLibrary.simpleMessage("Previous Orders"),
    "price": MessageLookupByLibrary.simpleMessage("Price"),
    "priceMustBeAdded": MessageLookupByLibrary.simpleMessage(
      "Price must be added",
    ),
    "pricePerMonth": m17,
    "price_breakdown_header": MessageLookupByLibrary.simpleMessage(
      "PRICE BREAKDOWN",
    ),
    "price_label": MessageLookupByLibrary.simpleMessage("Price"),
    "primary": MessageLookupByLibrary.simpleMessage("Primary"),
    "primary_address": MessageLookupByLibrary.simpleMessage("Primary Address"),
    "primary_reason_for_outcome": MessageLookupByLibrary.simpleMessage(
      "Primary Reason for Outcome",
    ),
    "print_plan": MessageLookupByLibrary.simpleMessage("Print Plan"),
    "priority_actions": MessageLookupByLibrary.simpleMessage(
      "Priority Actions",
    ),
    "priority_alerts_center": MessageLookupByLibrary.simpleMessage(
      "Priority Alerts Center",
    ),
    "priority_alerts_desc": MessageLookupByLibrary.simpleMessage(
      "Centralized operational oversight and critical patient escalations for immediate response.",
    ),
    "priority_assignment_caps": MessageLookupByLibrary.simpleMessage(
      "PRIORITY ASSIGNMENT",
    ),
    "priority_assignment_suffix": MessageLookupByLibrary.simpleMessage(
      " PRIORITY ASSIGNMENT",
    ),
    "priority_level": MessageLookupByLibrary.simpleMessage("Priority Level"),
    "priority_level_caps": MessageLookupByLibrary.simpleMessage(
      "PRIORITY LEVEL",
    ),
    "privacyAndCondition": MessageLookupByLibrary.simpleMessage(
      "Our Privacy and Condition",
    ),
    "privacy_data": MessageLookupByLibrary.simpleMessage("Privacy & Data"),
    "privacy_desc": MessageLookupByLibrary.simpleMessage(
      "We value the trust you place in us when you share your personal data. This policy explains how we collect, use, and protect your information across our services.",
    ),
    "privacy_matters": MessageLookupByLibrary.simpleMessage(
      "Your Privacy Matters",
    ),
    "privacy_policy": MessageLookupByLibrary.simpleMessage("Privacy Policy"),
    "privacy_policy_description": MessageLookupByLibrary.simpleMessage(
      "At Taskura Provider, we respect your privacy and are committed to protecting your personal data. We only collect the information necessary to provide and improve our service, such as your name, phone number, and location. Your information will not be shared with any third parties outside of the service provision context, and it is stored using advanced security systems. By using the application, you agree to this privacy policy, and we will notify you of any future changes to this policy.",
    ),
    "privacy_policy_title": MessageLookupByLibrary.simpleMessage(
      "Privacy Policy",
    ),
    "privacy_security_content": MessageLookupByLibrary.simpleMessage(
      "Your privacy is important to us. We use industry-standard encryption to protect your data. By using this service, you agree to our data collection practices as outlined in our Privacy Policy.",
    ),
    "privacy_security_title": MessageLookupByLibrary.simpleMessage(
      "Privacy & Data Security",
    ),
    "privateBeachAccess": MessageLookupByLibrary.simpleMessage(
      "Private Beach Access",
    ),
    "processed_caps": MessageLookupByLibrary.simpleMessage("PROCESSED"),
    "processed_label": MessageLookupByLibrary.simpleMessage("PROCESSED"),
    "processed_label_caps": MessageLookupByLibrary.simpleMessage("PROCESSED"),
    "processing_fee": MessageLookupByLibrary.simpleMessage(
      "Processing Fee (1.5%)",
    ),
    "processing_request_caps": MessageLookupByLibrary.simpleMessage(
      "PROCESSING REQUEST",
    ),
    "products": MessageLookupByLibrary.simpleMessage("Products"),
    "professional_credentials": MessageLookupByLibrary.simpleMessage(
      "Professional Credentials",
    ),
    "professional_info_label": MessageLookupByLibrary.simpleMessage(
      "Professional Info",
    ),
    "profile": MessageLookupByLibrary.simpleMessage("Profile"),
    "profile_setup": MessageLookupByLibrary.simpleMessage("Profile Setup"),
    "profile_setup_title": MessageLookupByLibrary.simpleMessage(
      "Profile Setup",
    ),
    "profile_updated_success": MessageLookupByLibrary.simpleMessage(
      "Profile updated successfully!",
    ),
    "profile_updated_successfully": MessageLookupByLibrary.simpleMessage(
      "Profile updated successfully!",
    ),
    "progress_label": MessageLookupByLibrary.simpleMessage("PROGRESS"),
    "propertyDescription": MessageLookupByLibrary.simpleMessage(
      "Property Description",
    ),
    "propertyDescriptionMustBeAdded": MessageLookupByLibrary.simpleMessage(
      "Property description must be added",
    ),
    "propertyDetails": MessageLookupByLibrary.simpleMessage("Property Details"),
    "propertyImages": MessageLookupByLibrary.simpleMessage("Property Images"),
    "propertyImagesMustBeAdded": MessageLookupByLibrary.simpleMessage(
      "Property Images Must Be Added",
    ),
    "propertyType": MessageLookupByLibrary.simpleMessage("Property Type"),
    "provide_reason": MessageLookupByLibrary.simpleMessage(
      "Please provide a reason for the visit",
    ),
    "provider": MessageLookupByLibrary.simpleMessage("Provider"),
    "provider_digital_signature": MessageLookupByLibrary.simpleMessage(
      "Provider Digital Signature",
    ),
    "provider_quality_score": MessageLookupByLibrary.simpleMessage(
      "Provider Quality Score",
    ),
    "provider_status_caps": MessageLookupByLibrary.simpleMessage(
      "PROVIDER STATUS",
    ),
    "proximityToHospitals": MessageLookupByLibrary.simpleMessage(
      "Proximity to Hospitals",
    ),
    "proximityToParks": MessageLookupByLibrary.simpleMessage(
      "Proximity to Parks",
    ),
    "proximityToPublicTransport": MessageLookupByLibrary.simpleMessage(
      "Proximity to Public Transport",
    ),
    "proximityToSchools": MessageLookupByLibrary.simpleMessage(
      "Proximity to Schools",
    ),
    "proximityToShoppingCenters": MessageLookupByLibrary.simpleMessage(
      "Proximity to Shopping Centers",
    ),
    "publicAuctions": MessageLookupByLibrary.simpleMessage("Public Auctions"),
    "quantity": MessageLookupByLibrary.simpleMessage("Quantity"),
    "quarterly_caps": MessageLookupByLibrary.simpleMessage("QUARTERLY"),
    "quick_book": MessageLookupByLibrary.simpleMessage("Quick Book"),
    "radiology_consent_note": MessageLookupByLibrary.simpleMessage(
      "By submitting this order, you confirm clinical necessity and that appropriate patient consent has been obtained for this radiological procedure.",
    ),
    "rate_experience": MessageLookupByLibrary.simpleMessage(
      "Rate Your Experience",
    ),
    "rating": m18,
    "ratings": MessageLookupByLibrary.simpleMessage("Ratings"),
    "ratings_count": m19,
    "reaction_desc_label": MessageLookupByLibrary.simpleMessage(
      "Reaction Description",
    ),
    "reaction_label": MessageLookupByLibrary.simpleMessage("Reaction: "),
    "reaction_not_specified": MessageLookupByLibrary.simpleMessage(
      "Reaction not specified",
    ),
    "read_latest_article": MessageLookupByLibrary.simpleMessage(
      "Read latest article",
    ),
    "readyToExplore": MessageLookupByLibrary.simpleMessage("Ready to explore?"),
    "ready_for_check_in": MessageLookupByLibrary.simpleMessage(
      "Ready for Check-in",
    ),
    "realEstateOffices": MessageLookupByLibrary.simpleMessage(
      "Real Estate Offices",
    ),
    "realEstates": MessageLookupByLibrary.simpleMessage("Real Estates"),
    "realStateOffices": MessageLookupByLibrary.simpleMessage(
      "Real state offices",
    ),
    "reason_for_scan": MessageLookupByLibrary.simpleMessage(
      "REASON FOR SCAN / NOTES",
    ),
    "reason_for_visit": MessageLookupByLibrary.simpleMessage(
      "Reason for visit (Notes)",
    ),
    "reason_medical_emergency": MessageLookupByLibrary.simpleMessage(
      "Medical emergency",
    ),
    "reason_patient_not_home": MessageLookupByLibrary.simpleMessage(
      "Patient not home",
    ),
    "reason_safety_concern": MessageLookupByLibrary.simpleMessage(
      "Safety concern",
    ),
    "reasoning_label": MessageLookupByLibrary.simpleMessage("Reasoning"),
    "recent_activity_caps": MessageLookupByLibrary.simpleMessage(
      "RECENT ACTIVITY",
    ),
    "recent_activity_label": MessageLookupByLibrary.simpleMessage(
      "Recent Activity",
    ),
    "recent_activity_title": MessageLookupByLibrary.simpleMessage(
      "Recent Activity",
    ),
    "recent_documents": MessageLookupByLibrary.simpleMessage(
      "Recent Documents",
    ),
    "recent_history": MessageLookupByLibrary.simpleMessage("Recent History"),
    "recent_lab_results": MessageLookupByLibrary.simpleMessage(
      "Recent Lab Results",
    ),
    "recent_payouts": MessageLookupByLibrary.simpleMessage("Recent Payouts"),
    "recent_reviews": MessageLookupByLibrary.simpleMessage("Recent Reviews"),
    "recent_reviews_label": MessageLookupByLibrary.simpleMessage(
      "Recent Reviews",
    ),
    "recent_visits": MessageLookupByLibrary.simpleMessage("Recent Visits"),
    "recent_visits_label": MessageLookupByLibrary.simpleMessage(
      "Recent Visits",
    ),
    "receptionArea": MessageLookupByLibrary.simpleMessage("Reception Area"),
    "record_vitals": MessageLookupByLibrary.simpleMessage("Record Vitals"),
    "record_vitals_label": MessageLookupByLibrary.simpleMessage(
      "Record Vitals",
    ),
    "recorded_at": MessageLookupByLibrary.simpleMessage("Recorded At"),
    "recorded_label": MessageLookupByLibrary.simpleMessage("Recorded"),
    "recyclingServices": MessageLookupByLibrary.simpleMessage(
      "Recycling Services",
    ),
    "redeem_label": MessageLookupByLibrary.simpleMessage("Redeem"),
    "referral_code_copied": MessageLookupByLibrary.simpleMessage(
      "Referral code copied!",
    ),
    "referral_code_label": MessageLookupByLibrary.simpleMessage(
      "YOUR REFERRAL CODE",
    ),
    "region": MessageLookupByLibrary.simpleMessage("Region"),
    "register": MessageLookupByLibrary.simpleMessage("Register"),
    "registerAccount": MessageLookupByLibrary.simpleMessage("Register Account"),
    "registerAsOffice": MessageLookupByLibrary.simpleMessage(
      "Real Estate Company",
    ),
    "registerAsUser": MessageLookupByLibrary.simpleMessage("User"),
    "register_account": MessageLookupByLibrary.simpleMessage(
      "Register Account",
    ),
    "register_complete_later_hint": MessageLookupByLibrary.simpleMessage(
      "You can complete this later from Settings → Personal info.",
    ),
    "register_location_payment_subtitle": MessageLookupByLibrary.simpleMessage(
      "Help us reach you for home visits and save your preferred payment method.",
    ),
    "register_location_payment_title": MessageLookupByLibrary.simpleMessage(
      "Address & payment",
    ),
    "registrationByPhoneNumber": MessageLookupByLibrary.simpleMessage(
      "Registration by phone number",
    ),
    "rejected": MessageLookupByLibrary.simpleMessage("Rejected"),
    "relationship_aunt": MessageLookupByLibrary.simpleMessage("Aunt"),
    "relationship_brother": MessageLookupByLibrary.simpleMessage("Brother"),
    "relationship_child": MessageLookupByLibrary.simpleMessage("Child"),
    "relationship_cousin": MessageLookupByLibrary.simpleMessage("Cousin"),
    "relationship_daughter": MessageLookupByLibrary.simpleMessage("Daughter"),
    "relationship_father": MessageLookupByLibrary.simpleMessage("Father"),
    "relationship_grandchild": MessageLookupByLibrary.simpleMessage(
      "Grandchild",
    ),
    "relationship_granddaughter": MessageLookupByLibrary.simpleMessage(
      "Granddaughter",
    ),
    "relationship_grandfather": MessageLookupByLibrary.simpleMessage(
      "Grandfather",
    ),
    "relationship_grandmother": MessageLookupByLibrary.simpleMessage(
      "Grandmother",
    ),
    "relationship_grandparent": MessageLookupByLibrary.simpleMessage(
      "Grandparent",
    ),
    "relationship_grandson": MessageLookupByLibrary.simpleMessage("Grandson"),
    "relationship_husband": MessageLookupByLibrary.simpleMessage("Husband"),
    "relationship_label": MessageLookupByLibrary.simpleMessage("Relationship"),
    "relationship_mother": MessageLookupByLibrary.simpleMessage("Mother"),
    "relationship_nephew": MessageLookupByLibrary.simpleMessage("Nephew"),
    "relationship_niece": MessageLookupByLibrary.simpleMessage("Niece"),
    "relationship_parent": MessageLookupByLibrary.simpleMessage("Parent"),
    "relationship_sibling": MessageLookupByLibrary.simpleMessage("Sibling"),
    "relationship_sister": MessageLookupByLibrary.simpleMessage("Sister"),
    "relationship_son": MessageLookupByLibrary.simpleMessage("Son"),
    "relationship_spouse": MessageLookupByLibrary.simpleMessage("Spouse"),
    "relationship_uncle": MessageLookupByLibrary.simpleMessage("Uncle"),
    "relationship_wife": MessageLookupByLibrary.simpleMessage("Wife"),
    "remaining_label": MessageLookupByLibrary.simpleMessage("Remaining"),
    "remaining_visits_label": MessageLookupByLibrary.simpleMessage(
      "Remaining Visits",
    ),
    "rememberMe": MessageLookupByLibrary.simpleMessage("Remember Me"),
    "remember_me": MessageLookupByLibrary.simpleMessage("Remember Me"),
    "remember_password_q": MessageLookupByLibrary.simpleMessage(
      "Remember your password? ",
    ),
    "remove": MessageLookupByLibrary.simpleMessage("Remove"),
    "remove_member": MessageLookupByLibrary.simpleMessage("Remove Member"),
    "remove_member_confirm": m20,
    "rent": MessageLookupByLibrary.simpleMessage("Rent"),
    "rentalPrice": MessageLookupByLibrary.simpleMessage("Rental price"),
    "report_description": MessageLookupByLibrary.simpleMessage(
      "Document your findings and treatment plan",
    ),
    "report_processed_success": MessageLookupByLibrary.simpleMessage(
      "Your patient visit report has been submitted and processed successfully.",
    ),
    "report_submitted_success": MessageLookupByLibrary.simpleMessage(
      "Report submitted successfully",
    ),
    "request": MessageLookupByLibrary.simpleMessage("request"),
    "requestSchedule": MessageLookupByLibrary.simpleMessage("Request Schedule"),
    "request_details": MessageLookupByLibrary.simpleMessage("Request Details"),
    "request_export": MessageLookupByLibrary.simpleMessage(
      "Request Data Export",
    ),
    "request_id_label": MessageLookupByLibrary.simpleMessage("Request ID"),
    "request_lab_test": MessageLookupByLibrary.simpleMessage(
      "Request Lab Test",
    ),
    "request_payout": MessageLookupByLibrary.simpleMessage("Request Payout"),
    "request_radiology": MessageLookupByLibrary.simpleMessage(
      "Request Radiology",
    ),
    "request_submitted_desc": MessageLookupByLibrary.simpleMessage(
      "Your medical request has been submitted and is being processed by our team.",
    ),
    "request_submitted_successfully": MessageLookupByLibrary.simpleMessage(
      "Request Submitted Successfully",
    ),
    "request_visit": MessageLookupByLibrary.simpleMessage("Request Visit"),
    "requested_amount": MessageLookupByLibrary.simpleMessage(
      "Requested Amount",
    ),
    "requested_status": MessageLookupByLibrary.simpleMessage("Requested"),
    "requests": MessageLookupByLibrary.simpleMessage("Requests"),
    "required_field": MessageLookupByLibrary.simpleMessage("Required"),
    "resend": MessageLookupByLibrary.simpleMessage("Resend?"),
    "resendOtp": MessageLookupByLibrary.simpleMessage("Resend OTP"),
    "resend_code_prefix": MessageLookupByLibrary.simpleMessage(
      "Resend code in ",
    ),
    "reset_password": MessageLookupByLibrary.simpleMessage("Reset Password"),
    "respiratory_rate": MessageLookupByLibrary.simpleMessage(
      "Respiratory Rate",
    ),
    "rest_recommendation_label": MessageLookupByLibrary.simpleMessage(
      "Rest Tip",
    ),
    "restrooms": MessageLookupByLibrary.simpleMessage("Restrooms"),
    "retake_label": MessageLookupByLibrary.simpleMessage("Retake"),
    "retry": MessageLookupByLibrary.simpleMessage("Retry"),
    "return_home": MessageLookupByLibrary.simpleMessage("Return Home"),
    "return_to_execution": MessageLookupByLibrary.simpleMessage(
      "Return to Execution",
    ),
    "return_to_execution_button": MessageLookupByLibrary.simpleMessage(
      "Return to Execution",
    ),
    "review_booking": MessageLookupByLibrary.simpleMessage("Review Booking"),
    "review_submitted": MessageLookupByLibrary.simpleMessage(
      "Review submitted successfully",
    ),
    "reviews_count": m21,
    "role": MessageLookupByLibrary.simpleMessage("Role"),
    "rooftopDeck": MessageLookupByLibrary.simpleMessage("Rooftop Deck"),
    "route_label": MessageLookupByLibrary.simpleMessage("Route"),
    "route_optimize_not_available": MessageLookupByLibrary.simpleMessage(
      "Route optimization isn\'t available yet",
    ),
    "route_progress_label": MessageLookupByLibrary.simpleMessage(
      "Route Progress",
    ),
    "routes_title": MessageLookupByLibrary.simpleMessage("Today\'s Route"),
    "routine_label": MessageLookupByLibrary.simpleMessage("Routine"),
    "safety_concern": MessageLookupByLibrary.simpleMessage("Safety concern"),
    "saled": MessageLookupByLibrary.simpleMessage("Saled"),
    "sat_short": MessageLookupByLibrary.simpleMessage("SAT"),
    "saunaSteamRoom": MessageLookupByLibrary.simpleMessage("Sauna/Steam Room"),
    "save_allergy_button": MessageLookupByLibrary.simpleMessage("Save Allergy"),
    "save_as_draft": MessageLookupByLibrary.simpleMessage("Save as Draft"),
    "save_changes": MessageLookupByLibrary.simpleMessage("Save Changes"),
    "save_changes_button": MessageLookupByLibrary.simpleMessage("Save Changes"),
    "save_draft": MessageLookupByLibrary.simpleMessage("Save Draft"),
    "save_label": MessageLookupByLibrary.simpleMessage("Save"),
    "save_location_btn": MessageLookupByLibrary.simpleMessage("Save Location"),
    "save_member": MessageLookupByLibrary.simpleMessage("Save Member"),
    "save_slot": MessageLookupByLibrary.simpleMessage("Save Slot"),
    "save_vitals": MessageLookupByLibrary.simpleMessage("Save Vitals"),
    "saved_locations": MessageLookupByLibrary.simpleMessage("Saved Locations"),
    "scan_id_required": MessageLookupByLibrary.simpleMessage(
      "Please scan the patient\'s ID before continuing",
    ),
    "scan_id_with_camera": MessageLookupByLibrary.simpleMessage(
      "Scan with Camera",
    ),
    "scan_meds_label": MessageLookupByLibrary.simpleMessage("Scan Meds"),
    "scan_patient_id": MessageLookupByLibrary.simpleMessage("Scan Patient ID"),
    "schedule": MessageLookupByLibrary.simpleMessage("Schedule"),
    "schedule_home_visit_button": MessageLookupByLibrary.simpleMessage(
      "Save Visit Details",
    ),
    "schedule_home_visit_subtitle": MessageLookupByLibrary.simpleMessage(
      "Enter the details below to schedule a new visit for the patient.",
    ),
    "schedule_home_visit_title": MessageLookupByLibrary.simpleMessage(
      "Schedule a Home Visit",
    ),
    "schedule_label": MessageLookupByLibrary.simpleMessage("Schedule"),
    "schedule_new_absence": MessageLookupByLibrary.simpleMessage(
      "Schedule New Absence",
    ),
    "schedule_order": MessageLookupByLibrary.simpleMessage("Schedule Order"),
    "schedule_visit": MessageLookupByLibrary.simpleMessage("Schedule Visit"),
    "scheduled_break_label": MessageLookupByLibrary.simpleMessage(
      "Scheduled Break",
    ),
    "scheduled_breaks": MessageLookupByLibrary.simpleMessage(
      "Scheduled Breaks",
    ),
    "scheduled_caps": MessageLookupByLibrary.simpleMessage("SCHEDULED"),
    "scheduled_for": MessageLookupByLibrary.simpleMessage("Scheduled For"),
    "scheduled_for_label": MessageLookupByLibrary.simpleMessage(
      "Scheduled For",
    ),
    "scheduled_label": MessageLookupByLibrary.simpleMessage("Scheduled"),
    "scheduled_prefix": MessageLookupByLibrary.simpleMessage("Scheduled"),
    "scheduled_status_label": MessageLookupByLibrary.simpleMessage("Scheduled"),
    "scribing_live": MessageLookupByLibrary.simpleMessage("Scribing Live..."),
    "scrollForMore": MessageLookupByLibrary.simpleMessage("Scroll for more"),
    "search": MessageLookupByLibrary.simpleMessage("Search"),
    "searchFor": MessageLookupByLibrary.simpleMessage("Search for..."),
    "searchNow": MessageLookupByLibrary.simpleMessage("Search now"),
    "search_location": MessageLookupByLibrary.simpleMessage("Search"),
    "search_patient_case_hint": MessageLookupByLibrary.simpleMessage(
      "Search Patient Name, ID, or Case...",
    ),
    "search_patients_hint": MessageLookupByLibrary.simpleMessage(
      "Search patients...",
    ),
    "search_records_label": MessageLookupByLibrary.simpleMessage(
      "Search & Records",
    ),
    "second_step": MessageLookupByLibrary.simpleMessage("Second Step"),
    "seconds": MessageLookupByLibrary.simpleMessage("seconds"),
    "secure_encrypted": MessageLookupByLibrary.simpleMessage(
      "SECURE & ENCRYPTED",
    ),
    "secure_encrypted_badge": MessageLookupByLibrary.simpleMessage(
      "SECURE & ENCRYPTED",
    ),
    "secure_pay_badge": MessageLookupByLibrary.simpleMessage("SECURE PAY"),
    "secure_payment": MessageLookupByLibrary.simpleMessage("Secure Payment"),
    "security": MessageLookupByLibrary.simpleMessage("SECURITY"),
    "security24_7": MessageLookupByLibrary.simpleMessage("24/7 Security"),
    "securityServices": MessageLookupByLibrary.simpleMessage(
      "Security Services",
    ),
    "securitySystem": MessageLookupByLibrary.simpleMessage("Security System"),
    "security_biometrics_label": MessageLookupByLibrary.simpleMessage(
      "Security & Biometrics",
    ),
    "security_checklist_title": MessageLookupByLibrary.simpleMessage(
      "SECURITY CHECKLIST",
    ),
    "see_all": MessageLookupByLibrary.simpleMessage("See all"),
    "see_all_label": MessageLookupByLibrary.simpleMessage("See all"),
    "see_details": MessageLookupByLibrary.simpleMessage("See Details"),
    "selectAdType": MessageLookupByLibrary.simpleMessage("Select Ad Type"),
    "selectArea": MessageLookupByLibrary.simpleMessage("Select area"),
    "selectDate": MessageLookupByLibrary.simpleMessage("Select Date"),
    "selectDetailsAccurately": MessageLookupByLibrary.simpleMessage(
      "Select the area, purpose, type, and category accurately",
    ),
    "selectGender": MessageLookupByLibrary.simpleMessage("Select Gender"),
    "selectRole": MessageLookupByLibrary.simpleMessage("Select Role"),
    "selectTheTypeOfAdYouWantToAdd": MessageLookupByLibrary.simpleMessage(
      "Select the type of ad you want to add",
    ),
    "selectType": MessageLookupByLibrary.simpleMessage("Select Type"),
    "select_allergy_type": MessageLookupByLibrary.simpleMessage(
      "Select Allergy Type",
    ),
    "select_anatomical_region": MessageLookupByLibrary.simpleMessage(
      "Select Anatomical Region",
    ),
    "select_blood_type": MessageLookupByLibrary.simpleMessage(
      "Please select blood type",
    ),
    "select_cancel_reason": MessageLookupByLibrary.simpleMessage(
      "Select a reason for cancellation",
    ),
    "select_cancellation_reason": MessageLookupByLibrary.simpleMessage(
      "Select a reason for cancellation",
    ),
    "select_category": MessageLookupByLibrary.simpleMessage("Select Category"),
    "select_date": MessageLookupByLibrary.simpleMessage(
      "Please select your date of birth",
    ),
    "select_department_hint": MessageLookupByLibrary.simpleMessage(
      "Select Department",
    ),
    "select_dob": MessageLookupByLibrary.simpleMessage(
      "Please select date of birth",
    ),
    "select_doctor_subtitle": MessageLookupByLibrary.simpleMessage(
      "Choose from your booked doctors",
    ),
    "select_doctor_title": MessageLookupByLibrary.simpleMessage(
      "Select Doctor",
    ),
    "select_document_file": MessageLookupByLibrary.simpleMessage(
      "Select Document File",
    ),
    "select_fluid_type": MessageLookupByLibrary.simpleMessage(
      "Please select a fluid type",
    ),
    "select_hint": MessageLookupByLibrary.simpleMessage("Select"),
    "select_journal_subtitle": MessageLookupByLibrary.simpleMessage(
      "Search and manage patient journals, policies, and departmental records across clinical sites.",
    ),
    "select_journal_title": MessageLookupByLibrary.simpleMessage(
      "Select Journal",
    ),
    "select_lab_tests": MessageLookupByLibrary.simpleMessage(
      "Select Laboratory Tests",
    ),
    "select_location": MessageLookupByLibrary.simpleMessage("Select Location"),
    "select_payment_method": MessageLookupByLibrary.simpleMessage(
      "Select Payment Method",
    ),
    "select_payout_method_caps": MessageLookupByLibrary.simpleMessage(
      "SELECT PAYOUT METHOD",
    ),
    "select_reason": MessageLookupByLibrary.simpleMessage("Select a reason"),
    "select_relationship": MessageLookupByLibrary.simpleMessage(
      "Please select relationship",
    ),
    "select_scan_type": MessageLookupByLibrary.simpleMessage(
      "SELECT SCAN TYPE",
    ),
    "select_service_first": MessageLookupByLibrary.simpleMessage(
      "Please select a service first",
    ),
    "select_site_hint": MessageLookupByLibrary.simpleMessage("Select Site"),
    "select_specific_area": MessageLookupByLibrary.simpleMessage(
      "SELECT SPECIFIC AREA",
    ),
    "selectedLocation": MessageLookupByLibrary.simpleMessage(
      "Selected Location",
    ),
    "selected_address_label": MessageLookupByLibrary.simpleMessage(
      "Selected Address",
    ),
    "selected_tests": MessageLookupByLibrary.simpleMessage("Selected Tests:"),
    "sell": MessageLookupByLibrary.simpleMessage("Sell"),
    "seller_phone": MessageLookupByLibrary.simpleMessage("Seller Phone"),
    "send": MessageLookupByLibrary.simpleMessage("Send"),
    "send_reset_link": MessageLookupByLibrary.simpleMessage("Send Reset Link"),
    "sent_to_wallet": MessageLookupByLibrary.simpleMessage("Sent to Wallet"),
    "sent_to_wallet_label": MessageLookupByLibrary.simpleMessage(
      "Sent to Wallet",
    ),
    "serviceFee": MessageLookupByLibrary.simpleMessage("Service Fee"),
    "service_advantages": MessageLookupByLibrary.simpleMessage(
      "Service Advantages",
    ),
    "service_default": MessageLookupByLibrary.simpleMessage("Service"),
    "service_delivery_desc": MessageLookupByLibrary.simpleMessage(
      "To manage your registration and provide the core features of our platform.",
    ),
    "service_delivery_title": MessageLookupByLibrary.simpleMessage(
      "Service Delivery",
    ),
    "service_description": MessageLookupByLibrary.simpleMessage(
      "With Cark, you no longer need to worry about tires! We offer high-quality tire replacement, wheel alignment, and wheel alignment services, delivered quickly and efficiently, whether at the center or at your location. You can choose from the best brands, and our technical teams guarantee safe installation and optimal performance for your vehicle, so you can drive with peace of mind.",
    ),
    "service_details": MessageLookupByLibrary.simpleMessage("Service Details"),
    "service_details_assessment": MessageLookupByLibrary.simpleMessage(
      "Service details and assessment",
    ),
    "service_features": MessageLookupByLibrary.simpleMessage(
      "Service Features",
    ),
    "service_fee": MessageLookupByLibrary.simpleMessage("Service Fee"),
    "service_info": MessageLookupByLibrary.simpleMessage("Service Information"),
    "service_label": MessageLookupByLibrary.simpleMessage("Service"),
    "service_performance_trend": MessageLookupByLibrary.simpleMessage(
      "Service Performance Trend",
    ),
    "service_price": MessageLookupByLibrary.simpleMessage("Service Price"),
    "service_requested_label": MessageLookupByLibrary.simpleMessage(
      "Service Requested",
    ),
    "service_review": MessageLookupByLibrary.simpleMessage("Service Review"),
    "service_type_label": MessageLookupByLibrary.simpleMessage("Service Type"),
    "services": MessageLookupByLibrary.simpleMessage("Services"),
    "set_as_primary": MessageLookupByLibrary.simpleMessage("Set as primary"),
    "set_as_primary_loc": MessageLookupByLibrary.simpleMessage(
      "Set as primary location",
    ),
    "settings": MessageLookupByLibrary.simpleMessage("Settings"),
    "severity_label": MessageLookupByLibrary.simpleMessage("Severity: "),
    "severity_title": MessageLookupByLibrary.simpleMessage("Severity"),
    "sewageSystem": MessageLookupByLibrary.simpleMessage("Sewage System"),
    "share": MessageLookupByLibrary.simpleMessage("Share"),
    "shareLink": m22,
    "share_love": MessageLookupByLibrary.simpleMessage(
      "Share the love, get rewards",
    ),
    "share_medical_info_label": MessageLookupByLibrary.simpleMessage(
      "Share medical information",
    ),
    "sharedGym": MessageLookupByLibrary.simpleMessage("Shared Gym"),
    "sharedPool": MessageLookupByLibrary.simpleMessage("Shared Pool"),
    "shift_hours_label": MessageLookupByLibrary.simpleMessage("Shift Hours"),
    "shift_label": MessageLookupByLibrary.simpleMessage("Shift"),
    "show_profile_in_discovery": MessageLookupByLibrary.simpleMessage(
      "Show your profile in discovery results",
    ),
    "signUpWithApple": MessageLookupByLibrary.simpleMessage(
      "Sign up with Apple",
    ),
    "signUpWithGoogle": MessageLookupByLibrary.simpleMessage(
      "Sign up with Google",
    ),
    "sign_and_submit": MessageLookupByLibrary.simpleMessage("Sign and Submit"),
    "sign_confirm_desc": MessageLookupByLibrary.simpleMessage(
      "By signing, you confirm that the documented care reflects the visit provided.",
    ),
    "sign_here_hint": MessageLookupByLibrary.simpleMessage(
      "Sign here with your finger",
    ),
    "sign_in_desc": MessageLookupByLibrary.simpleMessage(
      "Please sign in to access your healthcare\ndashboard.",
    ),
    "sign_out": MessageLookupByLibrary.simpleMessage("Sign Out"),
    "sign_up": MessageLookupByLibrary.simpleMessage("Sign Up"),
    "sign_up_apple": MessageLookupByLibrary.simpleMessage("Sign Up with Apple"),
    "sign_up_google": MessageLookupByLibrary.simpleMessage(
      "Sign Up with Google",
    ),
    "signature_is_required": MessageLookupByLibrary.simpleMessage(
      "Signature is required",
    ),
    "signed_on": m23,
    "skip": MessageLookupByLibrary.simpleMessage("Skip"),
    "slots_added_success": MessageLookupByLibrary.simpleMessage(
      "Slots added successfully",
    ),
    "slots_count_caps": m24,
    "slots_label_caps": MessageLookupByLibrary.simpleMessage("SLOTS"),
    "smartHomeFeatures": MessageLookupByLibrary.simpleMessage(
      "Smart Home Features",
    ),
    "snapchat": MessageLookupByLibrary.simpleMessage("Snapchat"),
    "soap_note_draft": MessageLookupByLibrary.simpleMessage("SOAP Note Draft"),
    "socialMediaLinks": MessageLookupByLibrary.simpleMessage(
      "Social Media Links",
    ),
    "solarPower": MessageLookupByLibrary.simpleMessage("Solar Power"),
    "sold": MessageLookupByLibrary.simpleMessage("Sold"),
    "something_went_wrong_label": MessageLookupByLibrary.simpleMessage(
      "Something Went Wrong",
    ),
    "spare_parts": MessageLookupByLibrary.simpleMessage("Spare Parts"),
    "special_notes_hint": MessageLookupByLibrary.simpleMessage(
      "Any special notes or instructions?",
    ),
    "specialization_label": MessageLookupByLibrary.simpleMessage(
      "Specialization",
    ),
    "specializations_label": MessageLookupByLibrary.simpleMessage(
      "Specializations",
    ),
    "specialties_label": MessageLookupByLibrary.simpleMessage("Specialties"),
    "specific_tasks_caps": MessageLookupByLibrary.simpleMessage(
      "SPECIFIC TASKS",
    ),
    "spo2_hint": MessageLookupByLibrary.simpleMessage("e.g. 98"),
    "spo2_label": MessageLookupByLibrary.simpleMessage("SpO2"),
    "staff_label": MessageLookupByLibrary.simpleMessage("Staff"),
    "standard_hours_label": MessageLookupByLibrary.simpleMessage(
      "Standard Hours",
    ),
    "standard_working_hours": MessageLookupByLibrary.simpleMessage(
      "Standard Working Hours",
    ),
    "start_assessment": MessageLookupByLibrary.simpleMessage(
      "START ASSESSMENT",
    ),
    "start_assessment_button": MessageLookupByLibrary.simpleMessage(
      "START ASSESSMENT",
    ),
    "start_chat_doctor": MessageLookupByLibrary.simpleMessage(
      "Start Chat with Doctor",
    ),
    "start_date": MessageLookupByLibrary.simpleMessage("Start Date"),
    "start_label_caps": MessageLookupByLibrary.simpleMessage("START"),
    "start_report": MessageLookupByLibrary.simpleMessage("Start Report"),
    "start_time": MessageLookupByLibrary.simpleMessage("Start Time"),
    "start_treatment": MessageLookupByLibrary.simpleMessage("Start Treatment"),
    "start_treatment_button": MessageLookupByLibrary.simpleMessage(
      "Start Treatment",
    ),
    "start_visit": MessageLookupByLibrary.simpleMessage("Start Visit"),
    "start_visit_button": MessageLookupByLibrary.simpleMessage("Start Visit"),
    "start_visit_label": MessageLookupByLibrary.simpleMessage("Start Visit"),
    "stat_label": MessageLookupByLibrary.simpleMessage("STAT"),
    "stat_not_available": MessageLookupByLibrary.simpleMessage(
      "Not yet available",
    ),
    "status": MessageLookupByLibrary.simpleMessage("Status"),
    "status_label": MessageLookupByLibrary.simpleMessage("Status"),
    "status_label_caps": MessageLookupByLibrary.simpleMessage("STATUS"),
    "status_updates_automatically": MessageLookupByLibrary.simpleMessage(
      "This step updates automatically and can\'t be changed manually.",
    ),
    "stc_pay": MessageLookupByLibrary.simpleMessage("STC Pay"),
    "step1": MessageLookupByLibrary.simpleMessage("Step 1 - Complete Booking"),
    "step2": MessageLookupByLibrary.simpleMessage("Step 2 - Select Location"),
    "step3": MessageLookupByLibrary.simpleMessage(
      "Step 3 - Review Information",
    ),
    "storageSpace": MessageLookupByLibrary.simpleMessage("Storage Space"),
    "store": MessageLookupByLibrary.simpleMessage("Store"),
    "street": MessageLookupByLibrary.simpleMessage("Street"),
    "street_name": MessageLookupByLibrary.simpleMessage("Street Name"),
    "sub_total": MessageLookupByLibrary.simpleMessage("Subtotal"),
    "subjective_caps": MessageLookupByLibrary.simpleMessage("SUBJECTIVE"),
    "submit": MessageLookupByLibrary.simpleMessage("Submit"),
    "submitReview": MessageLookupByLibrary.simpleMessage("Submit Review"),
    "submit_documentation": MessageLookupByLibrary.simpleMessage(
      "Submit Documentation",
    ),
    "submit_feedback": MessageLookupByLibrary.simpleMessage("Submit Feedback"),
    "submit_iv_report": MessageLookupByLibrary.simpleMessage(
      "Submit IV Report",
    ),
    "submit_order": MessageLookupByLibrary.simpleMessage("Submit Order"),
    "submit_report": MessageLookupByLibrary.simpleMessage(
      "Submit Clinical Report",
    ),
    "submit_request": MessageLookupByLibrary.simpleMessage("Submit Request"),
    "submit_review": MessageLookupByLibrary.simpleMessage("Submit Review"),
    "submitting_verification": MessageLookupByLibrary.simpleMessage(
      "Submitting...",
    ),
    "substitute_coverage_note": MessageLookupByLibrary.simpleMessage(
      "Substitute will receive all non-critical dispatch requests during your scheduled absences.",
    ),
    "subtotal": MessageLookupByLibrary.simpleMessage("Sub Total"),
    "success": MessageLookupByLibrary.simpleMessage("Success"),
    "suggestions_label": MessageLookupByLibrary.simpleMessage("SUGGESTIONS"),
    "sun_short": MessageLookupByLibrary.simpleMessage("SUN"),
    "support": MessageLookupByLibrary.simpleMessage("Technical Support"),
    "support_description": MessageLookupByLibrary.simpleMessage(
      "Available 24 / 7 to assist you with any question",
    ),
    "support_legal": MessageLookupByLibrary.simpleMessage("SUPPORT & LEGAL"),
    "support_team_subtitle": MessageLookupByLibrary.simpleMessage(
      "Our team is ready to help you",
    ),
    "support_team_title": MessageLookupByLibrary.simpleMessage("Support Team"),
    "swimmingPool": MessageLookupByLibrary.simpleMessage("Swimming Pool"),
    "systolic": MessageLookupByLibrary.simpleMessage("Systolic"),
    "systolic_label": MessageLookupByLibrary.simpleMessage("Systolic"),
    "take_photo": MessageLookupByLibrary.simpleMessage("Take Photo"),
    "tap_for_directions": MessageLookupByLibrary.simpleMessage(
      "Tap for directions",
    ),
    "tap_to_scan_id": MessageLookupByLibrary.simpleMessage("Tap to scan ID"),
    "task_adherence": MessageLookupByLibrary.simpleMessage("Task Adherence"),
    "tasks_label": MessageLookupByLibrary.simpleMessage("Tasks"),
    "tax_included_label": MessageLookupByLibrary.simpleMessage("Tax included"),
    "technical_support": MessageLookupByLibrary.simpleMessage(
      "Technical Support",
    ),
    "technician_services": MessageLookupByLibrary.simpleMessage(
      "Technician Services",
    ),
    "telehealth_consent_content": MessageLookupByLibrary.simpleMessage(
      "By using our telehealth services, you acknowledge the limitations of remote consultation and consent to receive care via electronic communication channels.",
    ),
    "telehealth_consent_title": MessageLookupByLibrary.simpleMessage(
      "Telehealth Consent",
    ),
    "tell_us_more": MessageLookupByLibrary.simpleMessage("Tell us more..."),
    "temp_bp": MessageLookupByLibrary.simpleMessage(
      "Temperature & Blood Pressure",
    ),
    "temp_celsius_label": MessageLookupByLibrary.simpleMessage("Temp (°C)"),
    "temp_hint": MessageLookupByLibrary.simpleMessage("e.g. 37.5"),
    "temp_short": MessageLookupByLibrary.simpleMessage("TEMP"),
    "temperature": MessageLookupByLibrary.simpleMessage("Temperature"),
    "temperature_label": MessageLookupByLibrary.simpleMessage("Temperature"),
    "tennisBasketballCourt": MessageLookupByLibrary.simpleMessage(
      "Tennis/Basketball Court",
    ),
    "termsOfAddition": MessageLookupByLibrary.simpleMessage(
      "Terms of addition",
    ),
    "terms_and_conditions": MessageLookupByLibrary.simpleMessage(
      "Terms and Conditions",
    ),
    "terms_apply": MessageLookupByLibrary.simpleMessage(
      "Terms and conditions apply. Rewards are credited after your friend\'s first successful transaction of \$50 or more.",
    ),
    "terms_conditions": MessageLookupByLibrary.simpleMessage(
      "Terms and Conditions",
    ),
    "terms_of_service": MessageLookupByLibrary.simpleMessage(
      "Terms of Service",
    ),
    "terms_of_use": MessageLookupByLibrary.simpleMessage("Terms of Use"),
    "thank_you": MessageLookupByLibrary.simpleMessage(
      "Thank you for your time",
    ),
    "thanks_for_time": MessageLookupByLibrary.simpleMessage(
      "Thank you for your time",
    ),
    "third_step": MessageLookupByLibrary.simpleMessage("Third Step"),
    "thu_short": MessageLookupByLibrary.simpleMessage("THU"),
    "tiktok": MessageLookupByLibrary.simpleMessage("TikTok"),
    "timeAgo": m25,
    "timeAgoDay": m26,
    "timeAgoHour": m27,
    "timeAgoMinute": m28,
    "time_future": MessageLookupByLibrary.simpleMessage(
      "Selected time must be in the future",
    ),
    "time_label": MessageLookupByLibrary.simpleMessage("Time"),
    "time_off": MessageLookupByLibrary.simpleMessage("Time Off"),
    "tires_and_wheels": MessageLookupByLibrary.simpleMessage(
      "Tires and wheels",
    ),
    "tires_wheels": MessageLookupByLibrary.simpleMessage("Tires & Wheels"),
    "title_required": MessageLookupByLibrary.simpleMessage("Title is required"),
    "today_goal_caps": MessageLookupByLibrary.simpleMessage("TODAY\'S GOAL"),
    "today_label": MessageLookupByLibrary.simpleMessage("Today"),
    "today_tab": MessageLookupByLibrary.simpleMessage("Today"),
    "todays_schedule_label": MessageLookupByLibrary.simpleMessage(
      "Today\'s Schedule",
    ),
    "todays_tasks_label": MessageLookupByLibrary.simpleMessage(
      "Today\'s Tasks",
    ),
    "total": MessageLookupByLibrary.simpleMessage("Total"),
    "totalCost": MessageLookupByLibrary.simpleMessage("Total Cost"),
    "totalVat": MessageLookupByLibrary.simpleMessage("Total (VAT)"),
    "total_amount_label": MessageLookupByLibrary.simpleMessage("Total Amount"),
    "total_caps": MessageLookupByLibrary.simpleMessage("TOTAL"),
    "total_cost": MessageLookupByLibrary.simpleMessage("Total Cost"),
    "total_distance_label": MessageLookupByLibrary.simpleMessage(
      "Total Distance",
    ),
    "total_earnings_label": MessageLookupByLibrary.simpleMessage(
      "Total Earnings",
    ),
    "total_earnings_mtd": MessageLookupByLibrary.simpleMessage(
      "Total Earnings (MTD)",
    ),
    "total_service_cost": MessageLookupByLibrary.simpleMessage(
      "Total Service Cost",
    ),
    "total_service_cost_with_vat": MessageLookupByLibrary.simpleMessage(
      "Total Service Cost (with VAT)",
    ),
    "total_suffix": MessageLookupByLibrary.simpleMessage("Total"),
    "total_visits_label": MessageLookupByLibrary.simpleMessage("Total Visits"),
    "track_order": MessageLookupByLibrary.simpleMessage("Track Order"),
    "tracking_active_label": MessageLookupByLibrary.simpleMessage(
      "Tracking Active",
    ),
    "tracking_inactive_label": MessageLookupByLibrary.simpleMessage(
      "Tracking Inactive",
    ),
    "trade": MessageLookupByLibrary.simpleMessage("Trade"),
    "trashCollection": MessageLookupByLibrary.simpleMessage("Trash Collection"),
    "treating_label": MessageLookupByLibrary.simpleMessage("Treating"),
    "treating_step": MessageLookupByLibrary.simpleMessage("Treating"),
    "treatment_completed": MessageLookupByLibrary.simpleMessage(
      "Treatment completed successfully",
    ),
    "treatment_given": MessageLookupByLibrary.simpleMessage("Treatment Given"),
    "treatment_given_hint": MessageLookupByLibrary.simpleMessage(
      "Treatment Given",
    ),
    "treatment_in_progress": MessageLookupByLibrary.simpleMessage(
      "Treatment in progress",
    ),
    "treatment_started": MessageLookupByLibrary.simpleMessage(
      "Treatment started",
    ),
    "treatment_started_msg": MessageLookupByLibrary.simpleMessage(
      "Treatment started",
    ),
    "tue_short": MessageLookupByLibrary.simpleMessage("TUE"),
    "twitter": MessageLookupByLibrary.simpleMessage("Twitter"),
    "type_clinical_findings": MessageLookupByLibrary.simpleMessage(
      "Type clinical findings here...",
    ),
    "type_message": MessageLookupByLibrary.simpleMessage("Type a message..."),
    "un_known": MessageLookupByLibrary.simpleMessage("Unknown"),
    "unable_proceed_desc": MessageLookupByLibrary.simpleMessage(
      "If you are unable to proceed with this visit, please select a reason below.",
    ),
    "unavailable_label": MessageLookupByLibrary.simpleMessage("Unavailable"),
    "unified_health_feed": MessageLookupByLibrary.simpleMessage(
      "Unified Health Feed",
    ),
    "unit_label": MessageLookupByLibrary.simpleMessage("Unit"),
    "unknown_allergy": MessageLookupByLibrary.simpleMessage("Unknown Allergy"),
    "unknown_doctor": MessageLookupByLibrary.simpleMessage("Unknown Doctor"),
    "unpaid": MessageLookupByLibrary.simpleMessage("Unpaid"),
    "unpaid_status": MessageLookupByLibrary.simpleMessage("UNPAID"),
    "unread_only": MessageLookupByLibrary.simpleMessage("Unread Only"),
    "unverified_label": MessageLookupByLibrary.simpleMessage("Unverified"),
    "upcoming": MessageLookupByLibrary.simpleMessage("Upcoming"),
    "upcoming_label": MessageLookupByLibrary.simpleMessage("Upcoming"),
    "upcoming_tab": MessageLookupByLibrary.simpleMessage("Upcoming"),
    "upcoming_visits": MessageLookupByLibrary.simpleMessage("Upcoming Visits"),
    "update": MessageLookupByLibrary.simpleMessage("Update"),
    "updateAd": MessageLookupByLibrary.simpleMessage("Update Ad"),
    "update_availability": MessageLookupByLibrary.simpleMessage(
      "Update Availability",
    ),
    "update_clinical_record_for": MessageLookupByLibrary.simpleMessage(
      "Update clinical record for:",
    ),
    "update_details": MessageLookupByLibrary.simpleMessage("Update Details"),
    "update_password_button": MessageLookupByLibrary.simpleMessage(
      "Update Password",
    ),
    "updates": MessageLookupByLibrary.simpleMessage("Updates"),
    "upload": MessageLookupByLibrary.simpleMessage("Upload"),
    "upload_failed_caps": MessageLookupByLibrary.simpleMessage(
      "FAILED - TAP TO RETRY",
    ),
    "upload_id_document": MessageLookupByLibrary.simpleMessage(
      "Upload ID Document",
    ),
    "upload_medical_file": MessageLookupByLibrary.simpleMessage(
      "Upload Medical File",
    ),
    "upload_new_document": MessageLookupByLibrary.simpleMessage(
      "Upload New Document",
    ),
    "upload_new_report": MessageLookupByLibrary.simpleMessage(
      "Upload New Report",
    ),
    "upload_symptom_photo": MessageLookupByLibrary.simpleMessage(
      "Upload Symptom Photo",
    ),
    "uploaded_at_label": m29,
    "uploading_label": MessageLookupByLibrary.simpleMessage("Uploading..."),
    "urgent_alerts_caps": MessageLookupByLibrary.simpleMessage("URGENT ALERTS"),
    "urgent_alerts_label": MessageLookupByLibrary.simpleMessage(
      "Urgent Alerts",
    ),
    "urgent_label": MessageLookupByLibrary.simpleMessage("Urgent"),
    "urgent_tab": MessageLookupByLibrary.simpleMessage("Urgent"),
    "urgent_visit_label": MessageLookupByLibrary.simpleMessage("Urgent Visit"),
    "urgent_visits": MessageLookupByLibrary.simpleMessage("Urgent Visits"),
    "use_sms_instead": MessageLookupByLibrary.simpleMessage("Use SMS instead"),
    "used": MessageLookupByLibrary.simpleMessage("Used"),
    "user_resp_content": MessageLookupByLibrary.simpleMessage(
      "You are responsible for providing accurate medical history and following the guidance provided by the healthcare professionals on the platform.",
    ),
    "user_resp_title": MessageLookupByLibrary.simpleMessage(
      "User Responsibilities",
    ),
    "verification_code_desc": MessageLookupByLibrary.simpleMessage(
      "We sent a 6-digit code to your WhatsApp at\n+1 234 ••• ••01",
    ),
    "verification_code_title": MessageLookupByLibrary.simpleMessage(
      "Verification Code",
    ),
    "verification_history": MessageLookupByLibrary.simpleMessage(
      "Verification History",
    ),
    "verification_rejected": MessageLookupByLibrary.simpleMessage(
      "Verification Rejected",
    ),
    "verification_rejected_desc": MessageLookupByLibrary.simpleMessage(
      "Your document did not meet our requirements. Please submit again.",
    ),
    "verified_desc": MessageLookupByLibrary.simpleMessage(
      "Thank you! Your identity has been successfully verified.",
    ),
    "verified_label": MessageLookupByLibrary.simpleMessage("Verified"),
    "verified_patient": MessageLookupByLibrary.simpleMessage(
      "Verified Patient",
    ),
    "verify_continue_button": MessageLookupByLibrary.simpleMessage(
      "Verify & Continue",
    ),
    "verify_identity_desc": MessageLookupByLibrary.simpleMessage(
      "To access all professional medical services, please submit your National ID for verification.",
    ),
    "verify_patient_id_desc": MessageLookupByLibrary.simpleMessage(
      "Please verify the patient\'s identity using a government-issued ID.",
    ),
    "very_good": MessageLookupByLibrary.simpleMessage("Very Good"),
    "vetted_pro_badge": MessageLookupByLibrary.simpleMessage("VETTED PRO"),
    "viewAll": MessageLookupByLibrary.simpleMessage("View all"),
    "view_all": MessageLookupByLibrary.simpleMessage("View All"),
    "view_all_label": MessageLookupByLibrary.simpleMessage("View All"),
    "view_all_reviews": MessageLookupByLibrary.simpleMessage(
      "View All Reviews",
    ),
    "view_details": MessageLookupByLibrary.simpleMessage("View Details"),
    "view_details_label": MessageLookupByLibrary.simpleMessage("View Details"),
    "view_label": MessageLookupByLibrary.simpleMessage("View"),
    "view_live_area_map": MessageLookupByLibrary.simpleMessage(
      "View Live Area Map",
    ),
    "view_on_map": MessageLookupByLibrary.simpleMessage("View on Map"),
    "view_request_details": MessageLookupByLibrary.simpleMessage(
      "View Request Details",
    ),
    "view_tracking": MessageLookupByLibrary.simpleMessage("View Tracking"),
    "view_visit_details_desc": MessageLookupByLibrary.simpleMessage(
      "View full visit details",
    ),
    "visa_label": MessageLookupByLibrary.simpleMessage("Visa"),
    "visit_code_label": MessageLookupByLibrary.simpleMessage("Visit Code"),
    "visit_completed": MessageLookupByLibrary.simpleMessage("Visit Completed"),
    "visit_completed_desc": MessageLookupByLibrary.simpleMessage(
      "The visit has been successfully completed. Thank you for your service.",
    ),
    "visit_completed_success": MessageLookupByLibrary.simpleMessage(
      "Visit completed successfully!",
    ),
    "visit_completion_notes_hint": MessageLookupByLibrary.simpleMessage(
      "Add any additional notes about this visit",
    ),
    "visit_completion_submitted": MessageLookupByLibrary.simpleMessage(
      "Visit completion report submitted",
    ),
    "visit_completion_title": MessageLookupByLibrary.simpleMessage(
      "Visit Completion",
    ),
    "visit_details": MessageLookupByLibrary.simpleMessage("Visit Details"),
    "visit_details_label": MessageLookupByLibrary.simpleMessage(
      "Visit Details",
    ),
    "visit_details_title": MessageLookupByLibrary.simpleMessage(
      "Visit Details",
    ),
    "visit_execution_title": MessageLookupByLibrary.simpleMessage(
      "Visit Execution",
    ),
    "visit_history": MessageLookupByLibrary.simpleMessage("Visit History"),
    "visit_id_label": MessageLookupByLibrary.simpleMessage("Visit ID"),
    "visit_in_progress": MessageLookupByLibrary.simpleMessage(
      "Visit in progress",
    ),
    "visit_not_found_desc": MessageLookupByLibrary.simpleMessage(
      "This visit could not be found. It may have been removed, cancelled, or is not assigned to you.",
    ),
    "visit_not_found_subtitle": MessageLookupByLibrary.simpleMessage(
      "This visit may have been removed, reassigned, or is no longer available.",
    ),
    "visit_not_found_title": MessageLookupByLibrary.simpleMessage(
      "Visit Not Found",
    ),
    "visit_outcome": MessageLookupByLibrary.simpleMessage("Visit Outcome"),
    "visit_progress": MessageLookupByLibrary.simpleMessage("Visit Progress"),
    "visit_progress_label": MessageLookupByLibrary.simpleMessage(
      "Visit Progress",
    ),
    "visit_report_btn": MessageLookupByLibrary.simpleMessage("Visit Report"),
    "visit_report_desc": MessageLookupByLibrary.simpleMessage(
      "Log medical findings & treatment",
    ),
    "visit_report_label": MessageLookupByLibrary.simpleMessage("Visit Report"),
    "visit_report_submitted_success_desc": MessageLookupByLibrary.simpleMessage(
      "Your patient visit report has been submitted and processed successfully.",
    ),
    "visit_successful": MessageLookupByLibrary.simpleMessage(
      "Visit Successful",
    ),
    "visit_successful_title": MessageLookupByLibrary.simpleMessage(
      "Visit Successful",
    ),
    "visit_summary_desc": MessageLookupByLibrary.simpleMessage(
      "Your patient visit report has been submitted and processed successfully.",
    ),
    "visit_summary_title": MessageLookupByLibrary.simpleMessage(
      "Visit Summary",
    ),
    "visit_tracking_title": MessageLookupByLibrary.simpleMessage(
      "Visit Tracking",
    ),
    "visits_done_caps": MessageLookupByLibrary.simpleMessage("VISITS DONE"),
    "visits_label": MessageLookupByLibrary.simpleMessage("VISITS"),
    "visits_stat": MessageLookupByLibrary.simpleMessage("VISITS"),
    "visits_title": MessageLookupByLibrary.simpleMessage("Visits"),
    "vital_deleted_success": MessageLookupByLibrary.simpleMessage(
      "Vital signs record deleted.",
    ),
    "vital_details": MessageLookupByLibrary.simpleMessage("Vital Details"),
    "vital_recorded_success": MessageLookupByLibrary.simpleMessage(
      "Vital signs recorded successfully!",
    ),
    "vital_signs": MessageLookupByLibrary.simpleMessage("Vital Signs"),
    "vital_signs_btn": MessageLookupByLibrary.simpleMessage("Vital Signs"),
    "vital_signs_desc": MessageLookupByLibrary.simpleMessage("Log vital signs"),
    "vital_signs_history": MessageLookupByLibrary.simpleMessage(
      "Vital Signs History",
    ),
    "vital_signs_label": MessageLookupByLibrary.simpleMessage("Vital Signs"),
    "vitals_description": MessageLookupByLibrary.simpleMessage(
      "Enter current physiological measurements",
    ),
    "vitals_recorded_success": MessageLookupByLibrary.simpleMessage(
      "Vitals recorded successfully",
    ),
    "vitals_trend_caps": MessageLookupByLibrary.simpleMessage("VITALS TREND"),
    "waiting_for_patient": MessageLookupByLibrary.simpleMessage(
      "Waiting for the patient to join...",
    ),
    "waiting_for_visit_label": MessageLookupByLibrary.simpleMessage(
      "Waiting for a Visit",
    ),
    "waiting_patients_subtitle": MessageLookupByLibrary.simpleMessage(
      "Today\'s queue",
    ),
    "waiting_patients_title": MessageLookupByLibrary.simpleMessage(
      "Waiting Patients",
    ),
    "waiting_status_label": MessageLookupByLibrary.simpleMessage("Waiting"),
    "walkInCloset": MessageLookupByLibrary.simpleMessage("Walk-in Closet"),
    "walkingJoggingTrails": MessageLookupByLibrary.simpleMessage(
      "Walking/Jogging Trails",
    ),
    "warning": MessageLookupByLibrary.simpleMessage("Warning"),
    "waterEfficientFixtures": MessageLookupByLibrary.simpleMessage(
      "Water-Efficient Fixtures",
    ),
    "waterSupply": MessageLookupByLibrary.simpleMessage("Water Supply"),
    "weHaveCollectedTheMaintenanceCentersForYou":
        MessageLookupByLibrary.simpleMessage(
          "We have collected the maintenance centers for you \nand you are in your place",
        ),
    "wed_short": MessageLookupByLibrary.simpleMessage("WED"),
    "weekly_engagement": MessageLookupByLibrary.simpleMessage(
      "Weekly Engagement",
    ),
    "weekly_goals": MessageLookupByLibrary.simpleMessage("Weekly Goals"),
    "weekly_performance": MessageLookupByLibrary.simpleMessage(
      "Weekly Performance",
    ),
    "weight_glucose": MessageLookupByLibrary.simpleMessage("Weight & Glucose"),
    "weight_hint": MessageLookupByLibrary.simpleMessage("e.g. 70.5"),
    "weight_kg_label": MessageLookupByLibrary.simpleMessage("Weight (kg)"),
    "weight_label": MessageLookupByLibrary.simpleMessage("Weight"),
    "welcome": MessageLookupByLibrary.simpleMessage("Welcome to Carak"),
    "welcomeToCarak": MessageLookupByLibrary.simpleMessage("Welcome To Carak"),
    "welcome_back": MessageLookupByLibrary.simpleMessage("Welcome Back"),
    "welcome_legal": MessageLookupByLibrary.simpleMessage(
      "Welcome to our medical services platform. Please read these terms and conditions carefully. By accessing our services, you acknowledge that you have read, understood, and agreed to be legally bound by the terms outlined in this agreement.",
    ),
    "wellness_score": MessageLookupByLibrary.simpleMessage("Wellness Score"),
    "whatsapp": MessageLookupByLibrary.simpleMessage("Whatsapp"),
    "whatsappChat": MessageLookupByLibrary.simpleMessage("Whatsapp Chat"),
    "whatsappMessage": m30,
    "whatsapp_label": MessageLookupByLibrary.simpleMessage("WhatsApp"),
    "wheelchairAccessibility": MessageLookupByLibrary.simpleMessage(
      "Wheelchair Accessibility",
    ),
    "whereIsTheLocation": MessageLookupByLibrary.simpleMessage(
      "Where is the <a>location</a>?",
    ),
    "whyDoYouWantToDeleteThisAd": MessageLookupByLibrary.simpleMessage(
      "Why do you want to delete this ad?",
    ),
    "whyNeedThis": MessageLookupByLibrary.simpleMessage(
      "Why we need this: Your legal name and contact info are required to verify medical prescriptions and match you with licensed professionals in your area.",
    ),
    "why_need_this": MessageLookupByLibrary.simpleMessage(
      "We collect this information to ensure you receive the most accurate and personalized medical care possible.",
    ),
    "willBeShipped": MessageLookupByLibrary.simpleMessage("Will be Shipped?"),
    "withdrawal_amount_caps": MessageLookupByLibrary.simpleMessage(
      "WITHDRAWAL AMOUNT",
    ),
    "working_days_label": MessageLookupByLibrary.simpleMessage("Working Days"),
    "working_hours_label": MessageLookupByLibrary.simpleMessage(
      "Working Hours",
    ),
    "worst_pain_label": MessageLookupByLibrary.simpleMessage("WORST PAIN"),
    "would_recommend": MessageLookupByLibrary.simpleMessage(
      "Would you recommend this doctor?",
    ),
    "writeInSimpleArabic": MessageLookupByLibrary.simpleMessage(
      "Please write in simple and clear Arabic language",
    ),
    "write_something": MessageLookupByLibrary.simpleMessage(
      "Tell us more about your experience...",
    ),
    "write_your_allergy_hint": MessageLookupByLibrary.simpleMessage(
      "Write your allergy...",
    ),
    "years_in_practice": m31,
    "years_of_experience_label": MessageLookupByLibrary.simpleMessage(
      "Years of Experience",
    ),
    "years_old": MessageLookupByLibrary.simpleMessage("years old"),
    "years_old_suffix": MessageLookupByLibrary.simpleMessage("years old"),
    "yes": MessageLookupByLibrary.simpleMessage("Yes"),
    "yes_label": MessageLookupByLibrary.simpleMessage("Yes"),
    "youHaveNoNotificationsYet": MessageLookupByLibrary.simpleMessage(
      "You have no notifications yet",
    ),
    "yourCarBrokeDown": MessageLookupByLibrary.simpleMessage(
      "Your car broke down? Don\'t worry, we will take you there",
    ),
    "yourPropertyHasBeenSuccessfullyAdded":
        MessageLookupByLibrary.simpleMessage(
          "Your property has been successfully added",
        ),
    "your_comment": MessageLookupByLibrary.simpleMessage("Your Comment"),
    "your_family": MessageLookupByLibrary.simpleMessage("Your Family"),
    "your_live_location": MessageLookupByLibrary.simpleMessage(
      "Your Live Location",
    ),
    "youtube": MessageLookupByLibrary.simpleMessage("YouTube"),
    "yrs_capital": MessageLookupByLibrary.simpleMessage("YRS"),
    "yrs_label": MessageLookupByLibrary.simpleMessage("yrs"),
    "yrs_old": MessageLookupByLibrary.simpleMessage("Years Old"),
  };
}
