// GENERATED CODE - DO NOT MODIFY BY HAND
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'intl/messages_all.dart';

// **************************************************************************
// Generator: Flutter Intl IDE plugin
// Made by Localizely
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, lines_longer_than_80_chars
// ignore_for_file: join_return_with_assignment, prefer_final_in_for_each
// ignore_for_file: avoid_redundant_argument_values, avoid_escaping_inner_quotes

class S {
  S();

  static S? _current;

  static S get current {
    assert(
      _current != null,
      'No instance of S was loaded. Try to initialize the S delegate before accessing S.current.',
    );
    return _current!;
  }

  static const AppLocalizationDelegate delegate = AppLocalizationDelegate();

  static Future<S> load(Locale locale) {
    final name = (locale.countryCode?.isEmpty ?? false)
        ? locale.languageCode
        : locale.toString();
    final localeName = Intl.canonicalizedLocale(name);
    return initializeMessages(localeName).then((_) {
      Intl.defaultLocale = localeName;
      final instance = S();
      S._current = instance;

      return instance;
    });
  }

  static S of(BuildContext context) {
    final instance = S.maybeOf(context);
    assert(
      instance != null,
      'No instance of S present in the widget tree. Did you add S.delegate in localizationsDelegates?',
    );
    return instance!;
  }

  static S? maybeOf(BuildContext context) {
    return Localizations.of<S>(context, S);
  }

  /// `Saved Locations`
  String get saved_locations {
    return Intl.message(
      'Saved Locations',
      name: 'saved_locations',
      desc: '',
      args: [],
    );
  }

  /// `success`
  String get ErrorHandler_success {
    return Intl.message(
      'success',
      name: 'ErrorHandler_success',
      desc: 'Message shown when an operation is successful.',
      args: [],
    );
  }

  /// `bad request. try again later`
  String get ErrorHandler_badRequestError {
    return Intl.message(
      'bad request. try again later',
      name: 'ErrorHandler_badRequestError',
      desc: 'Error message for a bad request from the user.',
      args: [],
    );
  }

  /// `success with not content`
  String get ErrorHandler_noContent {
    return Intl.message(
      'success with not content',
      name: 'ErrorHandler_noContent',
      desc: 'Message for successful request with no content.',
      args: [],
    );
  }

  /// `Choose an option to continue`
  String get ErrorHandler_multipleChoices {
    return Intl.message(
      'Choose an option to continue',
      name: 'ErrorHandler_multipleChoices',
      desc: 'Message shown when multiple choices are available.',
      args: [],
    );
  }

  /// `This URL is no longer available`
  String get ErrorHandler_movedPermanently {
    return Intl.message(
      'This URL is no longer available',
      name: 'ErrorHandler_movedPermanently',
      desc: 'Message for permanently moved resources.',
      args: [],
    );
  }

  /// `forbidden request. try again later`
  String get ErrorHandler_forbiddenError {
    return Intl.message(
      'forbidden request. try again later',
      name: 'ErrorHandler_forbiddenError',
      desc: 'Error message for forbidden requests.',
      args: [],
    );
  }

  /// `user unauthorized, try again later`
  String get ErrorHandler_unauthorizedError {
    return Intl.message(
      'user unauthorized, try again later',
      name: 'ErrorHandler_unauthorizedError',
      desc: 'Error message for unauthorized access.',
      args: [],
    );
  }

  /// `Payment Required`
  String get ErrorHandler_paymentRequired {
    return Intl.message(
      'Payment Required',
      name: 'ErrorHandler_paymentRequired',
      desc: 'Message shown when payment is required for access.',
      args: [],
    );
  }

  /// `unprocessable data, check it and try again`
  String get ErrorHandler_unprocessableContentError {
    return Intl.message(
      'unprocessable data, check it and try again',
      name: 'ErrorHandler_unprocessableContentError',
      desc: 'Error message for unprocessable content or invalid data.',
      args: [],
    );
  }

  /// `Invalid data, please try again`
  String get ErrorHandler_badGateway {
    return Intl.message(
      'Invalid data, please try again',
      name: 'ErrorHandler_badGateway',
      desc: 'Error message for invalid gateway data.',
      args: [],
    );
  }

  /// `Server is under maintenance`
  String get ErrorHandler_serviceUnavailable {
    return Intl.message(
      'Server is under maintenance',
      name: 'ErrorHandler_serviceUnavailable',
      desc: 'Message for when the server is unavailable due to maintenance.',
      args: [],
    );
  }

  /// `url not found, try again later`
  String get ErrorHandler_notFoundError {
    return Intl.message(
      'url not found, try again later',
      name: 'ErrorHandler_notFoundError',
      desc: 'Message for when the requested URL is not found.',
      args: [],
    );
  }

  /// `conflict found, try again later`
  String get ErrorHandler_conflictError {
    return Intl.message(
      'conflict found, try again later',
      name: 'ErrorHandler_conflictError',
      desc: 'Message shown when there is a conflict in the request.',
      args: [],
    );
  }

  /// `some thing went wrong, try again later`
  String get ErrorHandler_internalServerError {
    return Intl.message(
      'some thing went wrong, try again later',
      name: 'ErrorHandler_internalServerError',
      desc: 'Error message for internal server errors.',
      args: [],
    );
  }

  /// `some thing went wrong, try again later`
  String get ErrorHandler_unknownError {
    return Intl.message(
      'some thing went wrong, try again later',
      name: 'ErrorHandler_unknownError',
      desc: 'Message for any unknown errors that occur.',
      args: [],
    );
  }

  /// `time out, try again late`
  String get ErrorHandler_timeoutError {
    return Intl.message(
      'time out, try again late',
      name: 'ErrorHandler_timeoutError',
      desc: 'Message shown when a request times out.',
      args: [],
    );
  }

  /// `some thing went wrong, try again later`
  String get ErrorHandler_defaultError {
    return Intl.message(
      'some thing went wrong, try again later',
      name: 'ErrorHandler_defaultError',
      desc: 'Generic error message for fallback scenarios.',
      args: [],
    );
  }

  /// `cache error, try again later`
  String get ErrorHandler_cacheError {
    return Intl.message(
      'cache error, try again later',
      name: 'ErrorHandler_cacheError',
      desc: 'Error message for issues with the cache.',
      args: [],
    );
  }

  /// `Please check your internet connection`
  String get ErrorHandler_noInternetError {
    return Intl.message(
      'Please check your internet connection',
      name: 'ErrorHandler_noInternetError',
      desc: 'Message shown when there is no internet connection.',
      args: [],
    );
  }

  /// `Unsupported, please try Again later`
  String get ErrorHandler_methodNotAllowedError {
    return Intl.message(
      'Unsupported, please try Again later',
      name: 'ErrorHandler_methodNotAllowedError',
      desc: 'Message for unsupported or forbidden HTTP methods.',
      args: [],
    );
  }

  /// `Permanent redirect, method and body will not change`
  String get ErrorHandler_permanentRedirect {
    return Intl.message(
      'Permanent redirect, method and body will not change',
      name: 'ErrorHandler_permanentRedirect',
      desc: 'Message for when the resource has been permanently redirected.',
      args: [],
    );
  }

  /// `Too many requests. Please try again later.`
  String get ErrorHandler_tooManyRequests {
    return Intl.message(
      'Too many requests. Please try again later.',
      name: 'ErrorHandler_tooManyRequests',
      desc: 'Message shown when the server has received too many requests.',
      args: [],
    );
  }

  /// `Access to this resource is denied due to legal reasons.`
  String get ErrorHandler_unavailableForLegalReasons {
    return Intl.message(
      'Access to this resource is denied due to legal reasons.',
      name: 'ErrorHandler_unavailableForLegalReasons',
      desc:
          'Message shown when access to a resource is blocked for legal reasons.',
      args: [],
    );
  }

  /// `Unknown error occurred`
  String get ErrorHandler_unknownErrorOccurred {
    return Intl.message(
      'Unknown error occurred',
      name: 'ErrorHandler_unknownErrorOccurred',
      desc: 'Generic message for any unknown errors.',
      args: [],
    );
  }

  /// `Connection to server failed`
  String get ErrorHandler_connectionError {
    return Intl.message(
      'Connection to server failed',
      name: 'ErrorHandler_connectionError',
      desc: 'Message shown when the connection to the server fails.',
      args: [],
    );
  }

  /// `Request to the server was cancelled`
  String get ErrorHandler_requestError {
    return Intl.message(
      'Request to the server was cancelled',
      name: 'ErrorHandler_requestError',
      desc: 'Message for when the request is cancelled before completion.',
      args: [],
    );
  }

  /// `Connection timeout with the server`
  String get ErrorHandler_connectionTimeout {
    return Intl.message(
      'Connection timeout with the server',
      name: 'ErrorHandler_connectionTimeout',
      desc: 'Error message for when the connection times out.',
      args: [],
    );
  }

  /// `Connection to the server failed due to internet connection`
  String get ErrorHandler_connectionToServerFailed {
    return Intl.message(
      'Connection to the server failed due to internet connection',
      name: 'ErrorHandler_connectionToServerFailed',
      desc: 'Message when the server connection fails due to network issues.',
      args: [],
    );
  }

  /// `Receive timeout in connection with the server`
  String get ErrorHandler_receiveTimeout {
    return Intl.message(
      'Receive timeout in connection with the server',
      name: 'ErrorHandler_receiveTimeout',
      desc: 'Message for when a receive timeout occurs in a server connection.',
      args: [],
    );
  }

  /// `Send timeout in connection with the server`
  String get ErrorHandler_sendTimeout {
    return Intl.message(
      'Send timeout in connection with the server',
      name: 'ErrorHandler_sendTimeout',
      desc: 'Message for when a send timeout occurs in a server connection.',
      args: [],
    );
  }

  /// `Something went wrong`
  String get ErrorHandler_somethingWentWrong {
    return Intl.message(
      'Something went wrong',
      name: 'ErrorHandler_somethingWentWrong',
      desc: 'Generic error message for any unspecified issues.',
      args: [],
    );
  }

  /// `Error Occurred!`
  String get ErrorWidgets_errorOccurred {
    return Intl.message(
      'Error Occurred!',
      name: 'ErrorWidgets_errorOccurred',
      desc: 'Message displayed when an error occurs.',
      args: [],
    );
  }

  /// `Error Summary`
  String get ErrorWidgets_errorSummary {
    return Intl.message(
      'Error Summary',
      name: 'ErrorWidgets_errorSummary',
      desc: 'Label for a section summarizing an error.',
      args: [],
    );
  }

  /// `Error Context`
  String get ErrorWidgets_errorContext {
    return Intl.message(
      'Error Context',
      name: 'ErrorWidgets_errorContext',
      desc: 'Label for a section describing the error\'s context.',
      args: [],
    );
  }

  /// `Exception`
  String get ErrorWidgets_exception {
    return Intl.message(
      'Exception',
      name: 'ErrorWidgets_exception',
      desc: 'Label for an exception that caused the error.',
      args: [],
    );
  }

  /// `Error Code`
  String get ErrorWidgets_errorCode {
    return Intl.message(
      'Error Code',
      name: 'ErrorWidgets_errorCode',
      desc: 'Label for displaying the error code.',
      args: [],
    );
  }

  /// `No Internet Connection`
  String get NoInternetWidget_noInternetConnection {
    return Intl.message(
      'No Internet Connection',
      name: 'NoInternetWidget_noInternetConnection',
      desc: 'Message shown when there is no internet connection.',
      args: [],
    );
  }

  /// `Something wrong with your connection, Please try again after a moment`
  String get NoInternetWidget_checkInternetConnection {
    return Intl.message(
      'Something wrong with your connection, Please try again after a moment',
      name: 'NoInternetWidget_checkInternetConnection',
      desc: 'Message instructing the user to check their internet connection.',
      args: [],
    );
  }

  /// `Error: {errCode}, {err}`
  String GeneralMessages_error(Object errCode, Object err) {
    return Intl.message(
      'Error: $errCode, $err',
      name: 'GeneralMessages_error',
      desc:
          'General error message displaying error code and error description.',
      args: [errCode, err],
    );
  }

  /// `No image available`
  String get GeneralMessages_noImageAvailable {
    return Intl.message(
      'No image available',
      name: 'GeneralMessages_noImageAvailable',
      desc: 'Message shown when an image is unavailable.',
      args: [],
    );
  }

  /// `Error {errCode}`
  String GeneralMessages_stateError(Object errCode) {
    return Intl.message(
      'Error $errCode',
      name: 'GeneralMessages_stateError',
      desc:
          'General error message displaying error code on cubit state errors.',
      args: [errCode],
    );
  }

  /// `Error: {errCode}`
  String general_error(int errCode) {
    return Intl.message(
      'Error: $errCode',
      name: 'general_error',
      desc: '',
      args: [errCode],
    );
  }

  /// `Error`
  String get error {
    return Intl.message('Error', name: 'error', desc: '', args: []);
  }

  /// `Success`
  String get success {
    return Intl.message('Success', name: 'success', desc: '', args: []);
  }

  /// `Carak`
  String get carak {
    return Intl.message(
      'Carak',
      name: 'carak',
      desc: 'Application name',
      args: [],
    );
  }

  /// `Success`
  String get errorHandler_success {
    return Intl.message(
      'Success',
      name: 'errorHandler_success',
      desc: '',
      args: [],
    );
  }

  /// `Bad request. Try again later.`
  String get errorHandler_badRequest {
    return Intl.message(
      'Bad request. Try again later.',
      name: 'errorHandler_badRequest',
      desc: '',
      args: [],
    );
  }

  /// `Success with no content.`
  String get errorHandler_noContent {
    return Intl.message(
      'Success with no content.',
      name: 'errorHandler_noContent',
      desc: '',
      args: [],
    );
  }

  /// `Choose an option to continue.`
  String get errorHandler_multipleChoices {
    return Intl.message(
      'Choose an option to continue.',
      name: 'errorHandler_multipleChoices',
      desc: '',
      args: [],
    );
  }

  /// `This URL is no longer available.`
  String get errorHandler_movedPermanently {
    return Intl.message(
      'This URL is no longer available.',
      name: 'errorHandler_movedPermanently',
      desc: '',
      args: [],
    );
  }

  /// `Forbidden request. Try again later.`
  String get errorHandler_forbidden {
    return Intl.message(
      'Forbidden request. Try again later.',
      name: 'errorHandler_forbidden',
      desc: '',
      args: [],
    );
  }

  /// `User unauthorized. Try again later.`
  String get errorHandler_unauthorized {
    return Intl.message(
      'User unauthorized. Try again later.',
      name: 'errorHandler_unauthorized',
      desc: '',
      args: [],
    );
  }

  /// `Payment required.`
  String get errorHandler_paymentRequired {
    return Intl.message(
      'Payment required.',
      name: 'errorHandler_paymentRequired',
      desc: '',
      args: [],
    );
  }

  /// `Unprocessable data. Check and try again.`
  String get errorHandler_unprocessableContent {
    return Intl.message(
      'Unprocessable data. Check and try again.',
      name: 'errorHandler_unprocessableContent',
      desc: '',
      args: [],
    );
  }

  /// `Invalid data. Please try again.`
  String get errorHandler_badGateway {
    return Intl.message(
      'Invalid data. Please try again.',
      name: 'errorHandler_badGateway',
      desc: '',
      args: [],
    );
  }

  /// `Server is under maintenance.`
  String get errorHandler_serviceUnavailable {
    return Intl.message(
      'Server is under maintenance.',
      name: 'errorHandler_serviceUnavailable',
      desc: '',
      args: [],
    );
  }

  /// `URL not found. Try again later.`
  String get errorHandler_notFound {
    return Intl.message(
      'URL not found. Try again later.',
      name: 'errorHandler_notFound',
      desc: '',
      args: [],
    );
  }

  /// `Conflict found. Try again later.`
  String get errorHandler_conflict {
    return Intl.message(
      'Conflict found. Try again later.',
      name: 'errorHandler_conflict',
      desc: '',
      args: [],
    );
  }

  /// `Something went wrong. Please try again later.`
  String get errorHandler_internalServerError {
    return Intl.message(
      'Something went wrong. Please try again later.',
      name: 'errorHandler_internalServerError',
      desc: '',
      args: [],
    );
  }

  /// `Something went wrong. Please try again later.`
  String get errorHandler_genericError {
    return Intl.message(
      'Something went wrong. Please try again later.',
      name: 'errorHandler_genericError',
      desc: '',
      args: [],
    );
  }

  /// `Request timed out. Try again later.`
  String get errorHandler_timeout {
    return Intl.message(
      'Request timed out. Try again later.',
      name: 'errorHandler_timeout',
      desc: '',
      args: [],
    );
  }

  /// `Cache error. Try again later.`
  String get errorHandler_cacheError {
    return Intl.message(
      'Cache error. Try again later.',
      name: 'errorHandler_cacheError',
      desc: '',
      args: [],
    );
  }

  /// `Please check your internet connection.`
  String get errorHandler_noInternet {
    return Intl.message(
      'Please check your internet connection.',
      name: 'errorHandler_noInternet',
      desc: '',
      args: [],
    );
  }

  /// `Unsupported. Please try again later.`
  String get errorHandler_methodNotAllowed {
    return Intl.message(
      'Unsupported. Please try again later.',
      name: 'errorHandler_methodNotAllowed',
      desc: '',
      args: [],
    );
  }

  /// `Permanent redirect. Method and body will not change.`
  String get errorHandler_permanentRedirect {
    return Intl.message(
      'Permanent redirect. Method and body will not change.',
      name: 'errorHandler_permanentRedirect',
      desc: '',
      args: [],
    );
  }

  /// `Too many requests. Please try again later.`
  String get errorHandler_tooManyRequests {
    return Intl.message(
      'Too many requests. Please try again later.',
      name: 'errorHandler_tooManyRequests',
      desc: '',
      args: [],
    );
  }

  /// `Access denied due to legal reasons.`
  String get errorHandler_unavailableForLegalReasons {
    return Intl.message(
      'Access denied due to legal reasons.',
      name: 'errorHandler_unavailableForLegalReasons',
      desc: '',
      args: [],
    );
  }

  /// `An unknown error occurred.`
  String get errorHandler_unknownError {
    return Intl.message(
      'An unknown error occurred.',
      name: 'errorHandler_unknownError',
      desc: '',
      args: [],
    );
  }

  /// `Connection to the server failed.`
  String get errorHandler_connectionError {
    return Intl.message(
      'Connection to the server failed.',
      name: 'errorHandler_connectionError',
      desc: '',
      args: [],
    );
  }

  /// `Request to the server was cancelled.`
  String get errorHandler_requestCancelled {
    return Intl.message(
      'Request to the server was cancelled.',
      name: 'errorHandler_requestCancelled',
      desc: '',
      args: [],
    );
  }

  /// `Connection timeout with the server.`
  String get errorHandler_connectionTimeout {
    return Intl.message(
      'Connection timeout with the server.',
      name: 'errorHandler_connectionTimeout',
      desc: '',
      args: [],
    );
  }

  /// `Receive timeout in connection with the server.`
  String get errorHandler_receiveTimeout {
    return Intl.message(
      'Receive timeout in connection with the server.',
      name: 'errorHandler_receiveTimeout',
      desc: '',
      args: [],
    );
  }

  /// `Send timeout in connection with the server.`
  String get errorHandler_sendTimeout {
    return Intl.message(
      'Send timeout in connection with the server.',
      name: 'errorHandler_sendTimeout',
      desc: '',
      args: [],
    );
  }

  /// `Something went wrong.`
  String get errorHandler_somethingWentWrong {
    return Intl.message(
      'Something went wrong.',
      name: 'errorHandler_somethingWentWrong',
      desc: '',
      args: [],
    );
  }

  /// `An error occurred!`
  String get errorWidgets_errorOccurred {
    return Intl.message(
      'An error occurred!',
      name: 'errorWidgets_errorOccurred',
      desc: '',
      args: [],
    );
  }

  /// `Error Summary`
  String get errorWidgets_errorSummary {
    return Intl.message(
      'Error Summary',
      name: 'errorWidgets_errorSummary',
      desc: '',
      args: [],
    );
  }

  /// `Error Context`
  String get errorWidgets_errorContext {
    return Intl.message(
      'Error Context',
      name: 'errorWidgets_errorContext',
      desc: '',
      args: [],
    );
  }

  /// `Exception`
  String get errorWidgets_exception {
    return Intl.message(
      'Exception',
      name: 'errorWidgets_exception',
      desc: '',
      args: [],
    );
  }

  /// `Error Code`
  String get errorWidgets_errorCode {
    return Intl.message(
      'Error Code',
      name: 'errorWidgets_errorCode',
      desc: '',
      args: [],
    );
  }

  /// `OK`
  String get common_ok {
    return Intl.message('OK', name: 'common_ok', desc: '', args: []);
  }

  /// `Cancel`
  String get common_cancel {
    return Intl.message('Cancel', name: 'common_cancel', desc: '', args: []);
  }

  /// `Yes`
  String get common_yes {
    return Intl.message('Yes', name: 'common_yes', desc: '', args: []);
  }

  /// `No`
  String get common_no {
    return Intl.message('No', name: 'common_no', desc: '', args: []);
  }

  /// `Success`
  String get common_success {
    return Intl.message('Success', name: 'common_success', desc: '', args: []);
  }

  /// `Error`
  String get common_error {
    return Intl.message('Error', name: 'common_error', desc: '', args: []);
  }

  /// `Next`
  String get common_next {
    return Intl.message('Next', name: 'common_next', desc: '', args: []);
  }

  /// `Confirm`
  String get common_confirm {
    return Intl.message('Confirm', name: 'common_confirm', desc: '', args: []);
  }

  /// `Something went wrong. Please restart the app.`
  String get common_somethingWentWrong {
    return Intl.message(
      'Something went wrong. Please restart the app.',
      name: 'common_somethingWentWrong',
      desc: '',
      args: [],
    );
  }

  /// `Ready to explore?`
  String get readyToExplore {
    return Intl.message(
      'Ready to explore?',
      name: 'readyToExplore',
      desc: '',
      args: [],
    );
  }

  /// `Registration by phone number`
  String get registrationByPhoneNumber {
    return Intl.message(
      'Registration by phone number',
      name: 'registrationByPhoneNumber',
      desc: '',
      args: [],
    );
  }

  /// `Login`
  String get login {
    return Intl.message('Login', name: 'login', desc: '', args: []);
  }

  /// `PHONE NUMBER`
  String get phoneNumber {
    return Intl.message(
      'PHONE NUMBER',
      name: 'phoneNumber',
      desc: '',
      args: [],
    );
  }

  /// `PASSWORD`
  String get password {
    return Intl.message('PASSWORD', name: 'password', desc: '', args: []);
  }

  /// `Don't have an account,`
  String get dontHaveAnAccount {
    return Intl.message(
      'Don\'t have an account,',
      name: 'dontHaveAnAccount',
      desc: '',
      args: [],
    );
  }

  /// `Remember Me`
  String get rememberMe {
    return Intl.message('Remember Me', name: 'rememberMe', desc: '', args: []);
  }

  /// `Forgot password?`
  String get forgotPasswordQuestion {
    return Intl.message(
      'Forgot password?',
      name: 'forgotPasswordQuestion',
      desc: '',
      args: [],
    );
  }

  /// `Forgot password`
  String get forgotPasswordWord {
    return Intl.message(
      'Forgot password',
      name: 'forgotPasswordWord',
      desc: '',
      args: [],
    );
  }

  /// `Please enter your phone number`
  String get pleaseEnterYourPhoneNumber {
    return Intl.message(
      'Please enter your phone number',
      name: 'pleaseEnterYourPhoneNumber',
      desc: '',
      args: [],
    );
  }

  /// `Please enter a valid phone number`
  String get pleaseEnterAValidPhoneNumber {
    return Intl.message(
      'Please enter a valid phone number',
      name: 'pleaseEnterAValidPhoneNumber',
      desc: '',
      args: [],
    );
  }

  /// `Please enter your password`
  String get pleaseEnterYourPassword {
    return Intl.message(
      'Please enter your password',
      name: 'pleaseEnterYourPassword',
      desc: '',
      args: [],
    );
  }

  /// `Password must be at least 8 characters`
  String get passwordMustBeAtLeast8Characters {
    return Intl.message(
      'Password must be at least 8 characters',
      name: 'passwordMustBeAtLeast8Characters',
      desc: '',
      args: [],
    );
  }

  /// `Register`
  String get register {
    return Intl.message('Register', name: 'register', desc: '', args: []);
  }

  /// `First Name`
  String get firstName {
    return Intl.message('First Name', name: 'firstName', desc: '', args: []);
  }

  /// `Last Name`
  String get lastName {
    return Intl.message('Last Name', name: 'lastName', desc: '', args: []);
  }

  /// `Email`
  String get email {
    return Intl.message('Email', name: 'email', desc: '', args: []);
  }

  /// `By creating an account, you agree to our Terms of Use and Privacy Policy`
  String get checkPrivacy {
    return Intl.message(
      'By creating an account, you agree to our Terms of Use and Privacy Policy',
      name: 'checkPrivacy',
      desc: '',
      args: [],
    );
  }

  /// `Our Privacy and Condition`
  String get privacyAndCondition {
    return Intl.message(
      'Our Privacy and Condition',
      name: 'privacyAndCondition',
      desc: '',
      args: [],
    );
  }

  /// `Password Confirmation`
  String get passwordConfirmation {
    return Intl.message(
      'Password Confirmation',
      name: 'passwordConfirmation',
      desc: '',
      args: [],
    );
  }

  /// `Already have an account,`
  String get alreadyHaveAnAccount {
    return Intl.message(
      'Already have an account,',
      name: 'alreadyHaveAnAccount',
      desc: '',
      args: [],
    );
  }

  /// `Phone number already registered`
  String get phoneNumberAlreadyRegistered {
    return Intl.message(
      'Phone number already registered',
      name: 'phoneNumberAlreadyRegistered',
      desc: '',
      args: [],
    );
  }

  /// `Please enter your first name`
  String get pleaseEnterYourFirstName {
    return Intl.message(
      'Please enter your first name',
      name: 'pleaseEnterYourFirstName',
      desc: '',
      args: [],
    );
  }

  /// `Please enter your last name`
  String get pleaseEnterYourLastName {
    return Intl.message(
      'Please enter your last name',
      name: 'pleaseEnterYourLastName',
      desc: '',
      args: [],
    );
  }

  /// `Please enter your email`
  String get pleaseEnterYourEmail {
    return Intl.message(
      'Please enter your email',
      name: 'pleaseEnterYourEmail',
      desc: '',
      args: [],
    );
  }

  /// `Please enter a valid email`
  String get pleaseEnterAValidEmail {
    return Intl.message(
      'Please enter a valid email',
      name: 'pleaseEnterAValidEmail',
      desc: '',
      args: [],
    );
  }

  /// `Please confirm your password`
  String get pleaseConfirmYourPassword {
    return Intl.message(
      'Please confirm your password',
      name: 'pleaseConfirmYourPassword',
      desc: '',
      args: [],
    );
  }

  /// `Passwords do not match`
  String get passwordsDoNotMatch {
    return Intl.message(
      'Passwords do not match',
      name: 'passwordsDoNotMatch',
      desc: '',
      args: [],
    );
  }

  /// `Enter the code`
  String get enterTheCode {
    return Intl.message(
      'Enter the code',
      name: 'enterTheCode',
      desc: '',
      args: [],
    );
  }

  /// `Enter the 4 numbers that were sent to your phone number <a>{phoneNumber}</a>`
  String enterThe4NumbersThatWereSentToYourPhone(Object phoneNumber) {
    return Intl.message(
      'Enter the 4 numbers that were sent to your phone number <a>$phoneNumber</a>',
      name: 'enterThe4NumbersThatWereSentToYourPhone',
      desc: '',
      args: [phoneNumber],
    );
  }

  /// `Enter confirmation code`
  String get enterConfirmationCode {
    return Intl.message(
      'Enter confirmation code',
      name: 'enterConfirmationCode',
      desc: '',
      args: [],
    );
  }

  /// `Didn't receive the verification code? <a>Resend the verification code</a>`
  String get didntReceiveTheVerificationCoderesendTheVerificationCode {
    return Intl.message(
      'Didn\'t receive the verification code? <a>Resend the verification code</a>',
      name: 'didntReceiveTheVerificationCoderesendTheVerificationCode',
      desc: '',
      args: [],
    );
  }

  /// `Please enter the activation code`
  String get pleaseEnterTheActivationCode {
    return Intl.message(
      'Please enter the activation code',
      name: 'pleaseEnterTheActivationCode',
      desc: '',
      args: [],
    );
  }

  /// `Forgot Password`
  String get forgot {
    return Intl.message('Forgot Password', name: 'forgot', desc: '', args: []);
  }

  /// `Continue`
  String get continueBtn {
    return Intl.message('Continue', name: 'continueBtn', desc: '', args: []);
  }

  /// `Change Password`
  String get changePassword {
    return Intl.message(
      'Change Password',
      name: 'changePassword',
      desc: '',
      args: [],
    );
  }

  /// `New Password`
  String get newPassword {
    return Intl.message(
      'New Password',
      name: 'newPassword',
      desc: '',
      args: [],
    );
  }

  /// `Enter new password`
  String get enterNewPassword {
    return Intl.message(
      'Enter new password',
      name: 'enterNewPassword',
      desc: '',
      args: [],
    );
  }

  /// `New Password Confirmation`
  String get newPasswordConfirmation {
    return Intl.message(
      'New Password Confirmation',
      name: 'newPasswordConfirmation',
      desc: '',
      args: [],
    );
  }

  /// `Please enter your new password`
  String get pleaseEnterYourNewPassword {
    return Intl.message(
      'Please enter your new password',
      name: 'pleaseEnterYourNewPassword',
      desc: '',
      args: [],
    );
  }

  /// `Resend OTP`
  String get resendOtp {
    return Intl.message('Resend OTP', name: 'resendOtp', desc: '', args: []);
  }

  /// `Enter OTP Code`
  String get enterOtpCode {
    return Intl.message(
      'Enter OTP Code',
      name: 'enterOtpCode',
      desc: '',
      args: [],
    );
  }

  /// `OTP is sent to <a>{phoneNumber}</a>`
  String otpIsSendTo(Object phoneNumber) {
    return Intl.message(
      'OTP is sent to <a>$phoneNumber</a>',
      name: 'otpIsSendTo',
      desc: '',
      args: [phoneNumber],
    );
  }

  /// `Please confirm your new password`
  String get pleaseConfirmYourNewPassword {
    return Intl.message(
      'Please confirm your new password',
      name: 'pleaseConfirmYourNewPassword',
      desc: '',
      args: [],
    );
  }

  /// `Passwords does not match`
  String get passwordsDoesNotMatch {
    return Intl.message(
      'Passwords does not match',
      name: 'passwordsDoesNotMatch',
      desc: '',
      args: [],
    );
  }

  /// `Hello\n<a>{userName}</a>`
  String hello(Object userName) {
    return Intl.message(
      'Hello\n<a>$userName</a>',
      name: 'hello',
      desc: '',
      args: [userName],
    );
  }

  /// `Find a Home, Apartment`
  String get findAHomeApartment {
    return Intl.message(
      'Find a Home, Apartment',
      name: 'findAHomeApartment',
      desc: '',
      args: [],
    );
  }

  /// `Add an ad`
  String get addAnAd {
    return Intl.message('Add an ad', name: 'addAnAd', desc: '', args: []);
  }

  /// `{price} <a>/Month</a>`
  String pricePerMonth(Object price) {
    return Intl.message(
      '$price <a>/Month</a>',
      name: 'pricePerMonth',
      desc: '',
      args: [price],
    );
  }

  /// `Sell`
  String get sell {
    return Intl.message('Sell', name: 'sell', desc: '', args: []);
  }

  /// `Rent`
  String get rent {
    return Intl.message('Rent', name: 'rent', desc: '', args: []);
  }

  /// `Per Month`
  String get perMonth {
    return Intl.message('Per Month', name: 'perMonth', desc: '', args: []);
  }

  /// `Location and Utilities`
  String get locationAndUtilities {
    return Intl.message(
      'Location and Utilities',
      name: 'locationAndUtilities',
      desc: '',
      args: [],
    );
  }

  /// `Evaluations`
  String get evaluations {
    return Intl.message('Evaluations', name: 'evaluations', desc: '', args: []);
  }

  /// `View all`
  String get viewAll {
    return Intl.message('View all', name: 'viewAll', desc: '', args: []);
  }

  /// `{ratingCount} Rating`
  String rating(Object ratingCount) {
    return Intl.message(
      '$ratingCount Rating',
      name: 'rating',
      desc: '',
      args: [ratingCount],
    );
  }

  /// `{location} away from your location`
  String awayFromYourLocation(Object location) {
    return Intl.message(
      '$location away from your location',
      name: 'awayFromYourLocation',
      desc: '',
      args: [location],
    );
  }

  /// `Call Now`
  String get callNow {
    return Intl.message('Call Now', name: 'callNow', desc: '', args: []);
  }

  /// `Are you sure you want to close the app?`
  String get areYouSureYouWantToCloseTheApp {
    return Intl.message(
      'Are you sure you want to close the app?',
      name: 'areYouSureYouWantToCloseTheApp',
      desc: '',
      args: [],
    );
  }

  /// `Yes`
  String get yes {
    return Intl.message('Yes', name: 'yes', desc: '', args: []);
  }

  /// `No`
  String get no {
    return Intl.message('No', name: 'no', desc: '', args: []);
  }

  /// `Favorites`
  String get bookmarks {
    return Intl.message('Favorites', name: 'bookmarks', desc: '', args: []);
  }

  /// `Settings`
  String get settings {
    return Intl.message('Settings', name: 'settings', desc: '', args: []);
  }

  /// `Language`
  String get language {
    return Intl.message('Language', name: 'language', desc: '', args: []);
  }

  /// `Delete Account`
  String get deleteAccount {
    return Intl.message(
      'Delete Account',
      name: 'deleteAccount',
      desc: '',
      args: [],
    );
  }

  /// `Are you sure you want to delete your account?`
  String get areYouSureYouWantToDeleteYourAccount {
    return Intl.message(
      'Are you sure you want to delete your account?',
      name: 'areYouSureYouWantToDeleteYourAccount',
      desc: '',
      args: [],
    );
  }

  /// `Logout`
  String get logout {
    return Intl.message('Logout', name: 'logout', desc: '', args: []);
  }

  /// `My Ads`
  String get myAds {
    return Intl.message('My Ads', name: 'myAds', desc: '', args: []);
  }

  /// `Confirm`
  String get confirm {
    return Intl.message('Confirm', name: 'confirm', desc: '', args: []);
  }

  /// `Next`
  String get next {
    return Intl.message('Next', name: 'next', desc: '', args: []);
  }

  /// `Your property has been successfully added`
  String get yourPropertyHasBeenSuccessfullyAdded {
    return Intl.message(
      'Your property has been successfully added',
      name: 'yourPropertyHasBeenSuccessfullyAdded',
      desc: '',
      args: [],
    );
  }

  /// `Finish`
  String get finish {
    return Intl.message('Finish', name: 'finish', desc: '', args: []);
  }

  /// `Add more`
  String get addMore {
    return Intl.message('Add more', name: 'addMore', desc: '', args: []);
  }

  /// `Hello, Fill in the details of your <a>property</a>`
  String get helloFillInTheDetailsOfYourProperty {
    return Intl.message(
      'Hello, Fill in the details of your <a>property</a>',
      name: 'helloFillInTheDetailsOfYourProperty',
      desc: '',
      args: [],
    );
  }

  /// `Property Description`
  String get propertyDescription {
    return Intl.message(
      'Property Description',
      name: 'propertyDescription',
      desc: '',
      args: [],
    );
  }

  /// `Property Type`
  String get propertyType {
    return Intl.message(
      'Property Type',
      name: 'propertyType',
      desc: '',
      args: [],
    );
  }

  /// `Where is the <a>location</a>?`
  String get whereIsTheLocation {
    return Intl.message(
      'Where is the <a>location</a>?',
      name: 'whereIsTheLocation',
      desc: '',
      args: [],
    );
  }

  /// `Add <a>photos</a> of your property`
  String get addPhotosOfYourProperty {
    return Intl.message(
      'Add <a>photos</a> of your property',
      name: 'addPhotosOfYourProperty',
      desc: '',
      args: [],
    );
  }

  /// `Almost done. Continue filling out the information`
  String get almostDoneContinueFillingOutTheInformation {
    return Intl.message(
      'Almost done. Continue filling out the information',
      name: 'almostDoneContinueFillingOutTheInformation',
      desc: '',
      args: [],
    );
  }

  /// `Rental price`
  String get rentalPrice {
    return Intl.message(
      'Rental price',
      name: 'rentalPrice',
      desc: '',
      args: [],
    );
  }

  /// `Property Details`
  String get propertyDetails {
    return Intl.message(
      'Property Details',
      name: 'propertyDetails',
      desc: '',
      args: [],
    );
  }

  /// `Environment/Facilities`
  String get environmentFacilities {
    return Intl.message(
      'Environment/Facilities',
      name: 'environmentFacilities',
      desc: '',
      args: [],
    );
  }

  /// `Personal Account`
  String get personalAccount {
    return Intl.message(
      'Personal Account',
      name: 'personalAccount',
      desc: '',
      args: [],
    );
  }

  /// `Legal Divisions`
  String get legalDivisions {
    return Intl.message(
      'Legal Divisions',
      name: 'legalDivisions',
      desc: '',
      args: [],
    );
  }

  /// `Search`
  String get search {
    return Intl.message('Search', name: 'search', desc: '', args: []);
  }

  /// `Search for...`
  String get searchFor {
    return Intl.message('Search for...', name: 'searchFor', desc: '', args: []);
  }

  /// `Brief`
  String get brief {
    return Intl.message('Brief', name: 'brief', desc: '', args: []);
  }

  /// `Ratings`
  String get ratings {
    return Intl.message('Ratings', name: 'ratings', desc: '', args: []);
  }

  /// `Social Media Links`
  String get socialMediaLinks {
    return Intl.message(
      'Social Media Links',
      name: 'socialMediaLinks',
      desc: '',
      args: [],
    );
  }

  /// `Facebook`
  String get facebook {
    return Intl.message('Facebook', name: 'facebook', desc: '', args: []);
  }

  /// `Twitter`
  String get twitter {
    return Intl.message('Twitter', name: 'twitter', desc: '', args: []);
  }

  /// `YouTube`
  String get youtube {
    return Intl.message('YouTube', name: 'youtube', desc: '', args: []);
  }

  /// `Instagram`
  String get instagram {
    return Intl.message('Instagram', name: 'instagram', desc: '', args: []);
  }

  /// `Snapchat`
  String get snapchat {
    return Intl.message('Snapchat', name: 'snapchat', desc: '', args: []);
  }

  /// `TikTok`
  String get tiktok {
    return Intl.message('TikTok', name: 'tiktok', desc: '', args: []);
  }

  /// `Pinterest`
  String get pinterest {
    return Intl.message('Pinterest', name: 'pinterest', desc: '', args: []);
  }

  /// `About Us`
  String get aboutUs {
    return Intl.message('About Us', name: 'aboutUs', desc: '', args: []);
  }

  /// `Real state offices`
  String get realStateOffices {
    return Intl.message(
      'Real state offices',
      name: 'realStateOffices',
      desc: '',
      args: [],
    );
  }

  /// `Best Construction Companies`
  String get bestConstructionCompanies {
    return Intl.message(
      'Best Construction Companies',
      name: 'bestConstructionCompanies',
      desc: '',
      args: [],
    );
  }

  /// `Real Estates`
  String get realEstates {
    return Intl.message(
      'Real Estates',
      name: 'realEstates',
      desc: '',
      args: [],
    );
  }

  /// `Update Ad`
  String get updateAd {
    return Intl.message('Update Ad', name: 'updateAd', desc: '', args: []);
  }

  /// `Change Status`
  String get changeStatus {
    return Intl.message(
      'Change Status',
      name: 'changeStatus',
      desc: '',
      args: [],
    );
  }

  /// `Delete Ad`
  String get deleteAd {
    return Intl.message('Delete Ad', name: 'deleteAd', desc: '', args: []);
  }

  /// `Add your review`
  String get addYourReview {
    return Intl.message(
      'Add your review',
      name: 'addYourReview',
      desc: '',
      args: [],
    );
  }

  /// `Submit Review`
  String get submitReview {
    return Intl.message(
      'Submit Review',
      name: 'submitReview',
      desc: '',
      args: [],
    );
  }

  /// `Electricity`
  String get electricity {
    return Intl.message('Electricity', name: 'electricity', desc: '', args: []);
  }

  /// `Water Supply`
  String get waterSupply {
    return Intl.message(
      'Water Supply',
      name: 'waterSupply',
      desc: '',
      args: [],
    );
  }

  /// `Gas Supply`
  String get gasSupply {
    return Intl.message('Gas Supply', name: 'gasSupply', desc: '', args: []);
  }

  /// `Sewage System`
  String get sewageSystem {
    return Intl.message(
      'Sewage System',
      name: 'sewageSystem',
      desc: '',
      args: [],
    );
  }

  /// `Internet/Wi-Fi`
  String get internetWiFi {
    return Intl.message(
      'Internet/Wi-Fi',
      name: 'internetWiFi',
      desc: '',
      args: [],
    );
  }

  /// `Cable TV`
  String get cableTV {
    return Intl.message('Cable TV', name: 'cableTV', desc: '', args: []);
  }

  /// `Solar Power`
  String get solarPower {
    return Intl.message('Solar Power', name: 'solarPower', desc: '', args: []);
  }

  /// `Trash Collection`
  String get trashCollection {
    return Intl.message(
      'Trash Collection',
      name: 'trashCollection',
      desc: '',
      args: [],
    );
  }

  /// `Recycling Services`
  String get recyclingServices {
    return Intl.message(
      'Recycling Services',
      name: 'recyclingServices',
      desc: '',
      args: [],
    );
  }

  /// `Heating`
  String get heating {
    return Intl.message('Heating', name: 'heating', desc: '', args: []);
  }

  /// `Air Conditioning`
  String get airConditioning {
    return Intl.message(
      'Air Conditioning',
      name: 'airConditioning',
      desc: '',
      args: [],
    );
  }

  /// `Smart Home Features`
  String get smartHomeFeatures {
    return Intl.message(
      'Smart Home Features',
      name: 'smartHomeFeatures',
      desc: '',
      args: [],
    );
  }

  /// `Fully Furnished`
  String get fullyFurnished {
    return Intl.message(
      'Fully Furnished',
      name: 'fullyFurnished',
      desc: '',
      args: [],
    );
  }

  /// `Modern Kitchen`
  String get modernKitchen {
    return Intl.message(
      'Modern Kitchen',
      name: 'modernKitchen',
      desc: '',
      args: [],
    );
  }

  /// `Walk-in Closet`
  String get walkInCloset {
    return Intl.message(
      'Walk-in Closet',
      name: 'walkInCloset',
      desc: '',
      args: [],
    );
  }

  /// `Laundry Room`
  String get laundryRoom {
    return Intl.message(
      'Laundry Room',
      name: 'laundryRoom',
      desc: '',
      args: [],
    );
  }

  /// `Home Office`
  String get homeOffice {
    return Intl.message('Home Office', name: 'homeOffice', desc: '', args: []);
  }

  /// `Fireplace`
  String get fireplace {
    return Intl.message('Fireplace', name: 'fireplace', desc: '', args: []);
  }

  /// `Elevator`
  String get elevator {
    return Intl.message('Elevator', name: 'elevator', desc: '', args: []);
  }

  /// `Gym/Fitness Center`
  String get gymFitnessCenter {
    return Intl.message(
      'Gym/Fitness Center',
      name: 'gymFitnessCenter',
      desc: '',
      args: [],
    );
  }

  /// `Sauna/Steam Room`
  String get saunaSteamRoom {
    return Intl.message(
      'Sauna/Steam Room',
      name: 'saunaSteamRoom',
      desc: '',
      args: [],
    );
  }

  /// `Indoor Pool`
  String get indoorPool {
    return Intl.message('Indoor Pool', name: 'indoorPool', desc: '', args: []);
  }

  /// `Home Theater`
  String get homeTheater {
    return Intl.message(
      'Home Theater',
      name: 'homeTheater',
      desc: '',
      args: [],
    );
  }

  /// `Security System`
  String get securitySystem {
    return Intl.message(
      'Security System',
      name: 'securitySystem',
      desc: '',
      args: [],
    );
  }

  /// `Pet-Friendly Features`
  String get petFriendlyFeatures {
    return Intl.message(
      'Pet-Friendly Features',
      name: 'petFriendlyFeatures',
      desc: '',
      args: [],
    );
  }

  /// `Balcony/Terrace`
  String get balconyTerrace {
    return Intl.message(
      'Balcony/Terrace',
      name: 'balconyTerrace',
      desc: '',
      args: [],
    );
  }

  /// `Garden/Yard`
  String get gardenYard {
    return Intl.message('Garden/Yard', name: 'gardenYard', desc: '', args: []);
  }

  /// `Swimming Pool`
  String get swimmingPool {
    return Intl.message(
      'Swimming Pool',
      name: 'swimmingPool',
      desc: '',
      args: [],
    );
  }

  /// `Parking (Garage, Driveway, Covered Parking)`
  String get parking {
    return Intl.message(
      'Parking (Garage, Driveway, Covered Parking)',
      name: 'parking',
      desc: '',
      args: [],
    );
  }

  /// `Playground`
  String get playground {
    return Intl.message('Playground', name: 'playground', desc: '', args: []);
  }

  /// `BBQ Area`
  String get bbqArea {
    return Intl.message('BBQ Area', name: 'bbqArea', desc: '', args: []);
  }

  /// `Outdoor Seating`
  String get outdoorSeating {
    return Intl.message(
      'Outdoor Seating',
      name: 'outdoorSeating',
      desc: '',
      args: [],
    );
  }

  /// `Private Beach Access`
  String get privateBeachAccess {
    return Intl.message(
      'Private Beach Access',
      name: 'privateBeachAccess',
      desc: '',
      args: [],
    );
  }

  /// `Rooftop Deck`
  String get rooftopDeck {
    return Intl.message(
      'Rooftop Deck',
      name: 'rooftopDeck',
      desc: '',
      args: [],
    );
  }

  /// `Fenced Yard`
  String get fencedYard {
    return Intl.message('Fenced Yard', name: 'fencedYard', desc: '', args: []);
  }

  /// `24/7 Security`
  String get security24_7 {
    return Intl.message(
      '24/7 Security',
      name: 'security24_7',
      desc: '',
      args: [],
    );
  }

  /// `Gated Community`
  String get gatedCommunity {
    return Intl.message(
      'Gated Community',
      name: 'gatedCommunity',
      desc: '',
      args: [],
    );
  }

  /// `Clubhouse`
  String get clubhouse {
    return Intl.message('Clubhouse', name: 'clubhouse', desc: '', args: []);
  }

  /// `Shared Gym`
  String get sharedGym {
    return Intl.message('Shared Gym', name: 'sharedGym', desc: '', args: []);
  }

  /// `Shared Pool`
  String get sharedPool {
    return Intl.message('Shared Pool', name: 'sharedPool', desc: '', args: []);
  }

  /// `Tennis/Basketball Court`
  String get tennisBasketballCourt {
    return Intl.message(
      'Tennis/Basketball Court',
      name: 'tennisBasketballCourt',
      desc: '',
      args: [],
    );
  }

  /// `Walking/Jogging Trails`
  String get walkingJoggingTrails {
    return Intl.message(
      'Walking/Jogging Trails',
      name: 'walkingJoggingTrails',
      desc: '',
      args: [],
    );
  }

  /// `Dog Park`
  String get dogPark {
    return Intl.message('Dog Park', name: 'dogPark', desc: '', args: []);
  }

  /// `Concierge Service`
  String get conciergeService {
    return Intl.message(
      'Concierge Service',
      name: 'conciergeService',
      desc: '',
      args: [],
    );
  }

  /// `Community Garden`
  String get communityGarden {
    return Intl.message(
      'Community Garden',
      name: 'communityGarden',
      desc: '',
      args: [],
    );
  }

  /// `Event Spaces`
  String get eventSpaces {
    return Intl.message(
      'Event Spaces',
      name: 'eventSpaces',
      desc: '',
      args: [],
    );
  }

  /// `Bike Storage`
  String get bikeStorage {
    return Intl.message(
      'Bike Storage',
      name: 'bikeStorage',
      desc: '',
      args: [],
    );
  }

  /// `Car Charging Stations (EV Charging)`
  String get carChargingStations {
    return Intl.message(
      'Car Charging Stations (EV Charging)',
      name: 'carChargingStations',
      desc: '',
      args: [],
    );
  }

  /// `High-Speed Internet`
  String get highSpeedInternet {
    return Intl.message(
      'High-Speed Internet',
      name: 'highSpeedInternet',
      desc: '',
      args: [],
    );
  }

  /// `Conference Rooms`
  String get conferenceRooms {
    return Intl.message(
      'Conference Rooms',
      name: 'conferenceRooms',
      desc: '',
      args: [],
    );
  }

  /// `Reception Area`
  String get receptionArea {
    return Intl.message(
      'Reception Area',
      name: 'receptionArea',
      desc: '',
      args: [],
    );
  }

  /// `Cafeteria`
  String get cafeteria {
    return Intl.message('Cafeteria', name: 'cafeteria', desc: '', args: []);
  }

  /// `Parking Lot`
  String get parkingLot {
    return Intl.message('Parking Lot', name: 'parkingLot', desc: '', args: []);
  }

  /// `Security Services`
  String get securityServices {
    return Intl.message(
      'Security Services',
      name: 'securityServices',
      desc: '',
      args: [],
    );
  }

  /// `Restrooms`
  String get restrooms {
    return Intl.message('Restrooms', name: 'restrooms', desc: '', args: []);
  }

  /// `Storage Space`
  String get storageSpace {
    return Intl.message(
      'Storage Space',
      name: 'storageSpace',
      desc: '',
      args: [],
    );
  }

  /// `Wheelchair Accessibility`
  String get wheelchairAccessibility {
    return Intl.message(
      'Wheelchair Accessibility',
      name: 'wheelchairAccessibility',
      desc: '',
      args: [],
    );
  }

  /// `Energy-Efficient Appliances`
  String get energyEfficientAppliances {
    return Intl.message(
      'Energy-Efficient Appliances',
      name: 'energyEfficientAppliances',
      desc: '',
      args: [],
    );
  }

  /// `Water-Efficient Fixtures`
  String get waterEfficientFixtures {
    return Intl.message(
      'Water-Efficient Fixtures',
      name: 'waterEfficientFixtures',
      desc: '',
      args: [],
    );
  }

  /// `Green Building Certification (LEED, ENERGY STAR)`
  String get greenBuildingCertification {
    return Intl.message(
      'Green Building Certification (LEED, ENERGY STAR)',
      name: 'greenBuildingCertification',
      desc: '',
      args: [],
    );
  }

  /// `Proximity to Public Transport`
  String get proximityToPublicTransport {
    return Intl.message(
      'Proximity to Public Transport',
      name: 'proximityToPublicTransport',
      desc: '',
      args: [],
    );
  }

  /// `Proximity to Schools`
  String get proximityToSchools {
    return Intl.message(
      'Proximity to Schools',
      name: 'proximityToSchools',
      desc: '',
      args: [],
    );
  }

  /// `Proximity to Shopping Centers`
  String get proximityToShoppingCenters {
    return Intl.message(
      'Proximity to Shopping Centers',
      name: 'proximityToShoppingCenters',
      desc: '',
      args: [],
    );
  }

  /// `Proximity to Hospitals`
  String get proximityToHospitals {
    return Intl.message(
      'Proximity to Hospitals',
      name: 'proximityToHospitals',
      desc: '',
      args: [],
    );
  }

  /// `Proximity to Parks`
  String get proximityToParks {
    return Intl.message(
      'Proximity to Parks',
      name: 'proximityToParks',
      desc: '',
      args: [],
    );
  }

  /// `Noise Reduction Features`
  String get noiseReductionFeatures {
    return Intl.message(
      'Noise Reduction Features',
      name: 'noiseReductionFeatures',
      desc: '',
      args: [],
    );
  }

  /// `No Reviews`
  String get noReviews {
    return Intl.message('No Reviews', name: 'noReviews', desc: '', args: []);
  }

  /// `Be the first to review this property`
  String get beTheFirstToReviewThisProperty {
    return Intl.message(
      'Be the first to review this property',
      name: 'beTheFirstToReviewThisProperty',
      desc: '',
      args: [],
    );
  }

  /// `Categories`
  String get categories {
    return Intl.message('Categories', name: 'categories', desc: '', args: []);
  }

  /// `Construction Companies`
  String get constructionCompanies {
    return Intl.message(
      'Construction Companies',
      name: 'constructionCompanies',
      desc: '',
      args: [],
    );
  }

  /// `Real Estate Offices`
  String get realEstateOffices {
    return Intl.message(
      'Real Estate Offices',
      name: 'realEstateOffices',
      desc: '',
      args: [],
    );
  }

  /// `Pin is incorrect`
  String get pinIsIncorrect {
    return Intl.message(
      'Pin is incorrect',
      name: 'pinIsIncorrect',
      desc: '',
      args: [],
    );
  }

  /// `Skip`
  String get skip {
    return Intl.message('Skip', name: 'skip', desc: '', args: []);
  }

  /// `Bedroom`
  String get bedroom {
    return Intl.message('Bedroom', name: 'bedroom', desc: '', args: []);
  }

  /// `Bathroom`
  String get bathroom {
    return Intl.message('Bathroom', name: 'bathroom', desc: '', args: []);
  }

  /// `Kitchen`
  String get kitchen {
    return Intl.message('Kitchen', name: 'kitchen', desc: '', args: []);
  }

  /// `Living Room`
  String get livingRoom {
    return Intl.message('Living Room', name: 'livingRoom', desc: '', args: []);
  }

  /// `Balcony`
  String get balcony {
    return Intl.message('Balcony', name: 'balcony', desc: '', args: []);
  }

  /// `Ignore`
  String get ignore {
    return Intl.message('Ignore', name: 'ignore', desc: '', args: []);
  }

  /// `Do not show again`
  String get doNotShowAgain {
    return Intl.message(
      'Do not show again',
      name: 'doNotShowAgain',
      desc: '',
      args: [],
    );
  }

  /// `We have collected the maintenance centers for you \nand you are in your place`
  String get weHaveCollectedTheMaintenanceCentersForYou {
    return Intl.message(
      'We have collected the maintenance centers for you \nand you are in your place',
      name: 'weHaveCollectedTheMaintenanceCentersForYou',
      desc: '',
      args: [],
    );
  }

  /// `Are you wasting your time looking for spare parts? \nAt Carak, we have collected the best and most affordable ones for youًً`
  String get areYouWastingYourTimeLookingForSpareParts {
    return Intl.message(
      'Are you wasting your time looking for spare parts? \nAt Carak, we have collected the best and most affordable ones for youًً',
      name: 'areYouWastingYourTimeLookingForSpareParts',
      desc: '',
      args: [],
    );
  }

  /// `Your car broke down? Don't worry, we will take you there`
  String get yourCarBrokeDown {
    return Intl.message(
      'Your car broke down? Don\'t worry, we will take you there',
      name: 'yourCarBrokeDown',
      desc: '',
      args: [],
    );
  }

  /// `Don't let the cost stop you... with Cark, we've fixed it for you`
  String get doNotLetTheCostStopYou {
    return Intl.message(
      'Don\'t let the cost stop you... with Cark, we\'ve fixed it for you',
      name: 'doNotLetTheCostStopYou',
      desc: '',
      args: [],
    );
  }

  /// `Welcome To Carak`
  String get welcomeToCarak {
    return Intl.message(
      'Welcome To Carak',
      name: 'welcomeToCarak',
      desc: '',
      args: [],
    );
  }

  /// `Contact us`
  String get contactUs {
    return Intl.message('Contact us', name: 'contactUs', desc: '', args: []);
  }

  /// `Others`
  String get others {
    return Intl.message('Others', name: 'others', desc: '', args: []);
  }

  /// `Address`
  String get address {
    return Intl.message('Address', name: 'address', desc: '', args: []);
  }

  /// `Whatsapp`
  String get whatsapp {
    return Intl.message('Whatsapp', name: 'whatsapp', desc: '', args: []);
  }

  /// `Search now`
  String get searchNow {
    return Intl.message('Search now', name: 'searchNow', desc: '', args: []);
  }

  /// `Select the type of ad you want to add`
  String get selectTheTypeOfAdYouWantToAdd {
    return Intl.message(
      'Select the type of ad you want to add',
      name: 'selectTheTypeOfAdYouWantToAdd',
      desc: '',
      args: [],
    );
  }

  /// `Normal Ad`
  String get normalAd {
    return Intl.message('Normal Ad', name: 'normalAd', desc: '', args: []);
  }

  /// `Featured Ad`
  String get featuredAd {
    return Intl.message('Featured Ad', name: 'featuredAd', desc: '', args: []);
  }

  /// `Real Estate Company name`
  String get officeName {
    return Intl.message(
      'Real Estate Company name',
      name: 'officeName',
      desc: '',
      args: [],
    );
  }

  /// `Real Estate Company address`
  String get officeAddress {
    return Intl.message(
      'Real Estate Company address',
      name: 'officeAddress',
      desc: '',
      args: [],
    );
  }

  /// `User`
  String get registerAsUser {
    return Intl.message('User', name: 'registerAsUser', desc: '', args: []);
  }

  /// `Real Estate Company`
  String get registerAsOffice {
    return Intl.message(
      'Real Estate Company',
      name: 'registerAsOffice',
      desc: '',
      args: [],
    );
  }

  /// `Call now on Whatsapp`
  String get callNowOnWhatsapp {
    return Intl.message(
      'Call now on Whatsapp',
      name: 'callNowOnWhatsapp',
      desc: '',
      args: [],
    );
  }

  /// `Price`
  String get price {
    return Intl.message('Price', name: 'price', desc: '', args: []);
  }

  /// `No units found`
  String get noUnitsFound {
    return Intl.message(
      'No units found',
      name: 'noUnitsFound',
      desc: '',
      args: [],
    );
  }

  /// `{count, plural, =0 {just now} =1 {1 second ago} other {{count} seconds ago}}`
  String timeAgo(num count) {
    return Intl.plural(
      count,
      zero: 'just now',
      one: '1 second ago',
      other: '$count seconds ago',
      name: 'timeAgo',
      desc: 'Time ago messages with pluralization',
      args: [count],
    );
  }

  /// `{count, plural, =1 {1 minute ago} other {{count} minutes ago}}`
  String timeAgoMinute(num count) {
    return Intl.plural(
      count,
      one: '1 minute ago',
      other: '$count minutes ago',
      name: 'timeAgoMinute',
      desc: '',
      args: [count],
    );
  }

  /// `{count, plural, =1 {1 hour ago} other {{count} hours ago}}`
  String timeAgoHour(num count) {
    return Intl.plural(
      count,
      one: '1 hour ago',
      other: '$count hours ago',
      name: 'timeAgoHour',
      desc: '',
      args: [count],
    );
  }

  /// `{count, plural, =1 {1 day ago} other {{count} days ago}}`
  String timeAgoDay(num count) {
    return Intl.plural(
      count,
      one: '1 day ago',
      other: '$count days ago',
      name: 'timeAgoDay',
      desc: '',
      args: [count],
    );
  }

  /// `Your password changing request was sent to the admins, they will contact you soon`
  String get changePassRequestSuccess {
    return Intl.message(
      'Your password changing request was sent to the admins, they will contact you soon',
      name: 'changePassRequestSuccess',
      desc: '',
      args: [],
    );
  }

  /// `Property description must be added`
  String get propertyDescriptionMustBeAdded {
    return Intl.message(
      'Property description must be added',
      name: 'propertyDescriptionMustBeAdded',
      desc: '',
      args: [],
    );
  }

  /// `Price must be added`
  String get priceMustBeAdded {
    return Intl.message(
      'Price must be added',
      name: 'priceMustBeAdded',
      desc: '',
      args: [],
    );
  }

  /// `Selected Location`
  String get selectedLocation {
    return Intl.message(
      'Selected Location',
      name: 'selectedLocation',
      desc: '',
      args: [],
    );
  }

  /// `Location permission is denied.`
  String get locationPermissionIsDenied {
    return Intl.message(
      'Location permission is denied.',
      name: 'locationPermissionIsDenied',
      desc: '',
      args: [],
    );
  }

  /// `Location service is disabled.`
  String get locationServiceIsDisabled {
    return Intl.message(
      'Location service is disabled.',
      name: 'locationServiceIsDisabled',
      desc: '',
      args: [],
    );
  }

  /// `Property Images`
  String get propertyImages {
    return Intl.message(
      'Property Images',
      name: 'propertyImages',
      desc: '',
      args: [],
    );
  }

  /// `Property Images Must Be Added`
  String get propertyImagesMustBeAdded {
    return Intl.message(
      'Property Images Must Be Added',
      name: 'propertyImagesMustBeAdded',
      desc: '',
      args: [],
    );
  }

  /// `Call`
  String get call {
    return Intl.message('Call', name: 'call', desc: '', args: []);
  }

  /// `Engineering Offices`
  String get engineeringOffices {
    return Intl.message(
      'Engineering Offices',
      name: 'engineeringOffices',
      desc: '',
      args: [],
    );
  }

  /// `Continue as a guest`
  String get continueAsAGuest {
    return Intl.message(
      'Continue as a guest',
      name: 'continueAsAGuest',
      desc: '',
      args: [],
    );
  }

  /// `Select area`
  String get selectArea {
    return Intl.message('Select area', name: 'selectArea', desc: '', args: []);
  }

  /// `Create Ad Form (Individuals)`
  String get createAdFormIndividuals {
    return Intl.message(
      'Create Ad Form (Individuals)',
      name: 'createAdFormIndividuals',
      desc: '',
      args: [],
    );
  }

  /// `Terms of addition`
  String get termsOfAddition {
    return Intl.message(
      'Terms of addition',
      name: 'termsOfAddition',
      desc: '',
      args: [],
    );
  }

  /// `Why do you want to delete this ad?`
  String get whyDoYouWantToDeleteThisAd {
    return Intl.message(
      'Why do you want to delete this ad?',
      name: 'whyDoYouWantToDeleteThisAd',
      desc: '',
      args: [],
    );
  }

  /// `Sold`
  String get sold {
    return Intl.message('Sold', name: 'sold', desc: '', args: []);
  }

  /// `Changed my mind`
  String get changedMyMind {
    return Intl.message(
      'Changed my mind',
      name: 'changedMyMind',
      desc: '',
      args: [],
    );
  }

  /// `Include property-related images only (optional field)`
  String get includePropertyImagesOnly {
    return Intl.message(
      'Include property-related images only (optional field)',
      name: 'includePropertyImagesOnly',
      desc: '',
      args: [],
    );
  }

  /// `Enter the price in the correct format (optional field)`
  String get enterPriceCorrectly {
    return Intl.message(
      'Enter the price in the correct format (optional field)',
      name: 'enterPriceCorrectly',
      desc: '',
      args: [],
    );
  }

  /// `Enter the area, purpose, type, and details`
  String get enterBasicDetails {
    return Intl.message(
      'Enter the area, purpose, type, and details',
      name: 'enterBasicDetails',
      desc: '',
      args: [],
    );
  }

  /// `Select the area, purpose, type, and category accurately`
  String get selectDetailsAccurately {
    return Intl.message(
      'Select the area, purpose, type, and category accurately',
      name: 'selectDetailsAccurately',
      desc: '',
      args: [],
    );
  }

  /// `Mention details such as the area/size`
  String get mentionAreaSize {
    return Intl.message(
      'Mention details such as the area/size',
      name: 'mentionAreaSize',
      desc: '',
      args: [],
    );
  }

  /// `Please write in simple and clear Arabic language`
  String get writeInSimpleArabic {
    return Intl.message(
      'Please write in simple and clear Arabic language',
      name: 'writeInSimpleArabic',
      desc: '',
      args: [],
    );
  }

  /// `Scroll for more`
  String get scrollForMore {
    return Intl.message(
      'Scroll for more',
      name: 'scrollForMore',
      desc: '',
      args: [],
    );
  }

  /// `IQD`
  String get iqd {
    return Intl.message('IQD', name: 'iqd', desc: '', args: []);
  }

  /// `check out this ad https://akark.coddiv.com/product/{productId}`
  String shareLink(Object productId) {
    return Intl.message(
      'check out this ad https://akark.coddiv.com/product/$productId',
      name: 'shareLink',
      desc: '',
      args: [productId],
    );
  }

  /// `Check out this ad`
  String get checkOutThisAd {
    return Intl.message(
      'Check out this ad',
      name: 'checkOutThisAd',
      desc: '',
      args: [],
    );
  }

  /// `Saled`
  String get saled {
    return Intl.message('Saled', name: 'saled', desc: '', args: []);
  }

  /// `Add Image(s)`
  String get addImages {
    return Intl.message('Add Image(s)', name: 'addImages', desc: '', args: []);
  }

  /// `Whatsapp Chat`
  String get whatsappChat {
    return Intl.message(
      'Whatsapp Chat',
      name: 'whatsappChat',
      desc: '',
      args: [],
    );
  }

  /// `Month`
  String get month {
    return Intl.message('Month', name: 'month', desc: '', args: []);
  }

  /// `Featured`
  String get featured {
    return Intl.message('Featured', name: 'featured', desc: '', args: []);
  }

  /// `Hello, I'm interested in your property *{description}* listed at *{price} IQD*. Could you please provide more details? \nhttps://akark.coddiv.com/product/{id}`
  String whatsappMessage(Object description, Object price, Object id) {
    return Intl.message(
      'Hello, I\'m interested in your property *$description* listed at *$price IQD*. Could you please provide more details? \nhttps://akark.coddiv.com/product/$id',
      name: 'whatsappMessage',
      desc: '',
      args: [description, price, id],
    );
  }

  /// `Pending`
  String get pending {
    return Intl.message('Pending', name: 'pending', desc: '', args: []);
  }

  /// `Approved`
  String get approved {
    return Intl.message('Approved', name: 'approved', desc: '', args: []);
  }

  /// `Rejected`
  String get rejected {
    return Intl.message('Rejected', name: 'rejected', desc: '', args: []);
  }

  /// `Notifications`
  String get notifications {
    return Intl.message(
      'Notifications',
      name: 'notifications',
      desc: '',
      args: [],
    );
  }

  /// `You have no notifications yet`
  String get youHaveNoNotificationsYet {
    return Intl.message(
      'You have no notifications yet',
      name: 'youHaveNoNotificationsYet',
      desc: '',
      args: [],
    );
  }

  /// `Region`
  String get region {
    return Intl.message('Region', name: 'region', desc: '', args: []);
  }

  /// `Home`
  String get home {
    return Intl.message('Home', name: 'home', desc: '', args: []);
  }

  /// `Profile`
  String get profile {
    return Intl.message('Profile', name: 'profile', desc: '', args: []);
  }

  /// `Chats`
  String get chats {
    return Intl.message('Chats', name: 'chats', desc: '', args: []);
  }

  /// `Public Auctions`
  String get publicAuctions {
    return Intl.message(
      'Public Auctions',
      name: 'publicAuctions',
      desc: '',
      args: [],
    );
  }

  /// `New Ads`
  String get newAds {
    return Intl.message('New Ads', name: 'newAds', desc: '', args: []);
  }

  /// `Display Ad`
  String get displayAd {
    return Intl.message('Display Ad', name: 'displayAd', desc: '', args: []);
  }

  /// `More`
  String get more {
    return Intl.message('More', name: 'more', desc: '', args: []);
  }

  /// `Join`
  String get join {
    return Intl.message('Join', name: 'join', desc: '', args: []);
  }

  /// `Share`
  String get share {
    return Intl.message('Share', name: 'share', desc: '', args: []);
  }

  /// `Packages`
  String get packages {
    return Intl.message('Packages', name: 'packages', desc: '', args: []);
  }

  /// `Blog`
  String get blog {
    return Intl.message('Blog', name: 'blog', desc: '', args: []);
  }

  /// `Create Ad`
  String get createAd {
    return Intl.message('Create Ad', name: 'createAd', desc: '', args: []);
  }

  /// `Select Ad Type`
  String get selectAdType {
    return Intl.message(
      'Select Ad Type',
      name: 'selectAdType',
      desc: '',
      args: [],
    );
  }

  /// `Buy`
  String get buy {
    return Intl.message('Buy', name: 'buy', desc: '', args: []);
  }

  /// `Auction`
  String get auction {
    return Intl.message('Auction', name: 'auction', desc: '', args: []);
  }

  /// `Trade`
  String get trade {
    return Intl.message('Trade', name: 'trade', desc: '', args: []);
  }

  /// `Ad Title`
  String get adTitle {
    return Intl.message('Ad Title', name: 'adTitle', desc: '', args: []);
  }

  /// `Ad Description`
  String get adDescription {
    return Intl.message(
      'Ad Description',
      name: 'adDescription',
      desc: '',
      args: [],
    );
  }

  /// `Status`
  String get status {
    return Intl.message('Status', name: 'status', desc: '', args: []);
  }

  /// `New`
  String get New {
    return Intl.message('New', name: 'New', desc: '', args: []);
  }

  /// `Used`
  String get used {
    return Intl.message('Used', name: 'used', desc: '', args: []);
  }

  /// `ad`
  String get ad {
    return Intl.message('ad', name: 'ad', desc: '', args: []);
  }

  /// `Select Type`
  String get selectType {
    return Intl.message('Select Type', name: 'selectType', desc: '', args: []);
  }

  /// `cancel`
  String get cancel {
    return Intl.message('cancel', name: 'cancel', desc: '', args: []);
  }

  /// `Create new account`
  String get createNewAccount {
    return Intl.message(
      'Create new account',
      name: 'createNewAccount',
      desc: '',
      args: [],
    );
  }

  /// `compare between items`
  String get compareBetweenItems {
    return Intl.message(
      'compare between items',
      name: 'compareBetweenItems',
      desc: '',
      args: [],
    );
  }

  /// `Please enter OTP`
  String get pleaseEnterOtp {
    return Intl.message(
      'Please enter OTP',
      name: 'pleaseEnterOtp',
      desc: '',
      args: [],
    );
  }

  /// `OTP must be 6 digits`
  String get otpMustBe6Digits {
    return Intl.message(
      'OTP must be 6 digits',
      name: 'otpMustBe6Digits',
      desc: '',
      args: [],
    );
  }

  /// `seconds`
  String get seconds {
    return Intl.message('seconds', name: 'seconds', desc: '', args: []);
  }

  /// `OTP resent successfully`
  String get otpResentSuccessfully {
    return Intl.message(
      'OTP resent successfully',
      name: 'otpResentSuccessfully',
      desc: '',
      args: [],
    );
  }

  /// `Welcome to Carak`
  String get welcome {
    return Intl.message(
      'Welcome to Carak',
      name: 'welcome',
      desc: '',
      args: [],
    );
  }

  /// `Create Account`
  String get create_account {
    return Intl.message(
      'Create Account',
      name: 'create_account',
      desc: '',
      args: [],
    );
  }

  /// `I don't have an account, create one`
  String get no_account {
    return Intl.message(
      'I don\'t have an account, create one',
      name: 'no_account',
      desc: '',
      args: [],
    );
  }

  /// `Email or Mobile Number`
  String get email_or_phone {
    return Intl.message(
      'Email or Mobile Number',
      name: 'email_or_phone',
      desc: '',
      args: [],
    );
  }

  /// `Forgot Password?`
  String get forgot_password {
    return Intl.message(
      'Forgot Password?',
      name: 'forgot_password',
      desc: '',
      args: [],
    );
  }

  /// `Remember Me`
  String get remember_me {
    return Intl.message('Remember Me', name: 'remember_me', desc: '', args: []);
  }

  /// `Reset Password`
  String get reset_password {
    return Intl.message(
      'Reset Password',
      name: 'reset_password',
      desc: '',
      args: [],
    );
  }

  /// `Enter New Password`
  String get new_password {
    return Intl.message(
      'Enter New Password',
      name: 'new_password',
      desc: '',
      args: [],
    );
  }

  /// `Confirm Password`
  String get confirm_password {
    return Intl.message(
      'Confirm Password',
      name: 'confirm_password',
      desc: '',
      args: [],
    );
  }

  /// `Enter OTP Code`
  String get otp_enter {
    return Intl.message(
      'Enter OTP Code',
      name: 'otp_enter',
      desc: '',
      args: [],
    );
  }

  /// `Resend?`
  String get resend {
    return Intl.message('Resend?', name: 'resend', desc: '', args: []);
  }

  /// `Services`
  String get services {
    return Intl.message('Services', name: 'services', desc: '', args: []);
  }

  /// `Service Details`
  String get service_details {
    return Intl.message(
      'Service Details',
      name: 'service_details',
      desc: '',
      args: [],
    );
  }

  /// `Service Price`
  String get service_price {
    return Intl.message(
      'Service Price',
      name: 'service_price',
      desc: '',
      args: [],
    );
  }

  /// `Service Features`
  String get service_features {
    return Intl.message(
      'Service Features',
      name: 'service_features',
      desc: '',
      args: [],
    );
  }

  /// `Payment Details`
  String get payment_details {
    return Intl.message(
      'Payment Details',
      name: 'payment_details',
      desc: '',
      args: [],
    );
  }

  /// `Secure Payment`
  String get secure_payment {
    return Intl.message(
      'Secure Payment',
      name: 'secure_payment',
      desc: '',
      args: [],
    );
  }

  /// `Bank Card Number`
  String get bank_card_number {
    return Intl.message(
      'Bank Card Number',
      name: 'bank_card_number',
      desc: '',
      args: [],
    );
  }

  /// `CVV Code`
  String get cvv_code {
    return Intl.message('CVV Code', name: 'cvv_code', desc: '', args: []);
  }

  /// `Expiry Date`
  String get expiry_date {
    return Intl.message('Expiry Date', name: 'expiry_date', desc: '', args: []);
  }

  /// `Add Coupon Code`
  String get coupon_code {
    return Intl.message(
      'Add Coupon Code',
      name: 'coupon_code',
      desc: '',
      args: [],
    );
  }

  /// `Schedule Order`
  String get schedule_order {
    return Intl.message(
      'Schedule Order',
      name: 'schedule_order',
      desc: '',
      args: [],
    );
  }

  /// `I agree to the Terms & Conditions`
  String get agree_terms {
    return Intl.message(
      'I agree to the Terms & Conditions',
      name: 'agree_terms',
      desc: '',
      args: [],
    );
  }

  /// `Step 1 - Complete Booking`
  String get step1 {
    return Intl.message(
      'Step 1 - Complete Booking',
      name: 'step1',
      desc: '',
      args: [],
    );
  }

  /// `Step 2 - Select Location`
  String get step2 {
    return Intl.message(
      'Step 2 - Select Location',
      name: 'step2',
      desc: '',
      args: [],
    );
  }

  /// `Step 3 - Review Information`
  String get step3 {
    return Intl.message(
      'Step 3 - Review Information',
      name: 'step3',
      desc: '',
      args: [],
    );
  }

  /// `Total Cost`
  String get total_cost {
    return Intl.message('Total Cost', name: 'total_cost', desc: '', args: []);
  }

  /// `Subtotal`
  String get sub_total {
    return Intl.message('Subtotal', name: 'sub_total', desc: '', args: []);
  }

  /// `Service Fee`
  String get service_fee {
    return Intl.message('Service Fee', name: 'service_fee', desc: '', args: []);
  }

  /// `Grand Total (VAT included)`
  String get grand_total {
    return Intl.message(
      'Grand Total (VAT included)',
      name: 'grand_total',
      desc: '',
      args: [],
    );
  }

  /// `How was your experience with us?`
  String get feedback {
    return Intl.message(
      'How was your experience with us?',
      name: 'feedback',
      desc: '',
      args: [],
    );
  }

  /// `Excellent`
  String get excellent {
    return Intl.message('Excellent', name: 'excellent', desc: '', args: []);
  }

  /// `Very Good`
  String get very_good {
    return Intl.message('Very Good', name: 'very_good', desc: '', args: []);
  }

  /// `Good`
  String get good {
    return Intl.message('Good', name: 'good', desc: '', args: []);
  }

  /// `Bad`
  String get bad {
    return Intl.message('Bad', name: 'bad', desc: '', args: []);
  }

  /// `Comment`
  String get comment {
    return Intl.message('Comment', name: 'comment', desc: '', args: []);
  }

  /// `Thank you for your time`
  String get thank_you {
    return Intl.message(
      'Thank you for your time',
      name: 'thank_you',
      desc: '',
      args: [],
    );
  }

  /// `About the App`
  String get about_app {
    return Intl.message('About the App', name: 'about_app', desc: '', args: []);
  }

  /// `Privacy Policy`
  String get privacy_policy {
    return Intl.message(
      'Privacy Policy',
      name: 'privacy_policy',
      desc: '',
      args: [],
    );
  }

  /// `Technical Support`
  String get support {
    return Intl.message(
      'Technical Support',
      name: 'support',
      desc: '',
      args: [],
    );
  }

  /// `Send`
  String get send {
    return Intl.message('Send', name: 'send', desc: '', args: []);
  }

  /// `Back`
  String get back {
    return Intl.message('Back', name: 'back', desc: '', args: []);
  }

  /// `Are you sure you want to exit?`
  String get are_you_sure_exit {
    return Intl.message(
      'Are you sure you want to exit?',
      name: 'are_you_sure_exit',
      desc: '',
      args: [],
    );
  }

  /// `Requests`
  String get requests {
    return Intl.message('Requests', name: 'requests', desc: '', args: []);
  }

  /// `request`
  String get request {
    return Intl.message('request', name: 'request', desc: '', args: []);
  }

  /// `Request Details`
  String get request_details {
    return Intl.message(
      'Request Details',
      name: 'request_details',
      desc: '',
      args: [],
    );
  }

  /// `Store`
  String get store {
    return Intl.message('Store', name: 'store', desc: '', args: []);
  }

  /// `Loading`
  String get loading {
    return Intl.message('Loading', name: 'loading', desc: '', args: []);
  }

  /// `Unknown`
  String get un_known {
    return Intl.message('Unknown', name: 'un_known', desc: '', args: []);
  }

  /// `Maintenance`
  String get maintenance_services {
    return Intl.message(
      'Maintenance',
      name: 'maintenance_services',
      desc: '',
      args: [],
    );
  }

  /// `Emergency services`
  String get emergency_services {
    return Intl.message(
      'Emergency services',
      name: 'emergency_services',
      desc: '',
      args: [],
    );
  }

  /// `Tires and wheels`
  String get tires_and_wheels {
    return Intl.message(
      'Tires and wheels',
      name: 'tires_and_wheels',
      desc: '',
      args: [],
    );
  }

  /// `Spare Parts`
  String get spare_parts {
    return Intl.message('Spare Parts', name: 'spare_parts', desc: '', args: []);
  }

  /// `Tires & Wheels`
  String get tires_wheels {
    return Intl.message(
      'Tires & Wheels',
      name: 'tires_wheels',
      desc: '',
      args: [],
    );
  }

  /// `Technician Services`
  String get technician_services {
    return Intl.message(
      'Technician Services',
      name: 'technician_services',
      desc: '',
      args: [],
    );
  }

  /// `On-Site Service`
  String get on_site_service {
    return Intl.message(
      'On-Site Service',
      name: 'on_site_service',
      desc: '',
      args: [],
    );
  }

  /// `All`
  String get all {
    return Intl.message('All', name: 'all', desc: '', args: []);
  }

  /// `Confirm Order`
  String get confirm_order {
    return Intl.message(
      'Confirm Order',
      name: 'confirm_order',
      desc: '',
      args: [],
    );
  }

  /// `Service Advantages`
  String get service_advantages {
    return Intl.message(
      'Service Advantages',
      name: 'service_advantages',
      desc: '',
      args: [],
    );
  }

  /// `With Cark, you no longer need to worry about tires! We offer high-quality tire replacement, wheel alignment, and wheel alignment services, delivered quickly and efficiently, whether at the center or at your location. You can choose from the best brands, and our technical teams guarantee safe installation and optimal performance for your vehicle, so you can drive with peace of mind.`
  String get service_description {
    return Intl.message(
      'With Cark, you no longer need to worry about tires! We offer high-quality tire replacement, wheel alignment, and wheel alignment services, delivered quickly and efficiently, whether at the center or at your location. You can choose from the best brands, and our technical teams guarantee safe installation and optimal performance for your vehicle, so you can drive with peace of mind.',
      name: 'service_description',
      desc: '',
      args: [],
    );
  }

  /// `First Step`
  String get first_step {
    return Intl.message('First Step', name: 'first_step', desc: '', args: []);
  }

  /// `Complete Booking`
  String get complete_booking {
    return Intl.message(
      'Complete Booking',
      name: 'complete_booking',
      desc: '',
      args: [],
    );
  }

  /// `Request Schedule`
  String get requestSchedule {
    return Intl.message(
      'Request Schedule',
      name: 'requestSchedule',
      desc: '',
      args: [],
    );
  }

  /// `I agree on`
  String get i_agree_on {
    return Intl.message('I agree on', name: 'i_agree_on', desc: '', args: []);
  }

  /// `Terms and Conditions`
  String get terms_and_conditions {
    return Intl.message(
      'Terms and Conditions',
      name: 'terms_and_conditions',
      desc: '',
      args: [],
    );
  }

  /// `Bank Details`
  String get bank_details {
    return Intl.message(
      'Bank Details',
      name: 'bank_details',
      desc: '',
      args: [],
    );
  }

  /// `Card Number`
  String get card_number {
    return Intl.message('Card Number', name: 'card_number', desc: '', args: []);
  }

  /// `CVV`
  String get cvv {
    return Intl.message('CVV', name: 'cvv', desc: '', args: []);
  }

  /// `Add Coupon Code`
  String get add_coupon_code {
    return Intl.message(
      'Add Coupon Code',
      name: 'add_coupon_code',
      desc: '',
      args: [],
    );
  }

  /// `Payment Method`
  String get payment_method {
    return Intl.message(
      'Payment Method',
      name: 'payment_method',
      desc: '',
      args: [],
    );
  }

  /// `Amount reserved via Xescrow`
  String get amount_reserved {
    return Intl.message(
      'Amount reserved via Xescrow',
      name: 'amount_reserved',
      desc: '',
      args: [],
    );
  }

  /// `Meeting takes place between both parties to deliver the product`
  String get meeting_delivery {
    return Intl.message(
      'Meeting takes place between both parties to deliver the product',
      name: 'meeting_delivery',
      desc: '',
      args: [],
    );
  }

  /// `A fee of SAR 3.67 will be deducted from your card to verify it. The amount will be refunded immediately.`
  String get A_fee_of_SAR_will_be_deducted_from_your_card {
    return Intl.message(
      'A fee of SAR 3.67 will be deducted from your card to verify it. The amount will be refunded immediately.',
      name: 'A_fee_of_SAR_will_be_deducted_from_your_card',
      desc: '',
      args: [],
    );
  }

  /// `Start Date`
  String get start_date {
    return Intl.message('Start Date', name: 'start_date', desc: '', args: []);
  }

  /// `End Date`
  String get end_date {
    return Intl.message('End Date', name: 'end_date', desc: '', args: []);
  }

  /// `Start Time`
  String get start_time {
    return Intl.message('Start Time', name: 'start_time', desc: '', args: []);
  }

  /// `End Time`
  String get end_time {
    return Intl.message('End Time', name: 'end_time', desc: '', args: []);
  }

  /// `Second Step`
  String get second_step {
    return Intl.message('Second Step', name: 'second_step', desc: '', args: []);
  }

  /// `Third Step`
  String get third_step {
    return Intl.message('Third Step', name: 'third_step', desc: '', args: []);
  }

  /// `Failed to select location`
  String get failed_to_select_location {
    return Intl.message(
      'Failed to select location',
      name: 'failed_to_select_location',
      desc: '',
      args: [],
    );
  }

  /// `Search`
  String get search_location {
    return Intl.message('Search', name: 'search_location', desc: '', args: []);
  }

  /// `Select Location`
  String get select_location {
    return Intl.message(
      'Select Location',
      name: 'select_location',
      desc: '',
      args: [],
    );
  }

  /// `Data Review`
  String get data_review {
    return Intl.message('Data Review', name: 'data_review', desc: '', args: []);
  }

  /// `Seller Phone`
  String get seller_phone {
    return Intl.message(
      'Seller Phone',
      name: 'seller_phone',
      desc: '',
      args: [],
    );
  }

  /// `Buyer Information`
  String get buyer_information {
    return Intl.message(
      'Buyer Information',
      name: 'buyer_information',
      desc: '',
      args: [],
    );
  }

  /// `Full Name`
  String get full_name {
    return Intl.message('Full Name', name: 'full_name', desc: '', args: []);
  }

  /// `Total Service Cost`
  String get total_service_cost {
    return Intl.message(
      'Total Service Cost',
      name: 'total_service_cost',
      desc: '',
      args: [],
    );
  }

  /// `STC Pay`
  String get stc_pay {
    return Intl.message('STC Pay', name: 'stc_pay', desc: '', args: []);
  }

  /// `Total Service Cost (with VAT)`
  String get total_service_cost_with_vat {
    return Intl.message(
      'Total Service Cost (with VAT)',
      name: 'total_service_cost_with_vat',
      desc: '',
      args: [],
    );
  }

  /// `Service Review`
  String get service_review {
    return Intl.message(
      'Service Review',
      name: 'service_review',
      desc: '',
      args: [],
    );
  }

  /// `Buyer information`
  String get buyerInformation {
    return Intl.message(
      'Buyer information',
      name: 'buyerInformation',
      desc: '',
      args: [],
    );
  }

  /// `Total Cost`
  String get totalCost {
    return Intl.message('Total Cost', name: 'totalCost', desc: '', args: []);
  }

  /// `Grand Total`
  String get grandTotal {
    return Intl.message('Grand Total', name: 'grandTotal', desc: '', args: []);
  }

  /// `Sub Total`
  String get subtotal {
    return Intl.message('Sub Total', name: 'subtotal', desc: '', args: []);
  }

  /// `Service Fee`
  String get serviceFee {
    return Intl.message('Service Fee', name: 'serviceFee', desc: '', args: []);
  }

  /// `Total (VAT)`
  String get totalVat {
    return Intl.message('Total (VAT)', name: 'totalVat', desc: '', args: []);
  }

  /// `How was your experience with us?`
  String get how_was_your_experience_with_us {
    return Intl.message(
      'How was your experience with us?',
      name: 'how_was_your_experience_with_us',
      desc: '',
      args: [],
    );
  }

  /// `Submit`
  String get submit {
    return Intl.message('Submit', name: 'submit', desc: '', args: []);
  }

  /// `Thank you for your time`
  String get thanks_for_time {
    return Intl.message(
      'Thank you for your time',
      name: 'thanks_for_time',
      desc: '',
      args: [],
    );
  }

  /// `Come back`
  String get come_back {
    return Intl.message('Come back', name: 'come_back', desc: '', args: []);
  }

  /// `Personal Details`
  String get personal_details {
    return Intl.message(
      'Personal Details',
      name: 'personal_details',
      desc: '',
      args: [],
    );
  }

  /// `Personal Information`
  String get personal_info {
    return Intl.message(
      'Personal Information',
      name: 'personal_info',
      desc: '',
      args: [],
    );
  }

  /// `Account Settings`
  String get account_settings {
    return Intl.message(
      'Account Settings',
      name: 'account_settings',
      desc: '',
      args: [],
    );
  }

  /// `Auctions`
  String get auctions {
    return Intl.message('Auctions', name: 'auctions', desc: '', args: []);
  }

  /// `Technical Support`
  String get technical_support {
    return Intl.message(
      'Technical Support',
      name: 'technical_support',
      desc: '',
      args: [],
    );
  }

  /// `Terms of Use`
  String get terms_of_use {
    return Intl.message(
      'Terms of Use',
      name: 'terms_of_use',
      desc: '',
      args: [],
    );
  }

  /// `Notifications`
  String get alerts {
    return Intl.message('Notifications', name: 'alerts', desc: '', args: []);
  }

  /// `Updates`
  String get updates {
    return Intl.message('Updates', name: 'updates', desc: '', args: []);
  }

  /// `Change Language`
  String get change_language {
    return Intl.message(
      'Change Language',
      name: 'change_language',
      desc: '',
      args: [],
    );
  }

  /// `Name`
  String get name {
    return Intl.message('Name', name: 'name', desc: '', args: []);
  }

  /// `Phone`
  String get phone {
    return Intl.message('Phone', name: 'phone', desc: '', args: []);
  }

  /// `Leave your message`
  String get leave_your_message {
    return Intl.message(
      'Leave your message',
      name: 'leave_your_message',
      desc: '',
      args: [],
    );
  }

  /// `"Taskora Provider" is a comprehensive app that connects you with a wide range of professional home and technical service providers, all with ease and convenience. Whether you need a plumber, an appliance technician, an electronics expert, or any other service, the app offers a flexible and secure way to book the right service at your preferred time. Ragha Provider aims to simplify your daily life with its user-friendly interface, transparent provider ratings, and real-time order status updates.`
  String get about_app_description {
    return Intl.message(
      '"Taskora Provider" is a comprehensive app that connects you with a wide range of professional home and technical service providers, all with ease and convenience. Whether you need a plumber, an appliance technician, an electronics expert, or any other service, the app offers a flexible and secure way to book the right service at your preferred time. Ragha Provider aims to simplify your daily life with its user-friendly interface, transparent provider ratings, and real-time order status updates.',
      name: 'about_app_description',
      desc: '',
      args: [],
    );
  }

  /// `At Taskura Provider, we respect your privacy and are committed to protecting your personal data. We only collect the information necessary to provide and improve our service, such as your name, phone number, and location. Your information will not be shared with any third parties outside of the service provision context, and it is stored using advanced security systems. By using the application, you agree to this privacy policy, and we will notify you of any future changes to this policy.`
  String get privacy_policy_description {
    return Intl.message(
      'At Taskura Provider, we respect your privacy and are committed to protecting your personal data. We only collect the information necessary to provide and improve our service, such as your name, phone number, and location. Your information will not be shared with any third parties outside of the service provision context, and it is stored using advanced security systems. By using the application, you agree to this privacy policy, and we will notify you of any future changes to this policy.',
      name: 'privacy_policy_description',
      desc: '',
      args: [],
    );
  }

  /// `Orders`
  String get orders {
    return Intl.message('Orders', name: 'orders', desc: '', args: []);
  }

  /// `Order Details`
  String get order_details {
    return Intl.message(
      'Order Details',
      name: 'order_details',
      desc: '',
      args: [],
    );
  }

  /// `Previous Orders`
  String get previous_orders {
    return Intl.message(
      'Previous Orders',
      name: 'previous_orders',
      desc: '',
      args: [],
    );
  }

  /// `Current Orders`
  String get current_orders {
    return Intl.message(
      'Current Orders',
      name: 'current_orders',
      desc: '',
      args: [],
    );
  }

  /// `order_code`
  String get order_code {
    return Intl.message('order_code', name: 'order_code', desc: '', args: []);
  }

  /// `Track Order`
  String get track_order {
    return Intl.message('Track Order', name: 'track_order', desc: '', args: []);
  }

  /// `Quantity`
  String get quantity {
    return Intl.message('Quantity', name: 'quantity', desc: '', args: []);
  }

  /// `Total`
  String get total {
    return Intl.message('Total', name: 'total', desc: '', args: []);
  }

  /// `The order delivery has been accepted`
  String get order_accepted {
    return Intl.message(
      'The order delivery has been accepted',
      name: 'order_accepted',
      desc: '',
      args: [],
    );
  }

  /// `The order is being prepared`
  String get order_pending {
    return Intl.message(
      'The order is being prepared',
      name: 'order_pending',
      desc: '',
      args: [],
    );
  }

  /// `Your order is ready for delivery`
  String get order_ready {
    return Intl.message(
      'Your order is ready for delivery',
      name: 'order_ready',
      desc: '',
      args: [],
    );
  }

  /// `The order has been delivered`
  String get order_delivered {
    return Intl.message(
      'The order has been delivered',
      name: 'order_delivered',
      desc: '',
      args: [],
    );
  }

  /// `Please enter your name`
  String get pleaseEnterYourName {
    return Intl.message(
      'Please enter your name',
      name: 'pleaseEnterYourName',
      desc: '',
      args: [],
    );
  }

  /// `Please enter a valid password`
  String get pleaseEnterAValidPassword {
    return Intl.message(
      'Please enter a valid password',
      name: 'pleaseEnterAValidPassword',
      desc: '',
      args: [],
    );
  }

  /// `Please enter your confirm password`
  String get pleaseEnterYourConfirmPassword {
    return Intl.message(
      'Please enter your confirm password',
      name: 'pleaseEnterYourConfirmPassword',
      desc: '',
      args: [],
    );
  }

  /// `Warning`
  String get warning {
    return Intl.message('Warning', name: 'warning', desc: '', args: []);
  }

  /// `Please accept the terms and conditions`
  String get pleaseAcceptTheTermsAndConditions {
    return Intl.message(
      'Please accept the terms and conditions',
      name: 'pleaseAcceptTheTermsAndConditions',
      desc: '',
      args: [],
    );
  }

  /// `Code Resend Successfully`
  String get codeResend {
    return Intl.message(
      'Code Resend Successfully',
      name: 'codeResend',
      desc: '',
      args: [],
    );
  }

  /// `Code Resend Error`
  String get codeResendError {
    return Intl.message(
      'Code Resend Error',
      name: 'codeResendError',
      desc: '',
      args: [],
    );
  }

  /// `Old Password`
  String get oldPassword {
    return Intl.message(
      'Old Password',
      name: 'oldPassword',
      desc: '',
      args: [],
    );
  }

  /// `CONFIRM PASSWORD`
  String get confirmPassword {
    return Intl.message(
      'CONFIRM PASSWORD',
      name: 'confirmPassword',
      desc: '',
      args: [],
    );
  }

  /// `Please enter your old password`
  String get pleaseEnterYourOldPassword {
    return Intl.message(
      'Please enter your old password',
      name: 'pleaseEnterYourOldPassword',
      desc: '',
      args: [],
    );
  }

  /// `Update`
  String get update {
    return Intl.message('Update', name: 'update', desc: '', args: []);
  }

  /// `Please select your location first`
  String get pleaseSelectYourLocationFirst {
    return Intl.message(
      'Please select your location first',
      name: 'pleaseSelectYourLocationFirst',
      desc: '',
      args: [],
    );
  }

  /// `Products`
  String get products {
    return Intl.message('Products', name: 'products', desc: '', args: []);
  }

  /// `Address Details`
  String get addressDetails {
    return Intl.message(
      'Address Details',
      name: 'addressDetails',
      desc: '',
      args: [],
    );
  }

  /// `Building Number`
  String get buildingNumber {
    return Intl.message(
      'Building Number',
      name: 'buildingNumber',
      desc: '',
      args: [],
    );
  }

  /// `Flat Number`
  String get flatNumber {
    return Intl.message('Flat Number', name: 'flatNumber', desc: '', args: []);
  }

  /// `City`
  String get city {
    return Intl.message('City', name: 'city', desc: '', args: []);
  }

  /// `Post Code`
  String get postCode {
    return Intl.message('Post Code', name: 'postCode', desc: '', args: []);
  }

  /// `Will be Shipped?`
  String get willBeShipped {
    return Intl.message(
      'Will be Shipped?',
      name: 'willBeShipped',
      desc: '',
      args: [],
    );
  }

  /// `Passwords match`
  String get passwordsMatch {
    return Intl.message(
      'Passwords match',
      name: 'passwordsMatch',
      desc: '',
      args: [],
    );
  }

  /// `Name, Email, Phone`
  String get personal_info_subtitle {
    return Intl.message(
      'Name, Email, Phone',
      name: 'personal_info_subtitle',
      desc: '',
      args: [],
    );
  }

  /// `Healthcare ID`
  String get healthcare_id {
    return Intl.message(
      'Healthcare ID',
      name: 'healthcare_id',
      desc: '',
      args: [],
    );
  }

  /// `Medical records & Insurance`
  String get healthcare_id_subtitle {
    return Intl.message(
      'Medical records & Insurance',
      name: 'healthcare_id_subtitle',
      desc: '',
      args: [],
    );
  }

  /// `PREFERENCES`
  String get preferences {
    return Intl.message('PREFERENCES', name: 'preferences', desc: '', args: []);
  }

  /// `ACCOUNT`
  String get account {
    return Intl.message('ACCOUNT', name: 'account', desc: '', args: []);
  }

  /// `SECURITY`
  String get security {
    return Intl.message('SECURITY', name: 'security', desc: '', args: []);
  }

  /// `Dark Mode`
  String get dark_mode {
    return Intl.message('Dark Mode', name: 'dark_mode', desc: '', args: []);
  }

  /// `Privacy & Data`
  String get privacy_data {
    return Intl.message(
      'Privacy & Data',
      name: 'privacy_data',
      desc: '',
      args: [],
    );
  }

  /// `Invite a Friend`
  String get invite_friend {
    return Intl.message(
      'Invite a Friend',
      name: 'invite_friend',
      desc: '',
      args: [],
    );
  }

  /// `Terms and Conditions`
  String get terms_conditions {
    return Intl.message(
      'Terms and Conditions',
      name: 'terms_conditions',
      desc: '',
      args: [],
    );
  }

  /// `Sign Out`
  String get sign_out {
    return Intl.message('Sign Out', name: 'sign_out', desc: '', args: []);
  }

  /// `Enabled`
  String get enabled {
    return Intl.message('Enabled', name: 'enabled', desc: '', args: []);
  }

  /// `Register Account`
  String get registerAccount {
    return Intl.message(
      'Register Account',
      name: 'registerAccount',
      desc: '',
      args: [],
    );
  }

  /// `Join our network of home healthcare services.\nStart by telling us a bit about yourself.`
  String get joinNetwork {
    return Intl.message(
      'Join our network of home healthcare services.\nStart by telling us a bit about yourself.',
      name: 'joinNetwork',
      desc: '',
      args: [],
    );
  }

  /// `Why we need this: Your legal name and contact info are required to verify medical prescriptions and match you with licensed professionals in your area.`
  String get whyNeedThis {
    return Intl.message(
      'Why we need this: Your legal name and contact info are required to verify medical prescriptions and match you with licensed professionals in your area.',
      name: 'whyNeedThis',
      desc: '',
      args: [],
    );
  }

  /// `FULL NAME`
  String get fullName {
    return Intl.message('FULL NAME', name: 'fullName', desc: '', args: []);
  }

  /// `EMAIL ADDRESS`
  String get emailAddress {
    return Intl.message(
      'EMAIL ADDRESS',
      name: 'emailAddress',
      desc: '',
      args: [],
    );
  }

  /// `Create Account`
  String get createAccount {
    return Intl.message(
      'Create Account',
      name: 'createAccount',
      desc: '',
      args: [],
    );
  }

  /// `Already have an account? `
  String get alreadyHaveAccount {
    return Intl.message(
      'Already have an account? ',
      name: 'alreadyHaveAccount',
      desc: '',
      args: [],
    );
  }

  /// `Log in`
  String get logIn {
    return Intl.message('Log in', name: 'logIn', desc: '', args: []);
  }

  /// `OR CONTINUE WITH`
  String get orContinueWith {
    return Intl.message(
      'OR CONTINUE WITH',
      name: 'orContinueWith',
      desc: '',
      args: [],
    );
  }

  /// `Sign up with Apple`
  String get signUpWithApple {
    return Intl.message(
      'Sign up with Apple',
      name: 'signUpWithApple',
      desc: '',
      args: [],
    );
  }

  /// `Sign up with Google`
  String get signUpWithGoogle {
    return Intl.message(
      'Sign up with Google',
      name: 'signUpWithGoogle',
      desc: '',
      args: [],
    );
  }

  /// `Role`
  String get role {
    return Intl.message('Role', name: 'role', desc: '', args: []);
  }

  /// `Patient`
  String get patient {
    return Intl.message('Patient', name: 'patient', desc: '', args: []);
  }

  /// `Doctor`
  String get doctor {
    return Intl.message('Doctor', name: 'doctor', desc: '', args: []);
  }

  /// `Nurse`
  String get nurse {
    return Intl.message('Nurse', name: 'nurse', desc: '', args: []);
  }

  /// `I AM A`
  String get i_am_a {
    return Intl.message('I AM A', name: 'i_am_a', desc: '', args: []);
  }

  /// `GENDER`
  String get gender {
    return Intl.message('GENDER', name: 'gender', desc: '', args: []);
  }

  /// `Male`
  String get male {
    return Intl.message('Male', name: 'male', desc: '', args: []);
  }

  /// `Female`
  String get female {
    return Intl.message('Female', name: 'female', desc: '', args: []);
  }

  /// `DATE OF BIRTH`
  String get dateOfBirth {
    return Intl.message(
      'DATE OF BIRTH',
      name: 'dateOfBirth',
      desc: '',
      args: [],
    );
  }

  /// `Select Role`
  String get selectRole {
    return Intl.message('Select Role', name: 'selectRole', desc: '', args: []);
  }

  /// `Select Gender`
  String get selectGender {
    return Intl.message(
      'Select Gender',
      name: 'selectGender',
      desc: '',
      args: [],
    );
  }

  /// `Select Date`
  String get selectDate {
    return Intl.message('Select Date', name: 'selectDate', desc: '', args: []);
  }

  /// `Record Vitals`
  String get record_vitals {
    return Intl.message(
      'Record Vitals',
      name: 'record_vitals',
      desc: '',
      args: [],
    );
  }

  /// `Clinical Report`
  String get clinical_report {
    return Intl.message(
      'Clinical Report',
      name: 'clinical_report',
      desc: '',
      args: [],
    );
  }

  /// `Save Vitals`
  String get save_vitals {
    return Intl.message('Save Vitals', name: 'save_vitals', desc: '', args: []);
  }

  /// `Submit Clinical Report`
  String get submit_report {
    return Intl.message(
      'Submit Clinical Report',
      name: 'submit_report',
      desc: '',
      args: [],
    );
  }

  /// `Vitals recorded successfully`
  String get vitals_recorded_success {
    return Intl.message(
      'Vitals recorded successfully',
      name: 'vitals_recorded_success',
      desc: '',
      args: [],
    );
  }

  /// `Report submitted successfully`
  String get report_submitted_success {
    return Intl.message(
      'Report submitted successfully',
      name: 'report_submitted_success',
      desc: '',
      args: [],
    );
  }

  /// `Patient Vitals`
  String get patient_vitals {
    return Intl.message(
      'Patient Vitals',
      name: 'patient_vitals',
      desc: '',
      args: [],
    );
  }

  /// `Enter current physiological measurements`
  String get vitals_description {
    return Intl.message(
      'Enter current physiological measurements',
      name: 'vitals_description',
      desc: '',
      args: [],
    );
  }

  /// `Temperature & Blood Pressure`
  String get temp_bp {
    return Intl.message(
      'Temperature & Blood Pressure',
      name: 'temp_bp',
      desc: '',
      args: [],
    );
  }

  /// `Heart & Oxygen`
  String get heart_oxygen {
    return Intl.message(
      'Heart & Oxygen',
      name: 'heart_oxygen',
      desc: '',
      args: [],
    );
  }

  /// `Weight & Glucose`
  String get weight_glucose {
    return Intl.message(
      'Weight & Glucose',
      name: 'weight_glucose',
      desc: '',
      args: [],
    );
  }

  /// `Other Observations`
  String get other_observations {
    return Intl.message(
      'Other Observations',
      name: 'other_observations',
      desc: '',
      args: [],
    );
  }

  /// `Temp (°C)`
  String get temp_celsius_label {
    return Intl.message(
      'Temp (°C)',
      name: 'temp_celsius_label',
      desc: '',
      args: [],
    );
  }

  /// `Systolic`
  String get systolic_label {
    return Intl.message('Systolic', name: 'systolic_label', desc: '', args: []);
  }

  /// `Diastolic`
  String get diastolic_label {
    return Intl.message(
      'Diastolic',
      name: 'diastolic_label',
      desc: '',
      args: [],
    );
  }

  /// `Heart Rate (BPM)`
  String get heart_rate_bpm_label {
    return Intl.message(
      'Heart Rate (BPM)',
      name: 'heart_rate_bpm_label',
      desc: '',
      args: [],
    );
  }

  /// `SpO2`
  String get spo2_label {
    return Intl.message('SpO2', name: 'spo2_label', desc: '', args: []);
  }

  /// `Weight (kg)`
  String get weight_kg_label {
    return Intl.message(
      'Weight (kg)',
      name: 'weight_kg_label',
      desc: '',
      args: [],
    );
  }

  /// `Glucose (mg/dL)`
  String get glucose_mgdl_label {
    return Intl.message(
      'Glucose (mg/dL)',
      name: 'glucose_mgdl_label',
      desc: '',
      args: [],
    );
  }

  /// `Enter any additional notes...`
  String get additional_notes_hint {
    return Intl.message(
      'Enter any additional notes...',
      name: 'additional_notes_hint',
      desc: '',
      args: [],
    );
  }

  /// `Pain Score`
  String get pain_score_label {
    return Intl.message(
      'Pain Score',
      name: 'pain_score_label',
      desc: '',
      args: [],
    );
  }

  /// `NO PAIN`
  String get no_pain_label {
    return Intl.message('NO PAIN', name: 'no_pain_label', desc: '', args: []);
  }

  /// `MODERATE`
  String get moderate_pain_label {
    return Intl.message(
      'MODERATE',
      name: 'moderate_pain_label',
      desc: '',
      args: [],
    );
  }

  /// `WORST PAIN`
  String get worst_pain_label {
    return Intl.message(
      'WORST PAIN',
      name: 'worst_pain_label',
      desc: '',
      args: [],
    );
  }

  /// `Please select a pain score`
  String get pain_score_required {
    return Intl.message(
      'Please select a pain score',
      name: 'pain_score_required',
      desc: '',
      args: [],
    );
  }

  /// `Patient Assessment`
  String get patient_assessment {
    return Intl.message(
      'Patient Assessment',
      name: 'patient_assessment',
      desc: '',
      args: [],
    );
  }

  /// `Document your findings and treatment plan`
  String get report_description {
    return Intl.message(
      'Document your findings and treatment plan',
      name: 'report_description',
      desc: '',
      args: [],
    );
  }

  /// `Chief Complaint`
  String get chief_complaint {
    return Intl.message(
      'Chief Complaint',
      name: 'chief_complaint',
      desc: '',
      args: [],
    );
  }

  /// `History of Present Illness`
  String get history_present_illness {
    return Intl.message(
      'History of Present Illness',
      name: 'history_present_illness',
      desc: '',
      args: [],
    );
  }

  /// `Physical Examination`
  String get physical_examination {
    return Intl.message(
      'Physical Examination',
      name: 'physical_examination',
      desc: '',
      args: [],
    );
  }

  /// `Clinical Findings`
  String get clinical_findings {
    return Intl.message(
      'Clinical Findings',
      name: 'clinical_findings',
      desc: '',
      args: [],
    );
  }

  /// `Assessment / Diagnosis`
  String get assessment_diagnosis {
    return Intl.message(
      'Assessment / Diagnosis',
      name: 'assessment_diagnosis',
      desc: '',
      args: [],
    );
  }

  /// `Treatment Given`
  String get treatment_given {
    return Intl.message(
      'Treatment Given',
      name: 'treatment_given',
      desc: '',
      args: [],
    );
  }

  /// `Follow-up Needed`
  String get follow_up_needed {
    return Intl.message(
      'Follow-up Needed',
      name: 'follow_up_needed',
      desc: '',
      args: [],
    );
  }

  /// `Doctor's Signature (Name)`
  String get doctor_signature {
    return Intl.message(
      'Doctor\'s Signature (Name)',
      name: 'doctor_signature',
      desc: '',
      args: [],
    );
  }

  /// `This field is required`
  String get field_is_required {
    return Intl.message(
      'This field is required',
      name: 'field_is_required',
      desc: '',
      args: [],
    );
  }

  /// `Please select a service first`
  String get select_service_first {
    return Intl.message(
      'Please select a service first',
      name: 'select_service_first',
      desc: '',
      args: [],
    );
  }

  /// `Please enter your address details`
  String get enter_address_details {
    return Intl.message(
      'Please enter your address details',
      name: 'enter_address_details',
      desc: '',
      args: [],
    );
  }

  /// `Booking successful!`
  String get booking_successful {
    return Intl.message(
      'Booking successful!',
      name: 'booking_successful',
      desc: '',
      args: [],
    );
  }

  /// `Home Care`
  String get home_care {
    return Intl.message('Home Care', name: 'home_care', desc: '', args: []);
  }

  /// `Quick Book`
  String get quick_book {
    return Intl.message('Quick Book', name: 'quick_book', desc: '', args: []);
  }

  /// `Clear`
  String get clear {
    return Intl.message('Clear', name: 'clear', desc: '', args: []);
  }

  /// `Address Details`
  String get address_details {
    return Intl.message(
      'Address Details',
      name: 'address_details',
      desc: '',
      args: [],
    );
  }

  /// `Street Name`
  String get street_name {
    return Intl.message('Street Name', name: 'street_name', desc: '', args: []);
  }

  /// `City`
  String get city_hint {
    return Intl.message('City', name: 'city_hint', desc: '', args: []);
  }

  /// `House #`
  String get house_number_hint {
    return Intl.message(
      'House #',
      name: 'house_number_hint',
      desc: '',
      args: [],
    );
  }

  /// `Apart. #`
  String get apartment_number_hint {
    return Intl.message(
      'Apart. #',
      name: 'apartment_number_hint',
      desc: '',
      args: [],
    );
  }

  /// `Code`
  String get code_hint {
    return Intl.message('Code', name: 'code_hint', desc: '', args: []);
  }

  /// `Any special notes or instructions?`
  String get special_notes_hint {
    return Intl.message(
      'Any special notes or instructions?',
      name: 'special_notes_hint',
      desc: '',
      args: [],
    );
  }

  /// `Confirm Quick Booking`
  String get confirm_quick_booking {
    return Intl.message(
      'Confirm Quick Booking',
      name: 'confirm_quick_booking',
      desc: '',
      args: [],
    );
  }

  /// `Welcome Back`
  String get welcome_back {
    return Intl.message(
      'Welcome Back',
      name: 'welcome_back',
      desc: '',
      args: [],
    );
  }

  /// `PLATINUM`
  String get platinum {
    return Intl.message('PLATINUM', name: 'platinum', desc: '', args: []);
  }

  /// `Doctor Visit`
  String get doctor_visit {
    return Intl.message(
      'Doctor Visit',
      name: 'doctor_visit',
      desc: '',
      args: [],
    );
  }

  /// `Nurse Visit`
  String get nurse_visit {
    return Intl.message('Nurse Visit', name: 'nurse_visit', desc: '', args: []);
  }

  /// `Orthopedist`
  String get orthopedist {
    return Intl.message('Orthopedist', name: 'orthopedist', desc: '', args: []);
  }

  /// `Imaging`
  String get imaging {
    return Intl.message('Imaging', name: 'imaging', desc: '', args: []);
  }

  /// `Book Now`
  String get book_now {
    return Intl.message('Book Now', name: 'book_now', desc: '', args: []);
  }

  /// `No services available`
  String get no_services_available {
    return Intl.message(
      'No services available',
      name: 'no_services_available',
      desc: '',
      args: [],
    );
  }

  /// `Service`
  String get service_label {
    return Intl.message('Service', name: 'service_label', desc: '', args: []);
  }

  /// `NIS`
  String get nis_currency {
    return Intl.message('NIS', name: 'nis_currency', desc: '', args: []);
  }

  /// `Health Insurance`
  String get health_insurance {
    return Intl.message(
      'Health Insurance',
      name: 'health_insurance',
      desc: '',
      args: [],
    );
  }

  /// `Simplify your healthcare with integrated\ninsurance coverage tracking.`
  String get health_insurance_desc {
    return Intl.message(
      'Simplify your healthcare with integrated\ninsurance coverage tracking.',
      name: 'health_insurance_desc',
      desc: '',
      args: [],
    );
  }

  /// `ON THE WAY`
  String get on_the_way {
    return Intl.message('ON THE WAY', name: 'on_the_way', desc: '', args: []);
  }

  /// `Nurse {name} is {mins} mins away`
  String nurse_away(Object name, Object mins) {
    return Intl.message(
      'Nurse $name is $mins mins away',
      name: 'nurse_away',
      desc: '',
      args: [name, mins],
    );
  }

  /// `Error`
  String get error_label {
    return Intl.message('Error', name: 'error_label', desc: '', args: []);
  }

  /// `No messages yet`
  String get no_messages_yet {
    return Intl.message(
      'No messages yet',
      name: 'no_messages_yet',
      desc: '',
      args: [],
    );
  }

  /// `SECURE & ENCRYPTED`
  String get secure_encrypted {
    return Intl.message(
      'SECURE & ENCRYPTED',
      name: 'secure_encrypted',
      desc: '',
      args: [],
    );
  }

  /// `Type a message...`
  String get type_message {
    return Intl.message(
      'Type a message...',
      name: 'type_message',
      desc: '',
      args: [],
    );
  }

  /// `Messages`
  String get messages_label {
    return Intl.message('Messages', name: 'messages_label', desc: '', args: []);
  }

  /// `No chats found`
  String get no_chats_found {
    return Intl.message(
      'No chats found',
      name: 'no_chats_found',
      desc: '',
      args: [],
    );
  }

  /// `My Bookings`
  String get my_bookings {
    return Intl.message('My Bookings', name: 'my_bookings', desc: '', args: []);
  }

  /// `Active Bookings`
  String get active_bookings {
    return Intl.message(
      'Active Bookings',
      name: 'active_bookings',
      desc: '',
      args: [],
    );
  }

  /// `Past Bookings`
  String get past_bookings {
    return Intl.message(
      'Past Bookings',
      name: 'past_bookings',
      desc: '',
      args: [],
    );
  }

  /// `No bookings found`
  String get no_bookings_found {
    return Intl.message(
      'No bookings found',
      name: 'no_bookings_found',
      desc: '',
      args: [],
    );
  }

  /// `NORMAL`
  String get normal_priority {
    return Intl.message('NORMAL', name: 'normal_priority', desc: '', args: []);
  }

  /// `Created at`
  String get created_at_label {
    return Intl.message(
      'Created at',
      name: 'created_at_label',
      desc: '',
      args: [],
    );
  }

  /// `Scheduled`
  String get scheduled_label {
    return Intl.message(
      'Scheduled',
      name: 'scheduled_label',
      desc: '',
      args: [],
    );
  }

  /// `Payment`
  String get payment_label {
    return Intl.message('Payment', name: 'payment_label', desc: '', args: []);
  }

  /// `UNPAID`
  String get unpaid_status {
    return Intl.message('UNPAID', name: 'unpaid_status', desc: '', args: []);
  }

  /// `PAID`
  String get paid_status {
    return Intl.message('PAID', name: 'paid_status', desc: '', args: []);
  }

  /// `N/A`
  String get na_value {
    return Intl.message('N/A', name: 'na_value', desc: '', args: []);
  }

  /// `years old`
  String get years_old {
    return Intl.message('years old', name: 'years_old', desc: '', args: []);
  }

  /// `Book Visit`
  String get book_visit {
    return Intl.message('Book Visit', name: 'book_visit', desc: '', args: []);
  }

  /// `Available Services`
  String get available_services {
    return Intl.message(
      'Available Services',
      name: 'available_services',
      desc: '',
      args: [],
    );
  }

  /// `No services available at the moment`
  String get no_services_moment {
    return Intl.message(
      'No services available at the moment',
      name: 'no_services_moment',
      desc: '',
      args: [],
    );
  }

  /// `Service details and assessment`
  String get service_details_assessment {
    return Intl.message(
      'Service details and assessment',
      name: 'service_details_assessment',
      desc: '',
      args: [],
    );
  }

  /// `Booking Total`
  String get booking_total {
    return Intl.message(
      'Booking Total',
      name: 'booking_total',
      desc: '',
      args: [],
    );
  }

  /// `Request Visit`
  String get request_visit {
    return Intl.message(
      'Request Visit',
      name: 'request_visit',
      desc: '',
      args: [],
    );
  }

  /// `Payment processed successfully`
  String get payment_success {
    return Intl.message(
      'Payment processed successfully',
      name: 'payment_success',
      desc: '',
      args: [],
    );
  }

  /// `Requested`
  String get requested_status {
    return Intl.message(
      'Requested',
      name: 'requested_status',
      desc: '',
      args: [],
    );
  }

  /// `Service Information`
  String get service_info {
    return Intl.message(
      'Service Information',
      name: 'service_info',
      desc: '',
      args: [],
    );
  }

  /// `Price`
  String get price_label {
    return Intl.message('Price', name: 'price_label', desc: '', args: []);
  }

  /// `Duration`
  String get duration_label {
    return Intl.message('Duration', name: 'duration_label', desc: '', args: []);
  }

  /// `mins`
  String get mins_label {
    return Intl.message('mins', name: 'mins_label', desc: '', args: []);
  }

  /// `Schedule`
  String get schedule_label {
    return Intl.message('Schedule', name: 'schedule_label', desc: '', args: []);
  }

  /// `Date`
  String get date_label {
    return Intl.message('Date', name: 'date_label', desc: '', args: []);
  }

  /// `Time`
  String get time_label {
    return Intl.message('Time', name: 'time_label', desc: '', args: []);
  }

  /// `Doctor Information`
  String get doctor_info {
    return Intl.message(
      'Doctor Information',
      name: 'doctor_info',
      desc: '',
      args: [],
    );
  }

  /// `No doctor has accepted this visit yet`
  String get no_doctor_accepted {
    return Intl.message(
      'No doctor has accepted this visit yet',
      name: 'no_doctor_accepted',
      desc: '',
      args: [],
    );
  }

  /// `General Practitioner`
  String get general_practitioner {
    return Intl.message(
      'General Practitioner',
      name: 'general_practitioner',
      desc: '',
      args: [],
    );
  }

  /// `Payment Information`
  String get payment_info {
    return Intl.message(
      'Payment Information',
      name: 'payment_info',
      desc: '',
      args: [],
    );
  }

  /// `Patient has not paid yet`
  String get not_paid_yet {
    return Intl.message(
      'Patient has not paid yet',
      name: 'not_paid_yet',
      desc: '',
      args: [],
    );
  }

  /// `Pay Now`
  String get pay_now {
    return Intl.message('Pay Now', name: 'pay_now', desc: '', args: []);
  }

  /// `Complete Payment`
  String get complete_payment {
    return Intl.message(
      'Complete Payment',
      name: 'complete_payment',
      desc: '',
      args: [],
    );
  }

  /// `Payment Checkout`
  String get payment_checkout {
    return Intl.message(
      'Payment Checkout',
      name: 'payment_checkout',
      desc: '',
      args: [],
    );
  }

  /// `Amount`
  String get amount_label {
    return Intl.message('Amount', name: 'amount_label', desc: '', args: []);
  }

  /// `Payment Method`
  String get payment_method_label {
    return Intl.message(
      'Payment Method',
      name: 'payment_method_label',
      desc: '',
      args: [],
    );
  }

  /// `Status`
  String get status_label {
    return Intl.message('Status', name: 'status_label', desc: '', args: []);
  }

  /// `Select Payment Method`
  String get select_payment_method {
    return Intl.message(
      'Select Payment Method',
      name: 'select_payment_method',
      desc: '',
      args: [],
    );
  }

  /// `Card`
  String get card_method {
    return Intl.message('Card', name: 'card_method', desc: '', args: []);
  }

  /// `Pay securely with your credit/debit card`
  String get card_method_desc {
    return Intl.message(
      'Pay securely with your credit/debit card',
      name: 'card_method_desc',
      desc: '',
      args: [],
    );
  }

  /// `Cash`
  String get cash_method {
    return Intl.message('Cash', name: 'cash_method', desc: '', args: []);
  }

  /// `Pay cash to the doctor upon arrival`
  String get cash_method_desc {
    return Intl.message(
      'Pay cash to the doctor upon arrival',
      name: 'cash_method_desc',
      desc: '',
      args: [],
    );
  }

  /// `LOCATION`
  String get location_label {
    return Intl.message('LOCATION', name: 'location_label', desc: '', args: []);
  }

  /// `Notes`
  String get notes_label {
    return Intl.message('Notes', name: 'notes_label', desc: '', args: []);
  }

  /// `Cancel Booking`
  String get cancel_booking {
    return Intl.message(
      'Cancel Booking',
      name: 'cancel_booking',
      desc: '',
      args: [],
    );
  }

  /// `No address provided`
  String get no_address_provided {
    return Intl.message(
      'No address provided',
      name: 'no_address_provided',
      desc: '',
      args: [],
    );
  }

  /// `House`
  String get house_label {
    return Intl.message('House', name: 'house_label', desc: '', args: []);
  }

  /// `Apartment`
  String get apartment_label {
    return Intl.message(
      'Apartment',
      name: 'apartment_label',
      desc: '',
      args: [],
    );
  }

  /// `Gate Code`
  String get gate_code_label {
    return Intl.message(
      'Gate Code',
      name: 'gate_code_label',
      desc: '',
      args: [],
    );
  }

  /// `ACCOUNT & RECORDS`
  String get account_records {
    return Intl.message(
      'ACCOUNT & RECORDS',
      name: 'account_records',
      desc: '',
      args: [],
    );
  }

  /// `Medical Data`
  String get medical_data {
    return Intl.message(
      'Medical Data',
      name: 'medical_data',
      desc: '',
      args: [],
    );
  }

  /// `Family Members`
  String get family_members {
    return Intl.message(
      'Family Members',
      name: 'family_members',
      desc: '',
      args: [],
    );
  }

  /// `Appointments History`
  String get appointments_history {
    return Intl.message(
      'Appointments History',
      name: 'appointments_history',
      desc: '',
      args: [],
    );
  }

  /// `Feedback`
  String get feedback_label {
    return Intl.message('Feedback', name: 'feedback_label', desc: '', args: []);
  }

  /// `Allergies`
  String get allergies_label {
    return Intl.message(
      'Allergies',
      name: 'allergies_label',
      desc: '',
      args: [],
    );
  }

  /// `SUPPORT & LEGAL`
  String get support_legal {
    return Intl.message(
      'SUPPORT & LEGAL',
      name: 'support_legal',
      desc: '',
      args: [],
    );
  }

  /// `App Version`
  String get app_version {
    return Intl.message('App Version', name: 'app_version', desc: '', args: []);
  }

  /// `Schedule`
  String get schedule {
    return Intl.message('Schedule', name: 'schedule', desc: '', args: []);
  }

  /// `Patients`
  String get patients {
    return Intl.message('Patients', name: 'patients', desc: '', args: []);
  }

  /// `Bookings`
  String get bookings {
    return Intl.message('Bookings', name: 'bookings', desc: '', args: []);
  }

  /// `Chat`
  String get chat {
    return Intl.message('Chat', name: 'chat', desc: '', args: []);
  }

  /// `No notifications yet`
  String get no_notifications {
    return Intl.message(
      'No notifications yet',
      name: 'no_notifications',
      desc: '',
      args: [],
    );
  }

  /// `Mark all read`
  String get mark_all_read {
    return Intl.message(
      'Mark all read',
      name: 'mark_all_read',
      desc: '',
      args: [],
    );
  }

  /// `Notification`
  String get notification {
    return Intl.message(
      'Notification',
      name: 'notification',
      desc: '',
      args: [],
    );
  }

  /// `Upcoming Visits`
  String get upcoming_visits {
    return Intl.message(
      'Upcoming Visits',
      name: 'upcoming_visits',
      desc: '',
      args: [],
    );
  }

  /// `Past Appointments`
  String get past_appointments {
    return Intl.message(
      'Past Appointments',
      name: 'past_appointments',
      desc: '',
      args: [],
    );
  }

  /// `Upcoming`
  String get upcoming {
    return Intl.message('Upcoming', name: 'upcoming', desc: '', args: []);
  }

  /// `Past`
  String get past {
    return Intl.message('Past', name: 'past', desc: '', args: []);
  }

  /// `No appointments found`
  String get no_appointments {
    return Intl.message(
      'No appointments found',
      name: 'no_appointments',
      desc: '',
      args: [],
    );
  }

  /// `Completed`
  String get completed_label {
    return Intl.message(
      'Completed',
      name: 'completed_label',
      desc: '',
      args: [],
    );
  }

  /// `Service`
  String get service_default {
    return Intl.message('Service', name: 'service_default', desc: '', args: []);
  }

  /// `Booked on`
  String get booked_on {
    return Intl.message('Booked on', name: 'booked_on', desc: '', args: []);
  }

  /// `Staff`
  String get staff_label {
    return Intl.message('Staff', name: 'staff_label', desc: '', args: []);
  }

  /// `Medical data`
  String get medical_data_title {
    return Intl.message(
      'Medical data',
      name: 'medical_data_title',
      desc: '',
      args: [],
    );
  }

  /// `Normal`
  String get normal_label {
    return Intl.message('Normal', name: 'normal_label', desc: '', args: []);
  }

  /// `High`
  String get high_label {
    return Intl.message('High', name: 'high_label', desc: '', args: []);
  }

  /// `Low`
  String get low_label {
    return Intl.message('Low', name: 'low_label', desc: '', args: []);
  }

  /// `Unit`
  String get unit_label {
    return Intl.message('Unit', name: 'unit_label', desc: '', args: []);
  }

  /// `Feedback submitted successfully`
  String get feedback_submitted {
    return Intl.message(
      'Feedback submitted successfully',
      name: 'feedback_submitted',
      desc: '',
      args: [],
    );
  }

  /// `No feedback yet`
  String get no_feedback_yet {
    return Intl.message(
      'No feedback yet',
      name: 'no_feedback_yet',
      desc: '',
      args: [],
    );
  }

  /// `Feedback`
  String get feedback_title {
    return Intl.message('Feedback', name: 'feedback_title', desc: '', args: []);
  }

  /// `No feedback available.`
  String get no_feedback_available {
    return Intl.message(
      'No feedback available.',
      name: 'no_feedback_available',
      desc: '',
      args: [],
    );
  }

  /// `By`
  String get by_label {
    return Intl.message('By', name: 'by_label', desc: '', args: []);
  }

  /// `Rate Your Experience`
  String get rate_experience {
    return Intl.message(
      'Rate Your Experience',
      name: 'rate_experience',
      desc: '',
      args: [],
    );
  }

  /// `Your Comment`
  String get your_comment {
    return Intl.message(
      'Your Comment',
      name: 'your_comment',
      desc: '',
      args: [],
    );
  }

  /// `Tell us more...`
  String get tell_us_more {
    return Intl.message(
      'Tell us more...',
      name: 'tell_us_more',
      desc: '',
      args: [],
    );
  }

  /// `Submit Feedback`
  String get submit_feedback {
    return Intl.message(
      'Submit Feedback',
      name: 'submit_feedback',
      desc: '',
      args: [],
    );
  }

  /// `Invitation sent successfully!`
  String get invitation_sent {
    return Intl.message(
      'Invitation sent successfully!',
      name: 'invitation_sent',
      desc: '',
      args: [],
    );
  }

  /// `Share the love, get rewards`
  String get share_love {
    return Intl.message(
      'Share the love, get rewards',
      name: 'share_love',
      desc: '',
      args: [],
    );
  }

  /// `Invite your friends to join and you both get $10 credit when they make their first purchase.`
  String get invite_friends_desc {
    return Intl.message(
      'Invite your friends to join and you both get \$10 credit when they make their first purchase.',
      name: 'invite_friends_desc',
      desc: '',
      args: [],
    );
  }

  /// `Terms and conditions apply. Rewards are credited after your friend's first successful transaction of $50 or more.`
  String get terms_apply {
    return Intl.message(
      'Terms and conditions apply. Rewards are credited after your friend\'s first successful transaction of \$50 or more.',
      name: 'terms_apply',
      desc: '',
      args: [],
    );
  }

  /// `FRIEND'S PHONE NUMBER`
  String get friends_phone {
    return Intl.message(
      'FRIEND\'S PHONE NUMBER',
      name: 'friends_phone',
      desc: '',
      args: [],
    );
  }

  /// `Enter phone number (e.g. +201...)`
  String get enter_phone_hint {
    return Intl.message(
      'Enter phone number (e.g. +201...)',
      name: 'enter_phone_hint',
      desc: '',
      args: [],
    );
  }

  /// `Please enter a phone number`
  String get enter_phone_error {
    return Intl.message(
      'Please enter a phone number',
      name: 'enter_phone_error',
      desc: '',
      args: [],
    );
  }

  /// `Invite Friends`
  String get invite_friends_title {
    return Intl.message(
      'Invite Friends',
      name: 'invite_friends_title',
      desc: '',
      args: [],
    );
  }

  /// `YOUR REFERRAL CODE`
  String get referral_code_label {
    return Intl.message(
      'YOUR REFERRAL CODE',
      name: 'referral_code_label',
      desc: '',
      args: [],
    );
  }

  /// `Referral code copied!`
  String get referral_code_copied {
    return Intl.message(
      'Referral code copied!',
      name: 'referral_code_copied',
      desc: '',
      args: [],
    );
  }

  /// `Email`
  String get email_label {
    return Intl.message('Email', name: 'email_label', desc: '', args: []);
  }

  /// `WhatsApp`
  String get whatsapp_label {
    return Intl.message('WhatsApp', name: 'whatsapp_label', desc: '', args: []);
  }

  /// `Address`
  String get address_label {
    return Intl.message('Address', name: 'address_label', desc: '', args: []);
  }

  /// `How can we help you?`
  String get how_can_we_help {
    return Intl.message(
      'How can we help you?',
      name: 'how_can_we_help',
      desc: '',
      args: [],
    );
  }

  /// `We're here to assist you with any questions or concerns you may have.`
  String get assist_desc {
    return Intl.message(
      'We\'re here to assist you with any questions or concerns you may have.',
      name: 'assist_desc',
      desc: '',
      args: [],
    );
  }

  /// `Privacy Policy`
  String get privacy_policy_title {
    return Intl.message(
      'Privacy Policy',
      name: 'privacy_policy_title',
      desc: '',
      args: [],
    );
  }

  /// `OFFICIAL DOCUMENT`
  String get official_doc {
    return Intl.message(
      'OFFICIAL DOCUMENT',
      name: 'official_doc',
      desc: '',
      args: [],
    );
  }

  /// `ACTIVE`
  String get active_label {
    return Intl.message('ACTIVE', name: 'active_label', desc: '', args: []);
  }

  /// `Compliance Version 4.2.0 • Last updated: October 24, 2023`
  String get compliance_version {
    return Intl.message(
      'Compliance Version 4.2.0 • Last updated: October 24, 2023',
      name: 'compliance_version',
      desc: '',
      args: [],
    );
  }

  /// `Your Privacy Matters`
  String get privacy_matters {
    return Intl.message(
      'Your Privacy Matters',
      name: 'privacy_matters',
      desc: '',
      args: [],
    );
  }

  /// `We value the trust you place in us when you share your personal data. This policy explains how we collect, use, and protect your information across our services.`
  String get privacy_desc {
    return Intl.message(
      'We value the trust you place in us when you share your personal data. This policy explains how we collect, use, and protect your information across our services.',
      name: 'privacy_desc',
      desc: '',
      args: [],
    );
  }

  /// `Data Collection`
  String get data_collection_title {
    return Intl.message(
      'Data Collection',
      name: 'data_collection_title',
      desc: '',
      args: [],
    );
  }

  /// `We collect information you provide directly to us when you create an account, update your profile, or communicate with us. This may include:\n\n• Identity data (Name, username, or similar identifier)\n• Contact data (Email address, billing address, telephone number)\n• Technical data (IP address, login data, browser type and version)`
  String get data_collection_content {
    return Intl.message(
      'We collect information you provide directly to us when you create an account, update your profile, or communicate with us. This may include:\n\n• Identity data (Name, username, or similar identifier)\n• Contact data (Email address, billing address, telephone number)\n• Technical data (IP address, login data, browser type and version)',
      name: 'data_collection_content',
      desc: '',
      args: [],
    );
  }

  /// `How We Use Your Data`
  String get how_we_use_data_title {
    return Intl.message(
      'How We Use Your Data',
      name: 'how_we_use_data_title',
      desc: '',
      args: [],
    );
  }

  /// `We only use your personal data when the law allows us to. Most commonly, we use your data in the following circumstances:`
  String get how_we_use_data_content {
    return Intl.message(
      'We only use your personal data when the law allows us to. Most commonly, we use your data in the following circumstances:',
      name: 'how_we_use_data_content',
      desc: '',
      args: [],
    );
  }

  /// `Service Delivery`
  String get service_delivery_title {
    return Intl.message(
      'Service Delivery',
      name: 'service_delivery_title',
      desc: '',
      args: [],
    );
  }

  /// `To manage your registration and provide the core features of our platform.`
  String get service_delivery_desc {
    return Intl.message(
      'To manage your registration and provide the core features of our platform.',
      name: 'service_delivery_desc',
      desc: '',
      args: [],
    );
  }

  /// `Personalization`
  String get personalization_title {
    return Intl.message(
      'Personalization',
      name: 'personalization_title',
      desc: '',
      args: [],
    );
  }

  /// `To tailor content and recommendations based on your preferences.`
  String get personalization_desc {
    return Intl.message(
      'To tailor content and recommendations based on your preferences.',
      name: 'personalization_desc',
      desc: '',
      args: [],
    );
  }

  /// `Data Security`
  String get data_security_title {
    return Intl.message(
      'Data Security',
      name: 'data_security_title',
      desc: '',
      args: [],
    );
  }

  /// `We have put in place appropriate security measures to prevent your personal data from being accidentally lost, used, or accessed in an unauthorized way. We limit access to your personal data to those employees, agents, and contractors who have a business need to know.`
  String get data_security_content {
    return Intl.message(
      'We have put in place appropriate security measures to prevent your personal data from being accidentally lost, used, or accessed in an unauthorized way. We limit access to your personal data to those employees, agents, and contractors who have a business need to know.',
      name: 'data_security_content',
      desc: '',
      args: [],
    );
  }

  /// `All data is encrypted in transit and at rest using industry-standard AES-256 protocols.`
  String get encryption_desc {
    return Intl.message(
      'All data is encrypted in transit and at rest using industry-standard AES-256 protocols.',
      name: 'encryption_desc',
      desc: '',
      args: [],
    );
  }

  /// `Your Legal Rights`
  String get legal_rights_title {
    return Intl.message(
      'Your Legal Rights',
      name: 'legal_rights_title',
      desc: '',
      args: [],
    );
  }

  /// `Under certain circumstances, you have rights under data protection laws in relation to your personal data, including the right to request access, correction, erasure, or restriction of processing.`
  String get legal_rights_content {
    return Intl.message(
      'Under certain circumstances, you have rights under data protection laws in relation to your personal data, including the right to request access, correction, erasure, or restriction of processing.',
      name: 'legal_rights_content',
      desc: '',
      args: [],
    );
  }

  /// `Request Data Export`
  String get request_export {
    return Intl.message(
      'Request Data Export',
      name: 'request_export',
      desc: '',
      args: [],
    );
  }

  /// `Questions about this policy?`
  String get policy_questions {
    return Intl.message(
      'Questions about this policy?',
      name: 'policy_questions',
      desc: '',
      args: [],
    );
  }

  /// `Legal Agreements`
  String get legal_agreements {
    return Intl.message(
      'Legal Agreements',
      name: 'legal_agreements',
      desc: '',
      args: [],
    );
  }

  /// `Terms of Service`
  String get terms_of_service {
    return Intl.message(
      'Terms of Service',
      name: 'terms_of_service',
      desc: '',
      args: [],
    );
  }

  /// `Last Updated: October 24, 2023`
  String get last_updated_legal {
    return Intl.message(
      'Last Updated: October 24, 2023',
      name: 'last_updated_legal',
      desc: '',
      args: [],
    );
  }

  /// `Welcome to our medical services platform. Please read these terms and conditions carefully. By accessing our services, you acknowledge that you have read, understood, and agreed to be legally bound by the terms outlined in this agreement.`
  String get welcome_legal {
    return Intl.message(
      'Welcome to our medical services platform. Please read these terms and conditions carefully. By accessing our services, you acknowledge that you have read, understood, and agreed to be legally bound by the terms outlined in this agreement.',
      name: 'welcome_legal',
      desc: '',
      args: [],
    );
  }

  /// `Medical Disclaimer`
  String get medical_disclaimer_title {
    return Intl.message(
      'Medical Disclaimer',
      name: 'medical_disclaimer_title',
      desc: '',
      args: [],
    );
  }

  /// `The content provided is for informational purposes only. It is not intended as a substitute for professional medical advice, diagnosis, or treatment. Always consult with a qualified healthcare provider regarding your specific medical conditions. Never disregard professional medical advice because of something you have read on this platform.`
  String get medical_disclaimer_content {
    return Intl.message(
      'The content provided is for informational purposes only. It is not intended as a substitute for professional medical advice, diagnosis, or treatment. Always consult with a qualified healthcare provider regarding your specific medical conditions. Never disregard professional medical advice because of something you have read on this platform.',
      name: 'medical_disclaimer_content',
      desc: '',
      args: [],
    );
  }

  /// `Privacy & Data Security`
  String get privacy_security_title {
    return Intl.message(
      'Privacy & Data Security',
      name: 'privacy_security_title',
      desc: '',
      args: [],
    );
  }

  /// `Your privacy is important to us. We use industry-standard encryption to protect your data. By using this service, you agree to our data collection practices as outlined in our Privacy Policy.`
  String get privacy_security_content {
    return Intl.message(
      'Your privacy is important to us. We use industry-standard encryption to protect your data. By using this service, you agree to our data collection practices as outlined in our Privacy Policy.',
      name: 'privacy_security_content',
      desc: '',
      args: [],
    );
  }

  /// `Telehealth Consent`
  String get telehealth_consent_title {
    return Intl.message(
      'Telehealth Consent',
      name: 'telehealth_consent_title',
      desc: '',
      args: [],
    );
  }

  /// `By using our telehealth services, you acknowledge the limitations of remote consultation and consent to receive care via electronic communication channels.`
  String get telehealth_consent_content {
    return Intl.message(
      'By using our telehealth services, you acknowledge the limitations of remote consultation and consent to receive care via electronic communication channels.',
      name: 'telehealth_consent_content',
      desc: '',
      args: [],
    );
  }

  /// `User Responsibilities`
  String get user_resp_title {
    return Intl.message(
      'User Responsibilities',
      name: 'user_resp_title',
      desc: '',
      args: [],
    );
  }

  /// `You are responsible for providing accurate medical history and following the guidance provided by the healthcare professionals on the platform.`
  String get user_resp_content {
    return Intl.message(
      'You are responsible for providing accurate medical history and following the guidance provided by the healthcare professionals on the platform.',
      name: 'user_resp_content',
      desc: '',
      args: [],
    );
  }

  /// `Liability & Indemnity`
  String get liability_indemnity_title {
    return Intl.message(
      'Liability & Indemnity',
      name: 'liability_indemnity_title',
      desc: '',
      args: [],
    );
  }

  /// `The platform is not liable for outcomes resulting from inaccurate information provided by the user or technical failures beyond our control.`
  String get liability_indemnity_content {
    return Intl.message(
      'The platform is not liable for outcomes resulting from inaccurate information provided by the user or technical failures beyond our control.',
      name: 'liability_indemnity_content',
      desc: '',
      args: [],
    );
  }

  /// `I confirm that I have read and agree to the `
  String get confirm_read {
    return Intl.message(
      'I confirm that I have read and agree to the ',
      name: 'confirm_read',
      desc: '',
      args: [],
    );
  }

  /// ` and `
  String get and {
    return Intl.message(' and ', name: 'and', desc: '', args: []);
  }

  /// `Download PDF`
  String get download_pdf {
    return Intl.message(
      'Download PDF',
      name: 'download_pdf',
      desc: '',
      args: [],
    );
  }

  /// `Accept and Continue`
  String get accept_continue {
    return Intl.message(
      'Accept and Continue',
      name: 'accept_continue',
      desc: '',
      args: [],
    );
  }

  /// `Please sign in to access your healthcare\ndashboard.`
  String get sign_in_desc {
    return Intl.message(
      'Please sign in to access your healthcare\ndashboard.',
      name: 'sign_in_desc',
      desc: '',
      args: [],
    );
  }

  /// `PHONE NUMBER`
  String get phone_number_label {
    return Intl.message(
      'PHONE NUMBER',
      name: 'phone_number_label',
      desc: '',
      args: [],
    );
  }

  /// `Please enter your phone number`
  String get please_enter_phone {
    return Intl.message(
      'Please enter your phone number',
      name: 'please_enter_phone',
      desc: '',
      args: [],
    );
  }

  /// `PASSWORD`
  String get password_label {
    return Intl.message('PASSWORD', name: 'password_label', desc: '', args: []);
  }

  /// `Forgot Password?`
  String get forgot_password_q {
    return Intl.message(
      'Forgot Password?',
      name: 'forgot_password_q',
      desc: '',
      args: [],
    );
  }

  /// `Enter your password`
  String get enter_password_hint {
    return Intl.message(
      'Enter your password',
      name: 'enter_password_hint',
      desc: '',
      args: [],
    );
  }

  /// `Please enter your password`
  String get please_enter_password {
    return Intl.message(
      'Please enter your password',
      name: 'please_enter_password',
      desc: '',
      args: [],
    );
  }

  /// `Login`
  String get login_button {
    return Intl.message('Login', name: 'login_button', desc: '', args: []);
  }

  /// `OR`
  String get or_label {
    return Intl.message('OR', name: 'or_label', desc: '', args: []);
  }

  /// `Continue with Apple`
  String get continue_apple {
    return Intl.message(
      'Continue with Apple',
      name: 'continue_apple',
      desc: '',
      args: [],
    );
  }

  /// `Continue with Google`
  String get continue_google {
    return Intl.message(
      'Continue with Google',
      name: 'continue_google',
      desc: '',
      args: [],
    );
  }

  /// `Don't have an account? `
  String get dont_have_account {
    return Intl.message(
      'Don\'t have an account? ',
      name: 'dont_have_account',
      desc: '',
      args: [],
    );
  }

  /// `Sign Up`
  String get sign_up {
    return Intl.message('Sign Up', name: 'sign_up', desc: '', args: []);
  }

  /// `HIPAA COMPLIANT • SECURE LOGIN`
  String get hipaa_secure {
    return Intl.message(
      'HIPAA COMPLIANT • SECURE LOGIN',
      name: 'hipaa_secure',
      desc: '',
      args: [],
    );
  }

  /// `Register Account`
  String get register_account {
    return Intl.message(
      'Register Account',
      name: 'register_account',
      desc: '',
      args: [],
    );
  }

  /// `Join our healthcare network and start managing your health journey today.`
  String get join_network {
    return Intl.message(
      'Join our healthcare network and start managing your health journey today.',
      name: 'join_network',
      desc: '',
      args: [],
    );
  }

  /// `Address & payment`
  String get register_location_payment_title {
    return Intl.message(
      'Address & payment',
      name: 'register_location_payment_title',
      desc: '',
      args: [],
    );
  }

  /// `Help us reach you for home visits and save your preferred payment method.`
  String get register_location_payment_subtitle {
    return Intl.message(
      'Help us reach you for home visits and save your preferred payment method.',
      name: 'register_location_payment_subtitle',
      desc: '',
      args: [],
    );
  }

  /// `You can complete this later from Settings → Personal info.`
  String get register_complete_later_hint {
    return Intl.message(
      'You can complete this later from Settings → Personal info.',
      name: 'register_complete_later_hint',
      desc: '',
      args: [],
    );
  }

  /// `Location saved`
  String get location_saved {
    return Intl.message(
      'Location saved',
      name: 'location_saved',
      desc: '',
      args: [],
    );
  }

  /// `We collect this information to ensure you receive the most accurate and personalized medical care possible.`
  String get why_need_this {
    return Intl.message(
      'We collect this information to ensure you receive the most accurate and personalized medical care possible.',
      name: 'why_need_this',
      desc: '',
      args: [],
    );
  }

  /// `Please enter your name`
  String get please_enter_name {
    return Intl.message(
      'Please enter your name',
      name: 'please_enter_name',
      desc: '',
      args: [],
    );
  }

  /// `ID Number`
  String get id_number {
    return Intl.message('ID Number', name: 'id_number', desc: '', args: []);
  }

  /// `Please enter your ID number`
  String get please_enter_id_number {
    return Intl.message(
      'Please enter your ID number',
      name: 'please_enter_id_number',
      desc: '',
      args: [],
    );
  }

  /// `Confirm Location`
  String get confirm_location {
    return Intl.message(
      'Confirm Location',
      name: 'confirm_location',
      desc: '',
      args: [],
    );
  }

  /// `Loading address...`
  String get loading_address {
    return Intl.message(
      'Loading address...',
      name: 'loading_address',
      desc: '',
      args: [],
    );
  }

  /// `No saved locations found`
  String get no_saved_locations_found {
    return Intl.message(
      'No saved locations found',
      name: 'no_saved_locations_found',
      desc: '',
      args: [],
    );
  }

  /// `Add New Location`
  String get add_new_location {
    return Intl.message(
      'Add New Location',
      name: 'add_new_location',
      desc: '',
      args: [],
    );
  }

  /// `Please select a saved location to proceed`
  String get please_select_saved_location {
    return Intl.message(
      'Please select a saved location to proceed',
      name: 'please_select_saved_location',
      desc: '',
      args: [],
    );
  }

  /// `Email Address`
  String get email_address {
    return Intl.message(
      'Email Address',
      name: 'email_address',
      desc: '',
      args: [],
    );
  }

  /// `Please enter your email`
  String get please_enter_email {
    return Intl.message(
      'Please enter your email',
      name: 'please_enter_email',
      desc: '',
      args: [],
    );
  }

  /// `Please enter a valid email`
  String get please_enter_valid_email {
    return Intl.message(
      'Please enter a valid email',
      name: 'please_enter_valid_email',
      desc: '',
      args: [],
    );
  }

  /// `Date of Birth`
  String get date_of_birth {
    return Intl.message(
      'Date of Birth',
      name: 'date_of_birth',
      desc: '',
      args: [],
    );
  }

  /// `Please select your date of birth`
  String get select_date {
    return Intl.message(
      'Please select your date of birth',
      name: 'select_date',
      desc: '',
      args: [],
    );
  }

  /// `Please confirm your password`
  String get please_confirm_password {
    return Intl.message(
      'Please confirm your password',
      name: 'please_confirm_password',
      desc: '',
      args: [],
    );
  }

  /// `Passwords do not match`
  String get passwords_dont_match {
    return Intl.message(
      'Passwords do not match',
      name: 'passwords_dont_match',
      desc: '',
      args: [],
    );
  }

  /// `Already have an account? `
  String get already_have_account {
    return Intl.message(
      'Already have an account? ',
      name: 'already_have_account',
      desc: '',
      args: [],
    );
  }

  /// `Log In`
  String get log_in {
    return Intl.message('Log In', name: 'log_in', desc: '', args: []);
  }

  /// `OR CONTINUE WITH`
  String get or_continue_with {
    return Intl.message(
      'OR CONTINUE WITH',
      name: 'or_continue_with',
      desc: '',
      args: [],
    );
  }

  /// `Sign Up with Apple`
  String get sign_up_apple {
    return Intl.message(
      'Sign Up with Apple',
      name: 'sign_up_apple',
      desc: '',
      args: [],
    );
  }

  /// `Sign Up with Google`
  String get sign_up_google {
    return Intl.message(
      'Sign Up with Google',
      name: 'sign_up_google',
      desc: '',
      args: [],
    );
  }

  /// `Unpaid`
  String get unpaid {
    return Intl.message('Unpaid', name: 'unpaid', desc: '', args: []);
  }

  /// `Paid`
  String get paid {
    return Intl.message('Paid', name: 'paid', desc: '', args: []);
  }

  /// `GOLD MEMBER`
  String get gold_member {
    return Intl.message('GOLD MEMBER', name: 'gold_member', desc: '', args: []);
  }

  /// `Member since {date}`
  String member_since(Object date) {
    return Intl.message(
      'Member since $date',
      name: 'member_since',
      desc: '',
      args: [date],
    );
  }

  /// `Are you sure you want to logout?`
  String get logout_confirm {
    return Intl.message(
      'Are you sure you want to logout?',
      name: 'logout_confirm',
      desc: '',
      args: [],
    );
  }

  /// `Family Members`
  String get family_members_label {
    return Intl.message(
      'Family Members',
      name: 'family_members_label',
      desc: '',
      args: [],
    );
  }

  /// `No members added yet`
  String get no_members_added {
    return Intl.message(
      'No members added yet',
      name: 'no_members_added',
      desc: '',
      args: [],
    );
  }

  /// `Add family members to manage their health`
  String get add_family_desc {
    return Intl.message(
      'Add family members to manage their health',
      name: 'add_family_desc',
      desc: '',
      args: [],
    );
  }

  /// `Add First Member`
  String get add_first_member {
    return Intl.message(
      'Add First Member',
      name: 'add_first_member',
      desc: '',
      args: [],
    );
  }

  /// `Your Family`
  String get your_family {
    return Intl.message('Your Family', name: 'your_family', desc: '', args: []);
  }

  /// `Manage health profiles and appointments`
  String get manage_health_profiles {
    return Intl.message(
      'Manage health profiles and appointments',
      name: 'manage_health_profiles',
      desc: '',
      args: [],
    );
  }

  /// `See Details`
  String get see_details {
    return Intl.message('See Details', name: 'see_details', desc: '', args: []);
  }

  /// `Add Another Member`
  String get add_another_member {
    return Intl.message(
      'Add Another Member',
      name: 'add_another_member',
      desc: '',
      args: [],
    );
  }

  /// `Family member removed successfully`
  String get member_removed_success {
    return Intl.message(
      'Family member removed successfully',
      name: 'member_removed_success',
      desc: '',
      args: [],
    );
  }

  /// `CONTACT & MEDICAL`
  String get contact_medical {
    return Intl.message(
      'CONTACT & MEDICAL',
      name: 'contact_medical',
      desc: '',
      args: [],
    );
  }

  /// `Edit Member Details`
  String get edit_member_details {
    return Intl.message(
      'Edit Member Details',
      name: 'edit_member_details',
      desc: '',
      args: [],
    );
  }

  /// `Remove Member`
  String get remove_member {
    return Intl.message(
      'Remove Member',
      name: 'remove_member',
      desc: '',
      args: [],
    );
  }

  /// `Are you sure you want to remove {name} from your family list?`
  String remove_member_confirm(Object name) {
    return Intl.message(
      'Are you sure you want to remove $name from your family list?',
      name: 'remove_member_confirm',
      desc: '',
      args: [name],
    );
  }

  /// `Remove`
  String get remove {
    return Intl.message('Remove', name: 'remove', desc: '', args: []);
  }

  /// `Member Details`
  String get member_details {
    return Intl.message(
      'Member Details',
      name: 'member_details',
      desc: '',
      args: [],
    );
  }

  /// `Please select date of birth`
  String get select_dob {
    return Intl.message(
      'Please select date of birth',
      name: 'select_dob',
      desc: '',
      args: [],
    );
  }

  /// `Please select relationship`
  String get select_relationship {
    return Intl.message(
      'Please select relationship',
      name: 'select_relationship',
      desc: '',
      args: [],
    );
  }

  /// `Please select blood type`
  String get select_blood_type {
    return Intl.message(
      'Please select blood type',
      name: 'select_blood_type',
      desc: '',
      args: [],
    );
  }

  /// `Family member added successfully`
  String get member_added_success {
    return Intl.message(
      'Family member added successfully',
      name: 'member_added_success',
      desc: '',
      args: [],
    );
  }

  /// `Family member updated successfully`
  String get member_updated_success {
    return Intl.message(
      'Family member updated successfully',
      name: 'member_updated_success',
      desc: '',
      args: [],
    );
  }

  /// `e.g. Jonathan Doe`
  String get full_name_hint {
    return Intl.message(
      'e.g. Jonathan Doe',
      name: 'full_name_hint',
      desc: '',
      args: [],
    );
  }

  /// `Required`
  String get required_field {
    return Intl.message('Required', name: 'required_field', desc: '', args: []);
  }

  /// `Select`
  String get select_hint {
    return Intl.message('Select', name: 'select_hint', desc: '', args: []);
  }

  /// `YYYY-MM-DD`
  String get dob_hint {
    return Intl.message('YYYY-MM-DD', name: 'dob_hint', desc: '', args: []);
  }

  /// `Mention any chronic conditions, or medications...`
  String get notes_hint_family {
    return Intl.message(
      'Mention any chronic conditions, or medications...',
      name: 'notes_hint_family',
      desc: '',
      args: [],
    );
  }

  /// `Edit Member`
  String get edit_member {
    return Intl.message('Edit Member', name: 'edit_member', desc: '', args: []);
  }

  /// `Add Member`
  String get add_member {
    return Intl.message('Add Member', name: 'add_member', desc: '', args: []);
  }

  /// `Update Details`
  String get update_details {
    return Intl.message(
      'Update Details',
      name: 'update_details',
      desc: '',
      args: [],
    );
  }

  /// `Save Member`
  String get save_member {
    return Intl.message('Save Member', name: 'save_member', desc: '', args: []);
  }

  /// `Spouse`
  String get relationship_spouse {
    return Intl.message(
      'Spouse',
      name: 'relationship_spouse',
      desc: '',
      args: [],
    );
  }

  /// `Husband`
  String get relationship_husband {
    return Intl.message(
      'Husband',
      name: 'relationship_husband',
      desc: '',
      args: [],
    );
  }

  /// `Wife`
  String get relationship_wife {
    return Intl.message('Wife', name: 'relationship_wife', desc: '', args: []);
  }

  /// `Parent`
  String get relationship_parent {
    return Intl.message(
      'Parent',
      name: 'relationship_parent',
      desc: '',
      args: [],
    );
  }

  /// `Father`
  String get relationship_father {
    return Intl.message(
      'Father',
      name: 'relationship_father',
      desc: '',
      args: [],
    );
  }

  /// `Mother`
  String get relationship_mother {
    return Intl.message(
      'Mother',
      name: 'relationship_mother',
      desc: '',
      args: [],
    );
  }

  /// `Child`
  String get relationship_child {
    return Intl.message(
      'Child',
      name: 'relationship_child',
      desc: '',
      args: [],
    );
  }

  /// `Son`
  String get relationship_son {
    return Intl.message('Son', name: 'relationship_son', desc: '', args: []);
  }

  /// `Daughter`
  String get relationship_daughter {
    return Intl.message(
      'Daughter',
      name: 'relationship_daughter',
      desc: '',
      args: [],
    );
  }

  /// `Brother`
  String get relationship_brother {
    return Intl.message(
      'Brother',
      name: 'relationship_brother',
      desc: '',
      args: [],
    );
  }

  /// `Sister`
  String get relationship_sister {
    return Intl.message(
      'Sister',
      name: 'relationship_sister',
      desc: '',
      args: [],
    );
  }

  /// `Sibling`
  String get relationship_sibling {
    return Intl.message(
      'Sibling',
      name: 'relationship_sibling',
      desc: '',
      args: [],
    );
  }

  /// `Grandparent`
  String get relationship_grandparent {
    return Intl.message(
      'Grandparent',
      name: 'relationship_grandparent',
      desc: '',
      args: [],
    );
  }

  /// `Grandfather`
  String get relationship_grandfather {
    return Intl.message(
      'Grandfather',
      name: 'relationship_grandfather',
      desc: '',
      args: [],
    );
  }

  /// `Grandmother`
  String get relationship_grandmother {
    return Intl.message(
      'Grandmother',
      name: 'relationship_grandmother',
      desc: '',
      args: [],
    );
  }

  /// `Grandchild`
  String get relationship_grandchild {
    return Intl.message(
      'Grandchild',
      name: 'relationship_grandchild',
      desc: '',
      args: [],
    );
  }

  /// `Grandson`
  String get relationship_grandson {
    return Intl.message(
      'Grandson',
      name: 'relationship_grandson',
      desc: '',
      args: [],
    );
  }

  /// `Granddaughter`
  String get relationship_granddaughter {
    return Intl.message(
      'Granddaughter',
      name: 'relationship_granddaughter',
      desc: '',
      args: [],
    );
  }

  /// `Uncle`
  String get relationship_uncle {
    return Intl.message(
      'Uncle',
      name: 'relationship_uncle',
      desc: '',
      args: [],
    );
  }

  /// `Aunt`
  String get relationship_aunt {
    return Intl.message('Aunt', name: 'relationship_aunt', desc: '', args: []);
  }

  /// `Nephew`
  String get relationship_nephew {
    return Intl.message(
      'Nephew',
      name: 'relationship_nephew',
      desc: '',
      args: [],
    );
  }

  /// `Niece`
  String get relationship_niece {
    return Intl.message(
      'Niece',
      name: 'relationship_niece',
      desc: '',
      args: [],
    );
  }

  /// `Cousin`
  String get relationship_cousin {
    return Intl.message(
      'Cousin',
      name: 'relationship_cousin',
      desc: '',
      args: [],
    );
  }

  /// `No additional notes provided.`
  String get no_notes_provided {
    return Intl.message(
      'No additional notes provided.',
      name: 'no_notes_provided',
      desc: '',
      args: [],
    );
  }

  /// `None`
  String get none_label {
    return Intl.message('None', name: 'none_label', desc: '', args: []);
  }

  /// `Relationship`
  String get relationship_label {
    return Intl.message(
      'Relationship',
      name: 'relationship_label',
      desc: '',
      args: [],
    );
  }

  /// `Blood Group`
  String get blood_group {
    return Intl.message('Blood Group', name: 'blood_group', desc: '', args: []);
  }

  /// `Yes`
  String get yes_label {
    return Intl.message('Yes', name: 'yes_label', desc: '', args: []);
  }

  /// `Password must be at least 8 characters`
  String get password_must_be_at_least_8_characters {
    return Intl.message(
      'Password must be at least 8 characters',
      name: 'password_must_be_at_least_8_characters',
      desc: '',
      args: [],
    );
  }

  /// `Contact Us`
  String get contact_us {
    return Intl.message('Contact Us', name: 'contact_us', desc: '', args: []);
  }

  /// `Age`
  String get age_label {
    return Intl.message('Age', name: 'age_label', desc: '', args: []);
  }

  /// `No patients found`
  String get no_patients_found {
    return Intl.message(
      'No patients found',
      name: 'no_patients_found',
      desc: '',
      args: [],
    );
  }

  /// `Search patients...`
  String get search_patients_hint {
    return Intl.message(
      'Search patients...',
      name: 'search_patients_hint',
      desc: '',
      args: [],
    );
  }

  /// `Last visit: `
  String get last_visit_label {
    return Intl.message(
      'Last visit: ',
      name: 'last_visit_label',
      desc: '',
      args: [],
    );
  }

  /// `No recent visits`
  String get no_recent_visits {
    return Intl.message(
      'No recent visits',
      name: 'no_recent_visits',
      desc: '',
      args: [],
    );
  }

  /// `Patient Profile`
  String get patient_profile_title {
    return Intl.message(
      'Patient Profile',
      name: 'patient_profile_title',
      desc: '',
      args: [],
    );
  }

  /// `yrs`
  String get yrs_label {
    return Intl.message('yrs', name: 'yrs_label', desc: '', args: []);
  }

  /// `Phone`
  String get phone_label {
    return Intl.message('Phone', name: 'phone_label', desc: '', args: []);
  }

  /// `DOB`
  String get dob_label {
    return Intl.message('DOB', name: 'dob_label', desc: '', args: []);
  }

  /// `Recent Visits`
  String get recent_visits_label {
    return Intl.message(
      'Recent Visits',
      name: 'recent_visits_label',
      desc: '',
      args: [],
    );
  }

  /// `Chronic Conditions`
  String get chronic_conditions_label {
    return Intl.message(
      'Chronic Conditions',
      name: 'chronic_conditions_label',
      desc: '',
      args: [],
    );
  }

  /// `Add`
  String get add_label {
    return Intl.message('Add', name: 'add_label', desc: '', args: []);
  }

  /// `No allergies reported`
  String get no_allergies_reported {
    return Intl.message(
      'No allergies reported',
      name: 'no_allergies_reported',
      desc: '',
      args: [],
    );
  }

  /// `Reaction not specified`
  String get reaction_not_specified {
    return Intl.message(
      'Reaction not specified',
      name: 'reaction_not_specified',
      desc: '',
      args: [],
    );
  }

  /// `Current Medications`
  String get current_medications_label {
    return Intl.message(
      'Current Medications',
      name: 'current_medications_label',
      desc: '',
      args: [],
    );
  }

  /// `Emergency Contact`
  String get emergency_contact_label {
    return Intl.message(
      'Emergency Contact',
      name: 'emergency_contact_label',
      desc: '',
      args: [],
    );
  }

  /// `Consents & Legal`
  String get consents_legal_label {
    return Intl.message(
      'Consents & Legal',
      name: 'consents_legal_label',
      desc: '',
      args: [],
    );
  }

  /// `Consent to treatment`
  String get consent_treatment_label {
    return Intl.message(
      'Consent to treatment',
      name: 'consent_treatment_label',
      desc: '',
      args: [],
    );
  }

  /// `Authorization for medical procedures`
  String get authorization_medical_procedures {
    return Intl.message(
      'Authorization for medical procedures',
      name: 'authorization_medical_procedures',
      desc: '',
      args: [],
    );
  }

  /// `Share medical information`
  String get share_medical_info_label {
    return Intl.message(
      'Share medical information',
      name: 'share_medical_info_label',
      desc: '',
      args: [],
    );
  }

  /// `Allow data exchange with partners`
  String get allow_data_exchange {
    return Intl.message(
      'Allow data exchange with partners',
      name: 'allow_data_exchange',
      desc: '',
      args: [],
    );
  }

  /// `About`
  String get about_label {
    return Intl.message('About', name: 'about_label', desc: '', args: []);
  }

  /// `No bio available.`
  String get no_bio_available {
    return Intl.message(
      'No bio available.',
      name: 'no_bio_available',
      desc: '',
      args: [],
    );
  }

  /// `Specialization`
  String get specialization_label {
    return Intl.message(
      'Specialization',
      name: 'specialization_label',
      desc: '',
      args: [],
    );
  }

  /// `General`
  String get general_label {
    return Intl.message('General', name: 'general_label', desc: '', args: []);
  }

  /// `Recent Reviews`
  String get recent_reviews_label {
    return Intl.message(
      'Recent Reviews',
      name: 'recent_reviews_label',
      desc: '',
      args: [],
    );
  }

  /// `See all`
  String get see_all_label {
    return Intl.message('See all', name: 'see_all_label', desc: '', args: []);
  }

  /// `Doctor`
  String get doctor_label {
    return Intl.message('Doctor', name: 'doctor_label', desc: '', args: []);
  }

  /// `Edit Profile`
  String get edit_profile_button {
    return Intl.message(
      'Edit Profile',
      name: 'edit_profile_button',
      desc: '',
      args: [],
    );
  }

  /// `EXP.`
  String get exp_stat {
    return Intl.message('EXP.', name: 'exp_stat', desc: '', args: []);
  }

  /// `VISITS`
  String get visits_stat {
    return Intl.message('VISITS', name: 'visits_stat', desc: '', args: []);
  }

  /// `LANG.`
  String get lang_stat {
    return Intl.message('LANG.', name: 'lang_stat', desc: '', args: []);
  }

  /// `EARNINGS ↗`
  String get earnings_stat {
    return Intl.message(
      'EARNINGS ↗',
      name: 'earnings_stat',
      desc: '',
      args: [],
    );
  }

  /// `Profile Setup`
  String get profile_setup_title {
    return Intl.message(
      'Profile Setup',
      name: 'profile_setup_title',
      desc: '',
      args: [],
    );
  }

  /// `Profile updated successfully!`
  String get profile_updated_success {
    return Intl.message(
      'Profile updated successfully!',
      name: 'profile_updated_success',
      desc: '',
      args: [],
    );
  }

  /// `Personal Details`
  String get personal_details_title {
    return Intl.message(
      'Personal Details',
      name: 'personal_details_title',
      desc: '',
      args: [],
    );
  }

  /// `Help us provide better care by completing your health profile. This information is kept strictly confidential.`
  String get help_us_better_care_desc {
    return Intl.message(
      'Help us provide better care by completing your health profile. This information is kept strictly confidential.',
      name: 'help_us_better_care_desc',
      desc: '',
      args: [],
    );
  }

  /// `Save Changes`
  String get save_changes_button {
    return Intl.message(
      'Save Changes',
      name: 'save_changes_button',
      desc: '',
      args: [],
    );
  }

  /// `Gender`
  String get gender_label {
    return Intl.message('Gender', name: 'gender_label', desc: '', args: []);
  }

  /// `Male`
  String get male_label {
    return Intl.message('Male', name: 'male_label', desc: '', args: []);
  }

  /// `Female`
  String get female_label {
    return Intl.message('Female', name: 'female_label', desc: '', args: []);
  }

  /// `Blood Group`
  String get blood_group_label {
    return Intl.message(
      'Blood Group',
      name: 'blood_group_label',
      desc: '',
      args: [],
    );
  }

  /// `MULTI-SELECT`
  String get multi_select_label {
    return Intl.message(
      'MULTI-SELECT',
      name: 'multi_select_label',
      desc: '',
      args: [],
    );
  }

  /// `Add Other`
  String get add_other_label {
    return Intl.message(
      'Add Other',
      name: 'add_other_label',
      desc: '',
      args: [],
    );
  }

  /// `Add Other Condition`
  String get add_other_condition_title {
    return Intl.message(
      'Add Other Condition',
      name: 'add_other_condition_title',
      desc: '',
      args: [],
    );
  }

  /// `Enter condition name`
  String get enter_condition_name_hint {
    return Intl.message(
      'Enter condition name',
      name: 'enter_condition_name_hint',
      desc: '',
      args: [],
    );
  }

  /// `Cancel`
  String get cancel_button {
    return Intl.message('Cancel', name: 'cancel_button', desc: '', args: []);
  }

  /// `Visits`
  String get visits_title {
    return Intl.message('Visits', name: 'visits_title', desc: '', args: []);
  }

  /// `Upcoming`
  String get upcoming_tab {
    return Intl.message('Upcoming', name: 'upcoming_tab', desc: '', args: []);
  }

  /// `History`
  String get history_tab {
    return Intl.message('History', name: 'history_tab', desc: '', args: []);
  }

  /// `History coming soon`
  String get history_coming_soon {
    return Intl.message(
      'History coming soon',
      name: 'history_coming_soon',
      desc: '',
      args: [],
    );
  }

  /// `Today`
  String get today_label {
    return Intl.message('Today', name: 'today_label', desc: '', args: []);
  }

  /// `In-Clinic`
  String get in_clinic_label {
    return Intl.message(
      'In-Clinic',
      name: 'in_clinic_label',
      desc: '',
      args: [],
    );
  }

  /// `Home Visit`
  String get home_visit_label {
    return Intl.message(
      'Home Visit',
      name: 'home_visit_label',
      desc: '',
      args: [],
    );
  }

  /// `Directions`
  String get directions_label {
    return Intl.message(
      'Directions',
      name: 'directions_label',
      desc: '',
      args: [],
    );
  }

  /// `Navigate`
  String get navigate_label {
    return Intl.message('Navigate', name: 'navigate_label', desc: '', args: []);
  }

  /// `Start Visit`
  String get start_visit_button {
    return Intl.message(
      'Start Visit',
      name: 'start_visit_button',
      desc: '',
      args: [],
    );
  }

  /// `Visit Summary`
  String get visit_summary_title {
    return Intl.message(
      'Visit Summary',
      name: 'visit_summary_title',
      desc: '',
      args: [],
    );
  }

  /// `Visit Successful`
  String get visit_successful_title {
    return Intl.message(
      'Visit Successful',
      name: 'visit_successful_title',
      desc: '',
      args: [],
    );
  }

  /// `Your patient visit report has been submitted and processed successfully.`
  String get visit_report_submitted_success_desc {
    return Intl.message(
      'Your patient visit report has been submitted and processed successfully.',
      name: 'visit_report_submitted_success_desc',
      desc: '',
      args: [],
    );
  }

  /// `Back to Dashboard`
  String get back_to_dashboard_button {
    return Intl.message(
      'Back to Dashboard',
      name: 'back_to_dashboard_button',
      desc: '',
      args: [],
    );
  }

  /// `EARNINGS FOR THIS VISIT`
  String get earnings_this_visit_label {
    return Intl.message(
      'EARNINGS FOR THIS VISIT',
      name: 'earnings_this_visit_label',
      desc: '',
      args: [],
    );
  }

  /// `PROCESSED`
  String get processed_label {
    return Intl.message(
      'PROCESSED',
      name: 'processed_label',
      desc: '',
      args: [],
    );
  }

  /// `Payment Status`
  String get payment_status_label {
    return Intl.message(
      'Payment Status',
      name: 'payment_status_label',
      desc: '',
      args: [],
    );
  }

  /// `Sent to Wallet`
  String get sent_to_wallet_label {
    return Intl.message(
      'Sent to Wallet',
      name: 'sent_to_wallet_label',
      desc: '',
      args: [],
    );
  }

  /// `Follow-up Triggered`
  String get follow_up_triggered_label {
    return Intl.message(
      'Follow-up Triggered',
      name: 'follow_up_triggered_label',
      desc: '',
      args: [],
    );
  }

  /// `A follow-up visit has been automatically scheduled for 48 hours from now based on your report findings.`
  String get follow_up_scheduled_desc {
    return Intl.message(
      'A follow-up visit has been automatically scheduled for 48 hours from now based on your report findings.',
      name: 'follow_up_scheduled_desc',
      desc: '',
      args: [],
    );
  }

  /// `Visit Details`
  String get visit_details_label {
    return Intl.message(
      'Visit Details',
      name: 'visit_details_label',
      desc: '',
      args: [],
    );
  }

  /// `Patient`
  String get patient_label {
    return Intl.message('Patient', name: 'patient_label', desc: '', args: []);
  }

  /// `Visit ID`
  String get visit_id_label {
    return Intl.message('Visit ID', name: 'visit_id_label', desc: '', args: []);
  }

  /// `Visit Tracking`
  String get visit_tracking_title {
    return Intl.message(
      'Visit Tracking',
      name: 'visit_tracking_title',
      desc: '',
      args: [],
    );
  }

  /// `HOSPEDALE PLATFORM`
  String get hospedale_platform {
    return Intl.message(
      'HOSPEDALE PLATFORM',
      name: 'hospedale_platform',
      desc: '',
      args: [],
    );
  }

  /// `Patient Info`
  String get patient_info_label {
    return Intl.message(
      'Patient Info',
      name: 'patient_info_label',
      desc: '',
      args: [],
    );
  }

  /// `My Current Location`
  String get my_current_location {
    return Intl.message(
      'My Current Location',
      name: 'my_current_location',
      desc: '',
      args: [],
    );
  }

  /// `PATIENT ADDRESS`
  String get patient_address_label {
    return Intl.message(
      'PATIENT ADDRESS',
      name: 'patient_address_label',
      desc: '',
      args: [],
    );
  }

  /// `Visit Progress`
  String get visit_progress_label {
    return Intl.message(
      'Visit Progress',
      name: 'visit_progress_label',
      desc: '',
      args: [],
    );
  }

  /// `Assigned`
  String get assigned_step {
    return Intl.message('Assigned', name: 'assigned_step', desc: '', args: []);
  }

  /// `En Route`
  String get en_route_step {
    return Intl.message('En Route', name: 'en_route_step', desc: '', args: []);
  }

  /// `Arrived`
  String get arrived_step {
    return Intl.message('Arrived', name: 'arrived_step', desc: '', args: []);
  }

  /// `Treating`
  String get treating_step {
    return Intl.message('Treating', name: 'treating_step', desc: '', args: []);
  }

  /// `Open Maps`
  String get open_maps_button {
    return Intl.message(
      'Open Maps',
      name: 'open_maps_button',
      desc: '',
      args: [],
    );
  }

  /// `Call Patient`
  String get call_patient_button {
    return Intl.message(
      'Call Patient',
      name: 'call_patient_button',
      desc: '',
      args: [],
    );
  }

  /// `Mark Arrived`
  String get mark_arrived_button {
    return Intl.message(
      'Mark Arrived',
      name: 'mark_arrived_button',
      desc: '',
      args: [],
    );
  }

  /// `Start Treatment`
  String get start_treatment_button {
    return Intl.message(
      'Start Treatment',
      name: 'start_treatment_button',
      desc: '',
      args: [],
    );
  }

  /// `Return to Execution`
  String get return_to_execution_button {
    return Intl.message(
      'Return to Execution',
      name: 'return_to_execution_button',
      desc: '',
      args: [],
    );
  }

  /// `Location access required`
  String get location_access_required {
    return Intl.message(
      'Location access required',
      name: 'location_access_required',
      desc: '',
      args: [],
    );
  }

  /// `Treatment started`
  String get treatment_started_msg {
    return Intl.message(
      'Treatment started',
      name: 'treatment_started_msg',
      desc: '',
      args: [],
    );
  }

  /// `Marked as arrived`
  String get marked_as_arrived_msg {
    return Intl.message(
      'Marked as arrived',
      name: 'marked_as_arrived_msg',
      desc: '',
      args: [],
    );
  }

  /// `Could not launch maps`
  String get could_not_launch_maps {
    return Intl.message(
      'Could not launch maps',
      name: 'could_not_launch_maps',
      desc: '',
      args: [],
    );
  }

  /// `Visit Execution`
  String get visit_execution_title {
    return Intl.message(
      'Visit Execution',
      name: 'visit_execution_title',
      desc: '',
      args: [],
    );
  }

  /// `No visit details available`
  String get no_visit_details {
    return Intl.message(
      'No visit details available',
      name: 'no_visit_details',
      desc: '',
      args: [],
    );
  }

  /// `Visit in progress`
  String get visit_in_progress {
    return Intl.message(
      'Visit in progress',
      name: 'visit_in_progress',
      desc: '',
      args: [],
    );
  }

  /// `Ready for Check-in`
  String get ready_for_check_in {
    return Intl.message(
      'Ready for Check-in',
      name: 'ready_for_check_in',
      desc: '',
      args: [],
    );
  }

  /// `Awaiting Check-in`
  String get awaiting_check_in {
    return Intl.message(
      'Awaiting Check-in',
      name: 'awaiting_check_in',
      desc: '',
      args: [],
    );
  }

  /// `Patient Verification`
  String get patient_verification_title {
    return Intl.message(
      'Patient Verification',
      name: 'patient_verification_title',
      desc: '',
      args: [],
    );
  }

  /// `Photo ID Check`
  String get photo_id_check_title {
    return Intl.message(
      'Photo ID Check',
      name: 'photo_id_check_title',
      desc: '',
      args: [],
    );
  }

  /// `Please verify the patient's identity using a government-issued ID.`
  String get verify_patient_id_desc {
    return Intl.message(
      'Please verify the patient\'s identity using a government-issued ID.',
      name: 'verify_patient_id_desc',
      desc: '',
      args: [],
    );
  }

  /// `Consent for treatment confirmed and signed`
  String get consent_confirmed_signed {
    return Intl.message(
      'Consent for treatment confirmed and signed',
      name: 'consent_confirmed_signed',
      desc: '',
      args: [],
    );
  }

  /// `Exceptions`
  String get exceptions_label {
    return Intl.message(
      'Exceptions',
      name: 'exceptions_label',
      desc: '',
      args: [],
    );
  }

  /// `If you are unable to proceed with this visit, please select a reason below.`
  String get unable_proceed_desc {
    return Intl.message(
      'If you are unable to proceed with this visit, please select a reason below.',
      name: 'unable_proceed_desc',
      desc: '',
      args: [],
    );
  }

  /// `Select a reason for cancellation`
  String get select_cancellation_reason {
    return Intl.message(
      'Select a reason for cancellation',
      name: 'select_cancellation_reason',
      desc: '',
      args: [],
    );
  }

  /// `Patient not home`
  String get patient_not_home {
    return Intl.message(
      'Patient not home',
      name: 'patient_not_home',
      desc: '',
      args: [],
    );
  }

  /// `Safety concern`
  String get safety_concern {
    return Intl.message(
      'Safety concern',
      name: 'safety_concern',
      desc: '',
      args: [],
    );
  }

  /// `Medical emergency`
  String get medical_emergency {
    return Intl.message(
      'Medical emergency',
      name: 'medical_emergency',
      desc: '',
      args: [],
    );
  }

  /// `Cannot Proceed`
  String get cannot_proceed_button {
    return Intl.message(
      'Cannot Proceed',
      name: 'cannot_proceed_button',
      desc: '',
      args: [],
    );
  }

  /// `Call`
  String get call_label {
    return Intl.message('Call', name: 'call_label', desc: '', args: []);
  }

  /// `Message`
  String get message_label {
    return Intl.message('Message', name: 'message_label', desc: '', args: []);
  }

  /// `ESTIMATED DURATION`
  String get estimated_duration_label {
    return Intl.message(
      'ESTIMATED DURATION',
      name: 'estimated_duration_label',
      desc: '',
      args: [],
    );
  }

  /// `MIN`
  String get min_label {
    return Intl.message('MIN', name: 'min_label', desc: '', args: []);
  }

  /// `Treatment in progress`
  String get treatment_in_progress {
    return Intl.message(
      'Treatment in progress',
      name: 'treatment_in_progress',
      desc: '',
      args: [],
    );
  }

  /// `Awaiting start`
  String get awaiting_start {
    return Intl.message(
      'Awaiting start',
      name: 'awaiting_start',
      desc: '',
      args: [],
    );
  }

  /// `Clinical Notes`
  String get clinical_notes_label {
    return Intl.message(
      'Clinical Notes',
      name: 'clinical_notes_label',
      desc: '',
      args: [],
    );
  }

  /// `No specific notes for this visit.`
  String get no_specific_notes {
    return Intl.message(
      'No specific notes for this visit.',
      name: 'no_specific_notes',
      desc: '',
      args: [],
    );
  }

  /// `Visit Report`
  String get visit_report_label {
    return Intl.message(
      'Visit Report',
      name: 'visit_report_label',
      desc: '',
      args: [],
    );
  }

  /// `Log medical findings & treatment`
  String get log_medical_findings_desc {
    return Intl.message(
      'Log medical findings & treatment',
      name: 'log_medical_findings_desc',
      desc: '',
      args: [],
    );
  }

  /// `Vital Signs`
  String get vital_signs_label {
    return Intl.message(
      'Vital Signs',
      name: 'vital_signs_label',
      desc: '',
      args: [],
    );
  }

  /// `Log vital signs`
  String get log_vital_signs_desc {
    return Intl.message(
      'Log vital signs',
      name: 'log_vital_signs_desc',
      desc: '',
      args: [],
    );
  }

  /// `Location Status`
  String get location_status_label {
    return Intl.message(
      'Location Status',
      name: 'location_status_label',
      desc: '',
      args: [],
    );
  }

  /// `Arrived at location.`
  String get arrived_at_location {
    return Intl.message(
      'Arrived at location.',
      name: 'arrived_at_location',
      desc: '',
      args: [],
    );
  }

  /// `Distance tracking active.`
  String get distance_tracking_active {
    return Intl.message(
      'Distance tracking active.',
      name: 'distance_tracking_active',
      desc: '',
      args: [],
    );
  }

  /// `START ASSESSMENT`
  String get start_assessment_button {
    return Intl.message(
      'START ASSESSMENT',
      name: 'start_assessment_button',
      desc: '',
      args: [],
    );
  }

  /// `Continue to Assessment`
  String get continue_to_assessment {
    return Intl.message(
      'Continue to Assessment',
      name: 'continue_to_assessment',
      desc: '',
      args: [],
    );
  }

  /// `New Assignment`
  String get new_assignment_title {
    return Intl.message(
      'New Assignment',
      name: 'new_assignment_title',
      desc: '',
      args: [],
    );
  }

  /// `Scheduled For`
  String get scheduled_for_label {
    return Intl.message(
      'Scheduled For',
      name: 'scheduled_for_label',
      desc: '',
      args: [],
    );
  }

  /// ` PRIORITY ASSIGNMENT`
  String get priority_assignment_suffix {
    return Intl.message(
      ' PRIORITY ASSIGNMENT',
      name: 'priority_assignment_suffix',
      desc: '',
      args: [],
    );
  }

  /// `Estimated Compensation`
  String get estimated_compensation_label {
    return Intl.message(
      'Estimated Compensation',
      name: 'estimated_compensation_label',
      desc: '',
      args: [],
    );
  }

  /// `Patient Information`
  String get patient_information_title {
    return Intl.message(
      'Patient Information',
      name: 'patient_information_title',
      desc: '',
      args: [],
    );
  }

  /// `years old`
  String get years_old_suffix {
    return Intl.message(
      'years old',
      name: 'years_old_suffix',
      desc: '',
      args: [],
    );
  }

  /// `Service Requested`
  String get service_requested_label {
    return Intl.message(
      'Service Requested',
      name: 'service_requested_label',
      desc: '',
      args: [],
    );
  }

  /// `Minutes`
  String get minutes_label {
    return Intl.message('Minutes', name: 'minutes_label', desc: '', args: []);
  }

  /// `Accept Assignment`
  String get accept_assignment_button {
    return Intl.message(
      'Accept Assignment',
      name: 'accept_assignment_button',
      desc: '',
      args: [],
    );
  }

  /// `Decline`
  String get decline_button {
    return Intl.message('Decline', name: 'decline_button', desc: '', args: []);
  }

  /// `My Allergies`
  String get my_allergies_title {
    return Intl.message(
      'My Allergies',
      name: 'my_allergies_title',
      desc: '',
      args: [],
    );
  }

  /// `No Allergies Listed`
  String get no_allergies_listed {
    return Intl.message(
      'No Allergies Listed',
      name: 'no_allergies_listed',
      desc: '',
      args: [],
    );
  }

  /// `Keep your profile updated for better care.`
  String get keep_profile_updated_desc {
    return Intl.message(
      'Keep your profile updated for better care.',
      name: 'keep_profile_updated_desc',
      desc: '',
      args: [],
    );
  }

  /// `Add Allergy`
  String get add_allergy_button {
    return Intl.message(
      'Add Allergy',
      name: 'add_allergy_button',
      desc: '',
      args: [],
    );
  }

  /// `Unknown Allergy`
  String get unknown_allergy {
    return Intl.message(
      'Unknown Allergy',
      name: 'unknown_allergy',
      desc: '',
      args: [],
    );
  }

  /// `Severity: `
  String get severity_label {
    return Intl.message(
      'Severity: ',
      name: 'severity_label',
      desc: '',
      args: [],
    );
  }

  /// `Reaction: `
  String get reaction_label {
    return Intl.message(
      'Reaction: ',
      name: 'reaction_label',
      desc: '',
      args: [],
    );
  }

  /// `No description`
  String get no_description {
    return Intl.message(
      'No description',
      name: 'no_description',
      desc: '',
      args: [],
    );
  }

  /// `Delete Allergy`
  String get delete_allergy_title {
    return Intl.message(
      'Delete Allergy',
      name: 'delete_allergy_title',
      desc: '',
      args: [],
    );
  }

  /// `Are you sure you want to remove this allergy from your profile?`
  String get delete_allergy_confirm {
    return Intl.message(
      'Are you sure you want to remove this allergy from your profile?',
      name: 'delete_allergy_confirm',
      desc: '',
      args: [],
    );
  }

  /// `Add New Allergy`
  String get add_new_allergy_title {
    return Intl.message(
      'Add New Allergy',
      name: 'add_new_allergy_title',
      desc: '',
      args: [],
    );
  }

  /// `Select Allergy Type`
  String get select_allergy_type {
    return Intl.message(
      'Select Allergy Type',
      name: 'select_allergy_type',
      desc: '',
      args: [],
    );
  }

  /// `Custom Allergy Name`
  String get custom_allergy_name {
    return Intl.message(
      'Custom Allergy Name',
      name: 'custom_allergy_name',
      desc: '',
      args: [],
    );
  }

  /// `Write your allergy...`
  String get write_your_allergy_hint {
    return Intl.message(
      'Write your allergy...',
      name: 'write_your_allergy_hint',
      desc: '',
      args: [],
    );
  }

  /// `Choose from list`
  String get choose_from_list {
    return Intl.message(
      'Choose from list',
      name: 'choose_from_list',
      desc: '',
      args: [],
    );
  }

  /// `Failed to load allergies`
  String get failed_load_allergies {
    return Intl.message(
      'Failed to load allergies',
      name: 'failed_load_allergies',
      desc: '',
      args: [],
    );
  }

  /// `Severity`
  String get severity_title {
    return Intl.message('Severity', name: 'severity_title', desc: '', args: []);
  }

  /// `Reaction Description`
  String get reaction_desc_label {
    return Intl.message(
      'Reaction Description',
      name: 'reaction_desc_label',
      desc: '',
      args: [],
    );
  }

  /// `Describe your reaction...`
  String get describe_reaction_hint {
    return Intl.message(
      'Describe your reaction...',
      name: 'describe_reaction_hint',
      desc: '',
      args: [],
    );
  }

  /// `Save Allergy`
  String get save_allergy_button {
    return Intl.message(
      'Save Allergy',
      name: 'save_allergy_button',
      desc: '',
      args: [],
    );
  }

  /// `ID`
  String get id_prefix {
    return Intl.message('ID', name: 'id_prefix', desc: '', args: []);
  }

  /// `N/A`
  String get no_data {
    return Intl.message('N/A', name: 'no_data', desc: '', args: []);
  }

  /// `Recent Visits`
  String get recent_visits {
    return Intl.message(
      'Recent Visits',
      name: 'recent_visits',
      desc: '',
      args: [],
    );
  }

  /// `Chronic Conditions`
  String get chronic_conditions {
    return Intl.message(
      'Chronic Conditions',
      name: 'chronic_conditions',
      desc: '',
      args: [],
    );
  }

  /// `Current Medications`
  String get current_medications {
    return Intl.message(
      'Current Medications',
      name: 'current_medications',
      desc: '',
      args: [],
    );
  }

  /// `Emergency Contact`
  String get emergency_contact {
    return Intl.message(
      'Emergency Contact',
      name: 'emergency_contact',
      desc: '',
      args: [],
    );
  }

  /// `Consents & Legal`
  String get consents_and_legal {
    return Intl.message(
      'Consents & Legal',
      name: 'consents_and_legal',
      desc: '',
      args: [],
    );
  }

  /// `Recent Reviews`
  String get recent_reviews {
    return Intl.message(
      'Recent Reviews',
      name: 'recent_reviews',
      desc: '',
      args: [],
    );
  }

  /// `See all`
  String get see_all {
    return Intl.message('See all', name: 'see_all', desc: '', args: []);
  }

  /// `({count} reviews)`
  String reviews_count(Object count) {
    return Intl.message(
      '($count reviews)',
      name: 'reviews_count',
      desc: '',
      args: [count],
    );
  }

  /// `Edit Profile`
  String get edit_profile {
    return Intl.message(
      'Edit Profile',
      name: 'edit_profile',
      desc: '',
      args: [],
    );
  }

  /// `EXP.`
  String get exp_label {
    return Intl.message('EXP.', name: 'exp_label', desc: '', args: []);
  }

  /// `VISITS`
  String get visits_label {
    return Intl.message('VISITS', name: 'visits_label', desc: '', args: []);
  }

  /// `LANG.`
  String get lang_label {
    return Intl.message('LANG.', name: 'lang_label', desc: '', args: []);
  }

  /// `EARNINGS ↗`
  String get earnings_label {
    return Intl.message(
      'EARNINGS ↗',
      name: 'earnings_label',
      desc: '',
      args: [],
    );
  }

  /// `YRS`
  String get yrs_capital {
    return Intl.message('YRS', name: 'yrs_capital', desc: '', args: []);
  }

  /// `Profile Setup`
  String get profile_setup {
    return Intl.message(
      'Profile Setup',
      name: 'profile_setup',
      desc: '',
      args: [],
    );
  }

  /// `Help us provide better care by completing your health profile. This information is kept strictly confidential.`
  String get personal_details_description {
    return Intl.message(
      'Help us provide better care by completing your health profile. This information is kept strictly confidential.',
      name: 'personal_details_description',
      desc: '',
      args: [],
    );
  }

  /// `Full Name`
  String get full_name_label {
    return Intl.message(
      'Full Name',
      name: 'full_name_label',
      desc: '',
      args: [],
    );
  }

  /// `+201000000000`
  String get phone_number_hint {
    return Intl.message(
      '+201000000000',
      name: 'phone_number_hint',
      desc: '',
      args: [],
    );
  }

  /// `Write something about yourself...`
  String get bio_hint {
    return Intl.message(
      'Write something about yourself...',
      name: 'bio_hint',
      desc: '',
      args: [],
    );
  }

  /// `Save Changes`
  String get save_changes {
    return Intl.message(
      'Save Changes',
      name: 'save_changes',
      desc: '',
      args: [],
    );
  }

  /// `MULTI-SELECT`
  String get multi_select {
    return Intl.message(
      'MULTI-SELECT',
      name: 'multi_select',
      desc: '',
      args: [],
    );
  }

  /// `Add Other`
  String get add_other {
    return Intl.message('Add Other', name: 'add_other', desc: '', args: []);
  }

  /// `Add Other Condition`
  String get add_other_condition {
    return Intl.message(
      'Add Other Condition',
      name: 'add_other_condition',
      desc: '',
      args: [],
    );
  }

  /// `Enter condition name`
  String get enter_condition_name {
    return Intl.message(
      'Enter condition name',
      name: 'enter_condition_name',
      desc: '',
      args: [],
    );
  }

  /// `STATUS`
  String get status_label_caps {
    return Intl.message(
      'STATUS',
      name: 'status_label_caps',
      desc: '',
      args: [],
    );
  }

  /// `Arrived`
  String get arrived_label {
    return Intl.message('Arrived', name: 'arrived_label', desc: '', args: []);
  }

  /// `Patient Verification`
  String get patient_verification {
    return Intl.message(
      'Patient Verification',
      name: 'patient_verification',
      desc: '',
      args: [],
    );
  }

  /// `Photo ID Check`
  String get photo_id_check {
    return Intl.message(
      'Photo ID Check',
      name: 'photo_id_check',
      desc: '',
      args: [],
    );
  }

  /// `Please verify the patient's identity using a government-issued ID.`
  String get photo_id_check_desc {
    return Intl.message(
      'Please verify the patient\'s identity using a government-issued ID.',
      name: 'photo_id_check_desc',
      desc: '',
      args: [],
    );
  }

  /// `Consent for treatment confirmed and signed`
  String get consent_confirmed {
    return Intl.message(
      'Consent for treatment confirmed and signed',
      name: 'consent_confirmed',
      desc: '',
      args: [],
    );
  }

  /// `If you are unable to proceed with this visit, please select a reason below.`
  String get exceptions_desc {
    return Intl.message(
      'If you are unable to proceed with this visit, please select a reason below.',
      name: 'exceptions_desc',
      desc: '',
      args: [],
    );
  }

  /// `Select a reason for cancellation`
  String get select_cancel_reason {
    return Intl.message(
      'Select a reason for cancellation',
      name: 'select_cancel_reason',
      desc: '',
      args: [],
    );
  }

  /// `Patient not home`
  String get reason_patient_not_home {
    return Intl.message(
      'Patient not home',
      name: 'reason_patient_not_home',
      desc: '',
      args: [],
    );
  }

  /// `Safety concern`
  String get reason_safety_concern {
    return Intl.message(
      'Safety concern',
      name: 'reason_safety_concern',
      desc: '',
      args: [],
    );
  }

  /// `Medical emergency`
  String get reason_medical_emergency {
    return Intl.message(
      'Medical emergency',
      name: 'reason_medical_emergency',
      desc: '',
      args: [],
    );
  }

  /// `Cannot Proceed`
  String get cannot_proceed {
    return Intl.message(
      'Cannot Proceed',
      name: 'cannot_proceed',
      desc: '',
      args: [],
    );
  }

  /// `CALL`
  String get call_action {
    return Intl.message('CALL', name: 'call_action', desc: '', args: []);
  }

  /// `MESSAGE`
  String get message_action {
    return Intl.message('MESSAGE', name: 'message_action', desc: '', args: []);
  }

  /// `ESTIMATED DURATION`
  String get estimated_duration {
    return Intl.message(
      'ESTIMATED DURATION',
      name: 'estimated_duration',
      desc: '',
      args: [],
    );
  }

  /// `Clinical Notes`
  String get clinical_notes {
    return Intl.message(
      'Clinical Notes',
      name: 'clinical_notes',
      desc: '',
      args: [],
    );
  }

  /// `No specific notes for this visit.`
  String get no_clinical_notes {
    return Intl.message(
      'No specific notes for this visit.',
      name: 'no_clinical_notes',
      desc: '',
      args: [],
    );
  }

  /// `Visit Report`
  String get visit_report_btn {
    return Intl.message(
      'Visit Report',
      name: 'visit_report_btn',
      desc: '',
      args: [],
    );
  }

  /// `Log medical findings & treatment`
  String get visit_report_desc {
    return Intl.message(
      'Log medical findings & treatment',
      name: 'visit_report_desc',
      desc: '',
      args: [],
    );
  }

  /// `Vital Signs`
  String get vital_signs_btn {
    return Intl.message(
      'Vital Signs',
      name: 'vital_signs_btn',
      desc: '',
      args: [],
    );
  }

  /// `Log vital signs`
  String get vital_signs_desc {
    return Intl.message(
      'Log vital signs',
      name: 'vital_signs_desc',
      desc: '',
      args: [],
    );
  }

  /// `Location Status`
  String get location_status {
    return Intl.message(
      'Location Status',
      name: 'location_status',
      desc: '',
      args: [],
    );
  }

  /// `START ASSESSMENT`
  String get start_assessment {
    return Intl.message(
      'START ASSESSMENT',
      name: 'start_assessment',
      desc: '',
      args: [],
    );
  }

  /// `PATIENT ADDRESS`
  String get patient_address_caps {
    return Intl.message(
      'PATIENT ADDRESS',
      name: 'patient_address_caps',
      desc: '',
      args: [],
    );
  }

  /// `Visit Progress`
  String get visit_progress {
    return Intl.message(
      'Visit Progress',
      name: 'visit_progress',
      desc: '',
      args: [],
    );
  }

  /// `Assigned`
  String get assigned_label {
    return Intl.message('Assigned', name: 'assigned_label', desc: '', args: []);
  }

  /// `En Route`
  String get en_route_label {
    return Intl.message('En Route', name: 'en_route_label', desc: '', args: []);
  }

  /// `Treating`
  String get treating_label {
    return Intl.message('Treating', name: 'treating_label', desc: '', args: []);
  }

  /// `Open Maps`
  String get open_maps {
    return Intl.message('Open Maps', name: 'open_maps', desc: '', args: []);
  }

  /// `Call Patient`
  String get call_patient {
    return Intl.message(
      'Call Patient',
      name: 'call_patient',
      desc: '',
      args: [],
    );
  }

  /// `Mark Arrived`
  String get mark_arrived {
    return Intl.message(
      'Mark Arrived',
      name: 'mark_arrived',
      desc: '',
      args: [],
    );
  }

  /// `Start Treatment`
  String get start_treatment {
    return Intl.message(
      'Start Treatment',
      name: 'start_treatment',
      desc: '',
      args: [],
    );
  }

  /// `Return to Execution`
  String get return_to_execution {
    return Intl.message(
      'Return to Execution',
      name: 'return_to_execution',
      desc: '',
      args: [],
    );
  }

  /// `Location access required`
  String get loc_access_required {
    return Intl.message(
      'Location access required',
      name: 'loc_access_required',
      desc: '',
      args: [],
    );
  }

  /// `Marked as arrived`
  String get marked_as_arrived {
    return Intl.message(
      'Marked as arrived',
      name: 'marked_as_arrived',
      desc: '',
      args: [],
    );
  }

  /// `Treatment started`
  String get treatment_started {
    return Intl.message(
      'Treatment started',
      name: 'treatment_started',
      desc: '',
      args: [],
    );
  }

  /// `Treatment completed successfully`
  String get treatment_completed {
    return Intl.message(
      'Treatment completed successfully',
      name: 'treatment_completed',
      desc: '',
      args: [],
    );
  }

  /// `Complete Assessment`
  String get complete_assessment {
    return Intl.message(
      'Complete Assessment',
      name: 'complete_assessment',
      desc: '',
      args: [],
    );
  }

  /// `This will mark you as arrived at the patient's location.`
  String get confirm_mark_arrived_desc {
    return Intl.message(
      'This will mark you as arrived at the patient\'s location.',
      name: 'confirm_mark_arrived_desc',
      desc: '',
      args: [],
    );
  }

  /// `This will start the treatment timer for this visit.`
  String get confirm_start_treatment_desc {
    return Intl.message(
      'This will start the treatment timer for this visit.',
      name: 'confirm_start_treatment_desc',
      desc: '',
      args: [],
    );
  }

  /// `This will mark the treatment as complete for this visit.`
  String get confirm_complete_treatment_desc {
    return Intl.message(
      'This will mark the treatment as complete for this visit.',
      name: 'confirm_complete_treatment_desc',
      desc: '',
      args: [],
    );
  }

  /// `This step updates automatically and can't be changed manually.`
  String get status_updates_automatically {
    return Intl.message(
      'This step updates automatically and can\'t be changed manually.',
      name: 'status_updates_automatically',
      desc: '',
      args: [],
    );
  }

  /// `Please complete the previous step first.`
  String get complete_previous_step_first {
    return Intl.message(
      'Please complete the previous step first.',
      name: 'complete_previous_step_first',
      desc: '',
      args: [],
    );
  }

  /// `Scheduled For`
  String get scheduled_for {
    return Intl.message(
      'Scheduled For',
      name: 'scheduled_for',
      desc: '',
      args: [],
    );
  }

  /// `PRIORITY ASSIGNMENT`
  String get priority_assignment_caps {
    return Intl.message(
      'PRIORITY ASSIGNMENT',
      name: 'priority_assignment_caps',
      desc: '',
      args: [],
    );
  }

  /// `Estimated Compensation`
  String get estimated_compensation {
    return Intl.message(
      'Estimated Compensation',
      name: 'estimated_compensation',
      desc: '',
      args: [],
    );
  }

  /// `Patient Information`
  String get patient_information_label {
    return Intl.message(
      'Patient Information',
      name: 'patient_information_label',
      desc: '',
      args: [],
    );
  }

  /// `Accept Assignment`
  String get accept_assignment {
    return Intl.message(
      'Accept Assignment',
      name: 'accept_assignment',
      desc: '',
      args: [],
    );
  }

  /// `Decline`
  String get decline_label {
    return Intl.message('Decline', name: 'decline_label', desc: '', args: []);
  }

  /// `Patients`
  String get patients_title {
    return Intl.message('Patients', name: 'patients_title', desc: '', args: []);
  }

  /// `Visit Successful`
  String get visit_successful {
    return Intl.message(
      'Visit Successful',
      name: 'visit_successful',
      desc: '',
      args: [],
    );
  }

  /// `Your patient visit report has been submitted and processed successfully.`
  String get report_processed_success {
    return Intl.message(
      'Your patient visit report has been submitted and processed successfully.',
      name: 'report_processed_success',
      desc: '',
      args: [],
    );
  }

  /// `Back to Dashboard`
  String get back_to_dashboard {
    return Intl.message(
      'Back to Dashboard',
      name: 'back_to_dashboard',
      desc: '',
      args: [],
    );
  }

  /// `EARNINGS FOR THIS VISIT`
  String get earnings_this_visit_caps {
    return Intl.message(
      'EARNINGS FOR THIS VISIT',
      name: 'earnings_this_visit_caps',
      desc: '',
      args: [],
    );
  }

  /// `PROCESSED`
  String get processed_label_caps {
    return Intl.message(
      'PROCESSED',
      name: 'processed_label_caps',
      desc: '',
      args: [],
    );
  }

  /// `Sent to Wallet`
  String get sent_to_wallet {
    return Intl.message(
      'Sent to Wallet',
      name: 'sent_to_wallet',
      desc: '',
      args: [],
    );
  }

  /// `Follow-up Triggered`
  String get follow_up_triggered {
    return Intl.message(
      'Follow-up Triggered',
      name: 'follow_up_triggered',
      desc: '',
      args: [],
    );
  }

  /// `A follow-up visit has been automatically scheduled for 48 hours from now based on your report findings.`
  String get follow_up_desc {
    return Intl.message(
      'A follow-up visit has been automatically scheduled for 48 hours from now based on your report findings.',
      name: 'follow_up_desc',
      desc: '',
      args: [],
    );
  }

  /// `Monthly Overview`
  String get monthly_overview {
    return Intl.message(
      'Monthly Overview',
      name: 'monthly_overview',
      desc: '',
      args: [],
    );
  }

  /// `{count} SLOTS`
  String slots_count_caps(Object count) {
    return Intl.message(
      '$count SLOTS',
      name: 'slots_count_caps',
      desc: '',
      args: [count],
    );
  }

  /// `No slots available for this day`
  String get no_slots_available {
    return Intl.message(
      'No slots available for this day',
      name: 'no_slots_available',
      desc: '',
      args: [],
    );
  }

  /// `START`
  String get start_label_caps {
    return Intl.message('START', name: 'start_label_caps', desc: '', args: []);
  }

  /// `AVAILABLE`
  String get available_label_caps {
    return Intl.message(
      'AVAILABLE',
      name: 'available_label_caps',
      desc: '',
      args: [],
    );
  }

  /// `Add New Slot`
  String get add_new_slot {
    return Intl.message(
      'Add New Slot',
      name: 'add_new_slot',
      desc: '',
      args: [],
    );
  }

  /// `Day of Week`
  String get day_of_week {
    return Intl.message('Day of Week', name: 'day_of_week', desc: '', args: []);
  }

  /// `Save Slot`
  String get save_slot {
    return Intl.message('Save Slot', name: 'save_slot', desc: '', args: []);
  }

  /// `Slots added successfully`
  String get slots_added_success {
    return Intl.message(
      'Slots added successfully',
      name: 'slots_added_success',
      desc: '',
      args: [],
    );
  }

  /// `Offline`
  String get offline {
    return Intl.message('Offline', name: 'offline', desc: '', args: []);
  }

  /// `ACTIVE ASSIGNMENT`
  String get active_assignment_caps {
    return Intl.message(
      'ACTIVE ASSIGNMENT',
      name: 'active_assignment_caps',
      desc: '',
      args: [],
    );
  }

  /// `URGENT ALERTS`
  String get urgent_alerts_caps {
    return Intl.message(
      'URGENT ALERTS',
      name: 'urgent_alerts_caps',
      desc: '',
      args: [],
    );
  }

  /// `RECENT ACTIVITY`
  String get recent_activity_caps {
    return Intl.message(
      'RECENT ACTIVITY',
      name: 'recent_activity_caps',
      desc: '',
      args: [],
    );
  }

  /// `Recent Activity`
  String get recent_activity_title {
    return Intl.message(
      'Recent Activity',
      name: 'recent_activity_title',
      desc: '',
      args: [],
    );
  }

  /// `No recent activity yet`
  String get no_recent_activity {
    return Intl.message(
      'No recent activity yet',
      name: 'no_recent_activity',
      desc: '',
      args: [],
    );
  }

  /// `No active assignment`
  String get no_active_assignment {
    return Intl.message(
      'No active assignment',
      name: 'no_active_assignment',
      desc: '',
      args: [],
    );
  }

  /// `AVAILABLE ASSIGNMENTS`
  String get available_assignments_caps {
    return Intl.message(
      'AVAILABLE ASSIGNMENTS',
      name: 'available_assignments_caps',
      desc: '',
      args: [],
    );
  }

  /// `View All`
  String get view_all {
    return Intl.message('View All', name: 'view_all', desc: '', args: []);
  }

  /// `Available`
  String get available {
    return Intl.message('Available', name: 'available', desc: '', args: []);
  }

  /// `Busy`
  String get busy {
    return Intl.message('Busy', name: 'busy', desc: '', args: []);
  }

  /// `VISITS DONE`
  String get visits_done_caps {
    return Intl.message(
      'VISITS DONE',
      name: 'visits_done_caps',
      desc: '',
      args: [],
    );
  }

  /// `TODAY'S GOAL`
  String get today_goal_caps {
    return Intl.message(
      'TODAY\'S GOAL',
      name: 'today_goal_caps',
      desc: '',
      args: [],
    );
  }

  /// `ACCEPTED`
  String get accepted_caps {
    return Intl.message('ACCEPTED', name: 'accepted_caps', desc: '', args: []);
  }

  /// `SCHEDULED`
  String get scheduled_caps {
    return Intl.message(
      'SCHEDULED',
      name: 'scheduled_caps',
      desc: '',
      args: [],
    );
  }

  /// `NIS`
  String get nis_label {
    return Intl.message('NIS', name: 'nis_label', desc: '', args: []);
  }

  /// `Years Old`
  String get yrs_old {
    return Intl.message('Years Old', name: 'yrs_old', desc: '', args: []);
  }

  /// `Navigate`
  String get navigate_action {
    return Intl.message(
      'Navigate',
      name: 'navigate_action',
      desc: '',
      args: [],
    );
  }

  /// `Start Visit`
  String get start_visit {
    return Intl.message('Start Visit', name: 'start_visit', desc: '', args: []);
  }

  /// `No available assignments`
  String get no_available_assignments {
    return Intl.message(
      'No available assignments',
      name: 'no_available_assignments',
      desc: '',
      args: [],
    );
  }

  /// `No recent payouts`
  String get no_recent_payouts {
    return Intl.message(
      'No recent payouts',
      name: 'no_recent_payouts',
      desc: '',
      args: [],
    );
  }

  /// `View on Map`
  String get view_on_map {
    return Intl.message('View on Map', name: 'view_on_map', desc: '', args: []);
  }

  /// `SLOTS`
  String get slots_label_caps {
    return Intl.message('SLOTS', name: 'slots_label_caps', desc: '', args: []);
  }

  /// `MON`
  String get mon_short {
    return Intl.message('MON', name: 'mon_short', desc: '', args: []);
  }

  /// `TUE`
  String get tue_short {
    return Intl.message('TUE', name: 'tue_short', desc: '', args: []);
  }

  /// `WED`
  String get wed_short {
    return Intl.message('WED', name: 'wed_short', desc: '', args: []);
  }

  /// `THU`
  String get thu_short {
    return Intl.message('THU', name: 'thu_short', desc: '', args: []);
  }

  /// `FRI`
  String get fri_short {
    return Intl.message('FRI', name: 'fri_short', desc: '', args: []);
  }

  /// `SAT`
  String get sat_short {
    return Intl.message('SAT', name: 'sat_short', desc: '', args: []);
  }

  /// `SUN`
  String get sun_short {
    return Intl.message('SUN', name: 'sun_short', desc: '', args: []);
  }

  /// `AVAILABLE`
  String get available_caps {
    return Intl.message(
      'AVAILABLE',
      name: 'available_caps',
      desc: '',
      args: [],
    );
  }

  /// `Patients`
  String get patients_label {
    return Intl.message('Patients', name: 'patients_label', desc: '', args: []);
  }

  /// `Last visit`
  String get last_visit {
    return Intl.message('Last visit', name: 'last_visit', desc: '', args: []);
  }

  /// `Chief Complaint`
  String get chief_complaint_hint {
    return Intl.message(
      'Chief Complaint',
      name: 'chief_complaint_hint',
      desc: '',
      args: [],
    );
  }

  /// `History of Present Illness`
  String get history_present_illness_hint {
    return Intl.message(
      'History of Present Illness',
      name: 'history_present_illness_hint',
      desc: '',
      args: [],
    );
  }

  /// `Physical Examination`
  String get physical_examination_hint {
    return Intl.message(
      'Physical Examination',
      name: 'physical_examination_hint',
      desc: '',
      args: [],
    );
  }

  /// `Clinical Findings`
  String get clinical_findings_hint {
    return Intl.message(
      'Clinical Findings',
      name: 'clinical_findings_hint',
      desc: '',
      args: [],
    );
  }

  /// `Assessment / Diagnosis`
  String get assessment_diagnosis_hint {
    return Intl.message(
      'Assessment / Diagnosis',
      name: 'assessment_diagnosis_hint',
      desc: '',
      args: [],
    );
  }

  /// `Treatment Given`
  String get treatment_given_hint {
    return Intl.message(
      'Treatment Given',
      name: 'treatment_given_hint',
      desc: '',
      args: [],
    );
  }

  /// `Follow-up Needed`
  String get follow_up_needed_hint {
    return Intl.message(
      'Follow-up Needed',
      name: 'follow_up_needed_hint',
      desc: '',
      args: [],
    );
  }

  /// `Doctor's Signature`
  String get doctor_signature_hint {
    return Intl.message(
      'Doctor\'s Signature',
      name: 'doctor_signature_hint',
      desc: '',
      args: [],
    );
  }

  /// `Signature is required`
  String get signature_is_required {
    return Intl.message(
      'Signature is required',
      name: 'signature_is_required',
      desc: '',
      args: [],
    );
  }

  /// `LOCATION`
  String get location_label_caps {
    return Intl.message(
      'LOCATION',
      name: 'location_label_caps',
      desc: '',
      args: [],
    );
  }

  /// `Directions`
  String get directions_action {
    return Intl.message(
      'Directions',
      name: 'directions_action',
      desc: '',
      args: [],
    );
  }

  /// `Your patient visit report has been submitted and processed successfully.`
  String get visit_summary_desc {
    return Intl.message(
      'Your patient visit report has been submitted and processed successfully.',
      name: 'visit_summary_desc',
      desc: '',
      args: [],
    );
  }

  /// `Visit Details`
  String get visit_details {
    return Intl.message(
      'Visit Details',
      name: 'visit_details',
      desc: '',
      args: [],
    );
  }

  /// `Upcoming`
  String get upcoming_label {
    return Intl.message('Upcoming', name: 'upcoming_label', desc: '', args: []);
  }

  /// `History`
  String get history_label {
    return Intl.message('History', name: 'history_label', desc: '', args: []);
  }

  /// `EARNINGS FOR THIS VISIT`
  String get earnings_label_caps {
    return Intl.message(
      'EARNINGS FOR THIS VISIT',
      name: 'earnings_label_caps',
      desc: '',
      args: [],
    );
  }

  /// `PROCESSED`
  String get processed_caps {
    return Intl.message(
      'PROCESSED',
      name: 'processed_caps',
      desc: '',
      args: [],
    );
  }

  /// `Payment Status`
  String get payment_status {
    return Intl.message(
      'Payment Status',
      name: 'payment_status',
      desc: '',
      args: [],
    );
  }

  /// `Not scheduled`
  String get not_scheduled {
    return Intl.message(
      'Not scheduled',
      name: 'not_scheduled',
      desc: '',
      args: [],
    );
  }

  /// `Accept`
  String get accept_label {
    return Intl.message('Accept', name: 'accept_label', desc: '', args: []);
  }

  /// `View Live Area Map`
  String get view_live_area_map {
    return Intl.message(
      'View Live Area Map',
      name: 'view_live_area_map',
      desc: '',
      args: [],
    );
  }

  /// `Your Live Location`
  String get your_live_location {
    return Intl.message(
      'Your Live Location',
      name: 'your_live_location',
      desc: '',
      args: [],
    );
  }

  /// `Location unavailable`
  String get location_unavailable {
    return Intl.message(
      'Location unavailable',
      name: 'location_unavailable',
      desc: '',
      args: [],
    );
  }

  /// `Profile updated successfully!`
  String get profile_updated_successfully {
    return Intl.message(
      'Profile updated successfully!',
      name: 'profile_updated_successfully',
      desc: '',
      args: [],
    );
  }

  /// `Help us provide better care by completing your health profile. This information is kept strictly confidential.`
  String get health_profile_description {
    return Intl.message(
      'Help us provide better care by completing your health profile. This information is kept strictly confidential.',
      name: 'health_profile_description',
      desc: '',
      args: [],
    );
  }

  /// `e.g. Jonathan Doe`
  String get fullname_hint {
    return Intl.message(
      'e.g. Jonathan Doe',
      name: 'fullname_hint',
      desc: '',
      args: [],
    );
  }

  /// `+201000000000`
  String get phone_hint {
    return Intl.message(
      '+201000000000',
      name: 'phone_hint',
      desc: '',
      args: [],
    );
  }

  /// `Bio`
  String get bio_label {
    return Intl.message('Bio', name: 'bio_label', desc: '', args: []);
  }

  /// `Diabetes`
  String get diabetes {
    return Intl.message('Diabetes', name: 'diabetes', desc: '', args: []);
  }

  /// `Hypertension`
  String get hypertension {
    return Intl.message(
      'Hypertension',
      name: 'hypertension',
      desc: '',
      args: [],
    );
  }

  /// `Asthma`
  String get asthma {
    return Intl.message('Asthma', name: 'asthma', desc: '', args: []);
  }

  /// `Arthritis`
  String get arthritis {
    return Intl.message('Arthritis', name: 'arthritis', desc: '', args: []);
  }

  /// `Heart Disease`
  String get heart_disease {
    return Intl.message(
      'Heart Disease',
      name: 'heart_disease',
      desc: '',
      args: [],
    );
  }

  /// `Forgot Password?`
  String get forgot_password_title {
    return Intl.message(
      'Forgot Password?',
      name: 'forgot_password_title',
      desc: '',
      args: [],
    );
  }

  /// `Enter your registered email address or phone\nnumber. We'll send you a link to reset your\npassword.`
  String get forgot_password_desc {
    return Intl.message(
      'Enter your registered email address or phone\nnumber. We\'ll send you a link to reset your\npassword.',
      name: 'forgot_password_desc',
      desc: '',
      args: [],
    );
  }

  /// `Email or Phone Number`
  String get email_or_phone_label {
    return Intl.message(
      'Email or Phone Number',
      name: 'email_or_phone_label',
      desc: '',
      args: [],
    );
  }

  /// `e.g. name@email.com or +1...`
  String get email_or_phone_hint {
    return Intl.message(
      'e.g. name@email.com or +1...',
      name: 'email_or_phone_hint',
      desc: '',
      args: [],
    );
  }

  /// `Send Reset Link`
  String get send_reset_link {
    return Intl.message(
      'Send Reset Link',
      name: 'send_reset_link',
      desc: '',
      args: [],
    );
  }

  /// `Remember your password? `
  String get remember_password_q {
    return Intl.message(
      'Remember your password? ',
      name: 'remember_password_q',
      desc: '',
      args: [],
    );
  }

  /// `Need help? Contact Qospedale Support`
  String get need_help_contact {
    return Intl.message(
      'Need help? Contact Qospedale Support',
      name: 'need_help_contact',
      desc: '',
      args: [],
    );
  }

  /// `Create New Password`
  String get create_new_password_title {
    return Intl.message(
      'Create New Password',
      name: 'create_new_password_title',
      desc: '',
      args: [],
    );
  }

  /// `Your new password must be unique and\ndifferent from previous passwords used.`
  String get create_new_password_desc {
    return Intl.message(
      'Your new password must be unique and\ndifferent from previous passwords used.',
      name: 'create_new_password_desc',
      desc: '',
      args: [],
    );
  }

  /// `New Password`
  String get new_password_label {
    return Intl.message(
      'New Password',
      name: 'new_password_label',
      desc: '',
      args: [],
    );
  }

  /// `HealthPass123`
  String get new_password_hint {
    return Intl.message(
      'HealthPass123',
      name: 'new_password_hint',
      desc: '',
      args: [],
    );
  }

  /// `PASSWORD STRENGTH`
  String get password_strength_label {
    return Intl.message(
      'PASSWORD STRENGTH',
      name: 'password_strength_label',
      desc: '',
      args: [],
    );
  }

  /// `Strong`
  String get password_strength_strong {
    return Intl.message(
      'Strong',
      name: 'password_strength_strong',
      desc: '',
      args: [],
    );
  }

  /// `Confirm New Password`
  String get confirm_new_password_label {
    return Intl.message(
      'Confirm New Password',
      name: 'confirm_new_password_label',
      desc: '',
      args: [],
    );
  }

  /// `Repeat new password`
  String get confirm_new_password_hint {
    return Intl.message(
      'Repeat new password',
      name: 'confirm_new_password_hint',
      desc: '',
      args: [],
    );
  }

  /// `SECURITY CHECKLIST`
  String get security_checklist_title {
    return Intl.message(
      'SECURITY CHECKLIST',
      name: 'security_checklist_title',
      desc: '',
      args: [],
    );
  }

  /// `At least 8 characters long`
  String get checklist_at_least_8 {
    return Intl.message(
      'At least 8 characters long',
      name: 'checklist_at_least_8',
      desc: '',
      args: [],
    );
  }

  /// `Include one special character (@#!)`
  String get checklist_special_char {
    return Intl.message(
      'Include one special character (@#!)',
      name: 'checklist_special_char',
      desc: '',
      args: [],
    );
  }

  /// `Include at least one number`
  String get checklist_one_number {
    return Intl.message(
      'Include at least one number',
      name: 'checklist_one_number',
      desc: '',
      args: [],
    );
  }

  /// `Update Password`
  String get update_password_button {
    return Intl.message(
      'Update Password',
      name: 'update_password_button',
      desc: '',
      args: [],
    );
  }

  /// `Back to Sign In`
  String get back_to_sign_in {
    return Intl.message(
      'Back to Sign In',
      name: 'back_to_sign_in',
      desc: '',
      args: [],
    );
  }

  /// `Verification Code`
  String get verification_code_title {
    return Intl.message(
      'Verification Code',
      name: 'verification_code_title',
      desc: '',
      args: [],
    );
  }

  /// `We sent a 6-digit code to your WhatsApp at\n+1 234 ••• ••01`
  String get verification_code_desc {
    return Intl.message(
      'We sent a 6-digit code to your WhatsApp at\n+1 234 ••• ••01',
      name: 'verification_code_desc',
      desc: '',
      args: [],
    );
  }

  /// `Didn't receive a code?`
  String get didnt_receive_code {
    return Intl.message(
      'Didn\'t receive a code?',
      name: 'didnt_receive_code',
      desc: '',
      args: [],
    );
  }

  /// `Resend code in `
  String get resend_code_prefix {
    return Intl.message(
      'Resend code in ',
      name: 'resend_code_prefix',
      desc: '',
      args: [],
    );
  }

  /// `Verify & Continue`
  String get verify_continue_button {
    return Intl.message(
      'Verify & Continue',
      name: 'verify_continue_button',
      desc: '',
      args: [],
    );
  }

  /// `Use SMS instead`
  String get use_sms_instead {
    return Intl.message(
      'Use SMS instead',
      name: 'use_sms_instead',
      desc: '',
      args: [],
    );
  }

  /// `Password Reset Successful!`
  String get password_reset_success_title {
    return Intl.message(
      'Password Reset Successful!',
      name: 'password_reset_success_title',
      desc: '',
      args: [],
    );
  }

  /// `Your password has been updated. You can\nnow log in to your account with your new\ncredentials.`
  String get password_reset_success_desc {
    return Intl.message(
      'Your password has been updated. You can\nnow log in to your account with your new\ncredentials.',
      name: 'password_reset_success_desc',
      desc: '',
      args: [],
    );
  }

  /// `Back to Login`
  String get back_to_login_button {
    return Intl.message(
      'Back to Login',
      name: 'back_to_login_button',
      desc: '',
      args: [],
    );
  }

  /// `Complete Your Request`
  String get complete_request {
    return Intl.message(
      'Complete Your Request',
      name: 'complete_request',
      desc: '',
      args: [],
    );
  }

  /// `Schedule Visit`
  String get schedule_visit {
    return Intl.message(
      'Schedule Visit',
      name: 'schedule_visit',
      desc: '',
      args: [],
    );
  }

  /// `Priority Level`
  String get priority_level {
    return Intl.message(
      'Priority Level',
      name: 'priority_level',
      desc: '',
      args: [],
    );
  }

  /// `Reason for visit (Notes)`
  String get reason_for_visit {
    return Intl.message(
      'Reason for visit (Notes)',
      name: 'reason_for_visit',
      desc: '',
      args: [],
    );
  }

  /// `Confirm & Continue`
  String get confirm_continue {
    return Intl.message(
      'Confirm & Continue',
      name: 'confirm_continue',
      desc: '',
      args: [],
    );
  }

  /// `Please enter street name`
  String get enter_street_name {
    return Intl.message(
      'Please enter street name',
      name: 'enter_street_name',
      desc: '',
      args: [],
    );
  }

  /// `Please enter city`
  String get enter_city {
    return Intl.message(
      'Please enter city',
      name: 'enter_city',
      desc: '',
      args: [],
    );
  }

  /// `Please enter house number`
  String get enter_house_number {
    return Intl.message(
      'Please enter house number',
      name: 'enter_house_number',
      desc: '',
      args: [],
    );
  }

  /// `Please provide a reason for the visit`
  String get provide_reason {
    return Intl.message(
      'Please provide a reason for the visit',
      name: 'provide_reason',
      desc: '',
      args: [],
    );
  }

  /// `Selected time must be in the future`
  String get time_future {
    return Intl.message(
      'Selected time must be in the future',
      name: 'time_future',
      desc: '',
      args: [],
    );
  }

  /// `Visit completed successfully!`
  String get visit_completed_success {
    return Intl.message(
      'Visit completed successfully!',
      name: 'visit_completed_success',
      desc: '',
      args: [],
    );
  }

  /// `Visit Completed`
  String get visit_completed {
    return Intl.message(
      'Visit Completed',
      name: 'visit_completed',
      desc: '',
      args: [],
    );
  }

  /// `The visit has been successfully completed. Thank you for your service.`
  String get visit_completed_desc {
    return Intl.message(
      'The visit has been successfully completed. Thank you for your service.',
      name: 'visit_completed_desc',
      desc: '',
      args: [],
    );
  }

  /// `LIVE`
  String get live_label {
    return Intl.message('LIVE', name: 'live_label', desc: '', args: []);
  }

  /// `Return Home`
  String get return_home {
    return Intl.message('Return Home', name: 'return_home', desc: '', args: []);
  }

  /// `Complete Visit`
  String get complete_visit {
    return Intl.message(
      'Complete Visit',
      name: 'complete_visit',
      desc: '',
      args: [],
    );
  }

  /// `View Tracking`
  String get view_tracking {
    return Intl.message(
      'View Tracking',
      name: 'view_tracking',
      desc: '',
      args: [],
    );
  }

  /// `Are you sure you want to mark this visit as completed? This action cannot be undone.`
  String get complete_visit_confirm_desc {
    return Intl.message(
      'Are you sure you want to mark this visit as completed? This action cannot be undone.',
      name: 'complete_visit_confirm_desc',
      desc: '',
      args: [],
    );
  }

  /// `Review Booking`
  String get review_booking {
    return Intl.message(
      'Review Booking',
      name: 'review_booking',
      desc: '',
      args: [],
    );
  }

  /// `Would you recommend this doctor?`
  String get would_recommend {
    return Intl.message(
      'Would you recommend this doctor?',
      name: 'would_recommend',
      desc: '',
      args: [],
    );
  }

  /// `Comments (Optional)`
  String get comments_optional {
    return Intl.message(
      'Comments (Optional)',
      name: 'comments_optional',
      desc: '',
      args: [],
    );
  }

  /// `Tell us more about your experience...`
  String get write_something {
    return Intl.message(
      'Tell us more about your experience...',
      name: 'write_something',
      desc: '',
      args: [],
    );
  }

  /// `No`
  String get no_label {
    return Intl.message('No', name: 'no_label', desc: '', args: []);
  }

  /// `Submit Review`
  String get submit_review {
    return Intl.message(
      'Submit Review',
      name: 'submit_review',
      desc: '',
      args: [],
    );
  }

  /// `Review submitted successfully`
  String get review_submitted {
    return Intl.message(
      'Review submitted successfully',
      name: 'review_submitted',
      desc: '',
      args: [],
    );
  }

  /// `Booking Successful`
  String get payment_success_title {
    return Intl.message(
      'Booking Successful',
      name: 'payment_success_title',
      desc: '',
      args: [],
    );
  }

  /// `Your request has been received`
  String get payment_success_subtitle {
    return Intl.message(
      'Your request has been received',
      name: 'payment_success_subtitle',
      desc: '',
      args: [],
    );
  }

  /// `DISPATCH`
  String get payment_dispatch_label {
    return Intl.message(
      'DISPATCH',
      name: 'payment_dispatch_label',
      desc: '',
      args: [],
    );
  }

  /// `Booking Summary`
  String get payment_booking_summary {
    return Intl.message(
      'Booking Summary',
      name: 'payment_booking_summary',
      desc: '',
      args: [],
    );
  }

  /// `#BK-{id}`
  String payment_booking_ref(Object id) {
    return Intl.message(
      '#BK-$id',
      name: 'payment_booking_ref',
      desc: '',
      args: [id],
    );
  }

  /// `TOTAL AMOUNT`
  String get payment_total_amount_label {
    return Intl.message(
      'TOTAL AMOUNT',
      name: 'payment_total_amount_label',
      desc: '',
      args: [],
    );
  }

  /// `Booked on {dateTime}`
  String payment_booked_on(Object dateTime) {
    return Intl.message(
      'Booked on $dateTime',
      name: 'payment_booked_on',
      desc: '',
      args: [dateTime],
    );
  }

  /// `Questions about your booking?`
  String get payment_questions_booking {
    return Intl.message(
      'Questions about your booking?',
      name: 'payment_questions_booking',
      desc: '',
      args: [],
    );
  }

  /// `Contact Support`
  String get payment_contact_support {
    return Intl.message(
      'Contact Support',
      name: 'payment_contact_support',
      desc: '',
      args: [],
    );
  }

  /// `View My Bookings`
  String get payment_view_my_bookings {
    return Intl.message(
      'View My Bookings',
      name: 'payment_view_my_bookings',
      desc: '',
      args: [],
    );
  }

  /// `Medical Records`
  String get medical_records {
    return Intl.message(
      'Medical Records',
      name: 'medical_records',
      desc: '',
      args: [],
    );
  }

  /// `Back to Home`
  String get payment_back_to_home {
    return Intl.message(
      'Back to Home',
      name: 'payment_back_to_home',
      desc: '',
      args: [],
    );
  }

  /// `New Conversation`
  String get add_chat_title {
    return Intl.message(
      'New Conversation',
      name: 'add_chat_title',
      desc: '',
      args: [],
    );
  }

  /// `Start a chat with your doctor or support`
  String get add_chat_subtitle {
    return Intl.message(
      'Start a chat with your doctor or support',
      name: 'add_chat_subtitle',
      desc: '',
      args: [],
    );
  }

  /// `My Doctor`
  String get chat_with_doctor {
    return Intl.message(
      'My Doctor',
      name: 'chat_with_doctor',
      desc: '',
      args: [],
    );
  }

  /// `Support`
  String get chat_with_support {
    return Intl.message(
      'Support',
      name: 'chat_with_support',
      desc: '',
      args: [],
    );
  }

  /// `Select Doctor`
  String get select_doctor_title {
    return Intl.message(
      'Select Doctor',
      name: 'select_doctor_title',
      desc: '',
      args: [],
    );
  }

  /// `Choose from your booked doctors`
  String get select_doctor_subtitle {
    return Intl.message(
      'Choose from your booked doctors',
      name: 'select_doctor_subtitle',
      desc: '',
      args: [],
    );
  }

  /// `Choose a doctor...`
  String get choose_doctor_hint {
    return Intl.message(
      'Choose a doctor...',
      name: 'choose_doctor_hint',
      desc: '',
      args: [],
    );
  }

  /// `Unknown Doctor`
  String get unknown_doctor {
    return Intl.message(
      'Unknown Doctor',
      name: 'unknown_doctor',
      desc: '',
      args: [],
    );
  }

  /// `Available`
  String get availability_available {
    return Intl.message(
      'Available',
      name: 'availability_available',
      desc: '',
      args: [],
    );
  }

  /// `Busy`
  String get availability_busy {
    return Intl.message('Busy', name: 'availability_busy', desc: '', args: []);
  }

  /// `Offline`
  String get availability_offline {
    return Intl.message(
      'Offline',
      name: 'availability_offline',
      desc: '',
      args: [],
    );
  }

  /// `Support Team`
  String get support_team_title {
    return Intl.message(
      'Support Team',
      name: 'support_team_title',
      desc: '',
      args: [],
    );
  }

  /// `Our team is ready to help you`
  String get support_team_subtitle {
    return Intl.message(
      'Our team is ready to help you',
      name: 'support_team_subtitle',
      desc: '',
      args: [],
    );
  }

  /// `Hospedale Support`
  String get hospedale_support {
    return Intl.message(
      'Hospedale Support',
      name: 'hospedale_support',
      desc: '',
      args: [],
    );
  }

  /// `Available 24 / 7 to assist you with any question`
  String get support_description {
    return Intl.message(
      'Available 24 / 7 to assist you with any question',
      name: 'support_description',
      desc: '',
      args: [],
    );
  }

  /// `Online now`
  String get online_now {
    return Intl.message('Online now', name: 'online_now', desc: '', args: []);
  }

  /// `No doctors found`
  String get no_doctors_found {
    return Intl.message(
      'No doctors found',
      name: 'no_doctors_found',
      desc: '',
      args: [],
    );
  }

  /// `Book an appointment first to start chatting`
  String get no_doctors_description {
    return Intl.message(
      'Book an appointment first to start chatting',
      name: 'no_doctors_description',
      desc: '',
      args: [],
    );
  }

  /// `Retry`
  String get retry {
    return Intl.message('Retry', name: 'retry', desc: '', args: []);
  }

  /// `Visit Not Found`
  String get visit_not_found_title {
    return Intl.message(
      'Visit Not Found',
      name: 'visit_not_found_title',
      desc: '',
      args: [],
    );
  }

  /// `This visit could not be found. It may have been removed, cancelled, or is not assigned to you.`
  String get visit_not_found_desc {
    return Intl.message(
      'This visit could not be found. It may have been removed, cancelled, or is not assigned to you.',
      name: 'visit_not_found_desc',
      desc: '',
      args: [],
    );
  }

  /// `Write your first message`
  String get message_write_subtitle {
    return Intl.message(
      'Write your first message',
      name: 'message_write_subtitle',
      desc: '',
      args: [],
    );
  }

  /// `Hello doctor, I need help...`
  String get message_hint_doctor {
    return Intl.message(
      'Hello doctor, I need help...',
      name: 'message_hint_doctor',
      desc: '',
      args: [],
    );
  }

  /// `Hello support, I need assistance...`
  String get message_hint_support {
    return Intl.message(
      'Hello support, I need assistance...',
      name: 'message_hint_support',
      desc: '',
      args: [],
    );
  }

  /// `Start Chat with Doctor`
  String get start_chat_doctor {
    return Intl.message(
      'Start Chat with Doctor',
      name: 'start_chat_doctor',
      desc: '',
      args: [],
    );
  }

  /// `Contact Support`
  String get contact_support {
    return Intl.message(
      'Contact Support',
      name: 'contact_support',
      desc: '',
      args: [],
    );
  }

  /// `Please enter a message`
  String get please_enter_message {
    return Intl.message(
      'Please enter a message',
      name: 'please_enter_message',
      desc: '',
      args: [],
    );
  }

  /// `Please select a doctor`
  String get please_select_doctor {
    return Intl.message(
      'Please select a doctor',
      name: 'please_select_doctor',
      desc: '',
      args: [],
    );
  }

  /// `View Details`
  String get view_details {
    return Intl.message(
      'View Details',
      name: 'view_details',
      desc: '',
      args: [],
    );
  }

  /// `Description`
  String get description {
    return Intl.message('Description', name: 'description', desc: '', args: []);
  }

  /// `Category`
  String get category {
    return Intl.message('Category', name: 'category', desc: '', args: []);
  }

  /// `Delivery Type`
  String get delivery_type {
    return Intl.message(
      'Delivery Type',
      name: 'delivery_type',
      desc: '',
      args: [],
    );
  }

  /// `Classification`
  String get classification {
    return Intl.message(
      'Classification',
      name: 'classification',
      desc: '',
      args: [],
    );
  }

  /// `Frequency`
  String get frequency {
    return Intl.message('Frequency', name: 'frequency', desc: '', args: []);
  }

  /// `Home`
  String get delivery_home {
    return Intl.message('Home', name: 'delivery_home', desc: '', args: []);
  }

  /// `Clinic`
  String get delivery_clinic {
    return Intl.message('Clinic', name: 'delivery_clinic', desc: '', args: []);
  }

  /// `Private`
  String get class_private {
    return Intl.message('Private', name: 'class_private', desc: '', args: []);
  }

  /// `Public`
  String get class_public {
    return Intl.message('Public', name: 'class_public', desc: '', args: []);
  }

  /// `One-time`
  String get freq_onetime {
    return Intl.message('One-time', name: 'freq_onetime', desc: '', args: []);
  }

  /// `Delete Account`
  String get delete_account {
    return Intl.message(
      'Delete Account',
      name: 'delete_account',
      desc: '',
      args: [],
    );
  }

  /// `Deleting your account will remove all your personal information and medical records from our system. Are you sure you want to delete your account?`
  String get delete_account_desc {
    return Intl.message(
      'Deleting your account will remove all your personal information and medical records from our system. Are you sure you want to delete your account?',
      name: 'delete_account_desc',
      desc: '',
      args: [],
    );
  }

  /// `I agree to delete my account`
  String get delete_account_confirm {
    return Intl.message(
      'I agree to delete my account',
      name: 'delete_account_confirm',
      desc: '',
      args: [],
    );
  }

  /// `Recurring`
  String get freq_recurring {
    return Intl.message(
      'Recurring',
      name: 'freq_recurring',
      desc: '',
      args: [],
    );
  }

  /// `Fetching clinical records...`
  String get fetching_clinical_records {
    return Intl.message(
      'Fetching clinical records...',
      name: 'fetching_clinical_records',
      desc: '',
      args: [],
    );
  }

  /// `Failed to Load Records`
  String get failed_to_load_records {
    return Intl.message(
      'Failed to Load Records',
      name: 'failed_to_load_records',
      desc: '',
      args: [],
    );
  }

  /// `CLINICAL PORTAL ACTIVE`
  String get clinical_portal_active {
    return Intl.message(
      'CLINICAL PORTAL ACTIVE',
      name: 'clinical_portal_active',
      desc: '',
      args: [],
    );
  }

  /// `Access your official medical records, clinical observations, and active prescriptions signed by your clinician.`
  String get clinical_portal_desc {
    return Intl.message(
      'Access your official medical records, clinical observations, and active prescriptions signed by your clinician.',
      name: 'clinical_portal_desc',
      desc: '',
      args: [],
    );
  }

  /// `All`
  String get emr_tab_all {
    return Intl.message('All', name: 'emr_tab_all', desc: '', args: []);
  }

  /// `Observations`
  String get emr_tab_observation {
    return Intl.message(
      'Observations',
      name: 'emr_tab_observation',
      desc: '',
      args: [],
    );
  }

  /// `Conditions`
  String get emr_tab_condition {
    return Intl.message(
      'Conditions',
      name: 'emr_tab_condition',
      desc: '',
      args: [],
    );
  }

  /// `Prescriptions`
  String get emr_tab_medication_request {
    return Intl.message(
      'Prescriptions',
      name: 'emr_tab_medication_request',
      desc: '',
      args: [],
    );
  }

  /// `Procedures`
  String get emr_tab_procedure {
    return Intl.message(
      'Procedures',
      name: 'emr_tab_procedure',
      desc: '',
      args: [],
    );
  }

  /// `No clinical records found`
  String get no_clinical_records_found {
    return Intl.message(
      'No clinical records found',
      name: 'no_clinical_records_found',
      desc: '',
      args: [],
    );
  }

  /// `Medical Record`
  String get medical_record {
    return Intl.message(
      'Medical Record',
      name: 'medical_record',
      desc: '',
      args: [],
    );
  }

  /// `Prescribed`
  String get prescribed {
    return Intl.message('Prescribed', name: 'prescribed', desc: '', args: []);
  }

  /// `Recorded Value`
  String get emr_recorded_value {
    return Intl.message(
      'Recorded Value',
      name: 'emr_recorded_value',
      desc: '',
      args: [],
    );
  }

  /// `Instruction / Status`
  String get emr_instruction_status {
    return Intl.message(
      'Instruction / Status',
      name: 'emr_instruction_status',
      desc: '',
      args: [],
    );
  }

  /// `Assigned Provider`
  String get assigned_provider {
    return Intl.message(
      'Assigned Provider',
      name: 'assigned_provider',
      desc: '',
      args: [],
    );
  }

  /// `Coding: {value}`
  String emr_coding_label(Object value) {
    return Intl.message(
      'Coding: $value',
      name: 'emr_coding_label',
      desc: '',
      args: [value],
    );
  }

  /// `Launch Lexicon 🌐`
  String get launch_lexicon {
    return Intl.message(
      'Launch Lexicon 🌐',
      name: 'launch_lexicon',
      desc: '',
      args: [],
    );
  }

  /// `Clinically Signed`
  String get clinically_signed {
    return Intl.message(
      'Clinically Signed',
      name: 'clinically_signed',
      desc: '',
      args: [],
    );
  }

  /// `Awaiting Signature`
  String get awaiting_signature {
    return Intl.message(
      'Awaiting Signature',
      name: 'awaiting_signature',
      desc: '',
      args: [],
    );
  }

  /// `Signed on {date}`
  String signed_on(Object date) {
    return Intl.message(
      'Signed on $date',
      name: 'signed_on',
      desc: '',
      args: [date],
    );
  }

  /// `Recent Documents`
  String get recent_documents {
    return Intl.message(
      'Recent Documents',
      name: 'recent_documents',
      desc: '',
      args: [],
    );
  }

  /// `Upload`
  String get upload {
    return Intl.message('Upload', name: 'upload', desc: '', args: []);
  }

  /// `Recent Lab Results`
  String get recent_lab_results {
    return Intl.message(
      'Recent Lab Results',
      name: 'recent_lab_results',
      desc: '',
      args: [],
    );
  }

  /// `Home hospitalization`
  String get home_hospitalization {
    return Intl.message(
      'Home hospitalization',
      name: 'home_hospitalization',
      desc: '',
      args: [],
    );
  }

  /// `Physical therapy`
  String get physical_therapy {
    return Intl.message(
      'Physical therapy',
      name: 'physical_therapy',
      desc: '',
      args: [],
    );
  }

  /// `Vital Signs`
  String get vital_signs {
    return Intl.message('Vital Signs', name: 'vital_signs', desc: '', args: []);
  }

  /// `Delete`
  String get delete {
    return Intl.message('Delete', name: 'delete', desc: '', args: []);
  }

  /// `Clinical Forms`
  String get clinical_forms {
    return Intl.message(
      'Clinical Forms',
      name: 'clinical_forms',
      desc: '',
      args: [],
    );
  }

  /// `Vital Signs History`
  String get vital_signs_history {
    return Intl.message(
      'Vital Signs History',
      name: 'vital_signs_history',
      desc: '',
      args: [],
    );
  }

  /// `Latest Measurement`
  String get latest_measurement {
    return Intl.message(
      'Latest Measurement',
      name: 'latest_measurement',
      desc: '',
      args: [],
    );
  }

  /// `Temperature`
  String get temperature {
    return Intl.message('Temperature', name: 'temperature', desc: '', args: []);
  }

  /// `Blood Pressure`
  String get blood_pressure {
    return Intl.message(
      'Blood Pressure',
      name: 'blood_pressure',
      desc: '',
      args: [],
    );
  }

  /// `Heart Rate`
  String get heart_rate_label {
    return Intl.message(
      'Heart Rate',
      name: 'heart_rate_label',
      desc: '',
      args: [],
    );
  }

  /// `Weight`
  String get weight_label {
    return Intl.message('Weight', name: 'weight_label', desc: '', args: []);
  }

  /// `Blood Glucose`
  String get blood_glucose {
    return Intl.message(
      'Blood Glucose',
      name: 'blood_glucose',
      desc: '',
      args: [],
    );
  }

  /// `Systolic`
  String get systolic {
    return Intl.message('Systolic', name: 'systolic', desc: '', args: []);
  }

  /// `Diastolic`
  String get diastolic {
    return Intl.message('Diastolic', name: 'diastolic', desc: '', args: []);
  }

  /// `e.g. 37.5`
  String get temp_hint {
    return Intl.message('e.g. 37.5', name: 'temp_hint', desc: '', args: []);
  }

  /// `e.g. 120`
  String get bp_systolic_hint {
    return Intl.message(
      'e.g. 120',
      name: 'bp_systolic_hint',
      desc: '',
      args: [],
    );
  }

  /// `e.g. 80`
  String get bp_diastolic_hint {
    return Intl.message(
      'e.g. 80',
      name: 'bp_diastolic_hint',
      desc: '',
      args: [],
    );
  }

  /// `e.g. 75`
  String get heart_rate_hint {
    return Intl.message('e.g. 75', name: 'heart_rate_hint', desc: '', args: []);
  }

  /// `e.g. 98`
  String get spo2_hint {
    return Intl.message('e.g. 98', name: 'spo2_hint', desc: '', args: []);
  }

  /// `e.g. 70.5`
  String get weight_hint {
    return Intl.message('e.g. 70.5', name: 'weight_hint', desc: '', args: []);
  }

  /// `e.g. 110`
  String get glucose_hint {
    return Intl.message('e.g. 110', name: 'glucose_hint', desc: '', args: []);
  }

  /// `0 (none) – 10 (worst)`
  String get pain_hint {
    return Intl.message(
      '0 (none) – 10 (worst)',
      name: 'pain_hint',
      desc: '',
      args: [],
    );
  }

  /// `Optional clinical notes...`
  String get notes_hint {
    return Intl.message(
      'Optional clinical notes...',
      name: 'notes_hint',
      desc: '',
      args: [],
    );
  }

  /// `Vital signs recorded successfully!`
  String get vital_recorded_success {
    return Intl.message(
      'Vital signs recorded successfully!',
      name: 'vital_recorded_success',
      desc: '',
      args: [],
    );
  }

  /// `Vital signs record deleted.`
  String get vital_deleted_success {
    return Intl.message(
      'Vital signs record deleted.',
      name: 'vital_deleted_success',
      desc: '',
      args: [],
    );
  }

  /// `Are you sure you want to delete this vital signs record?`
  String get delete_vital_confirm {
    return Intl.message(
      'Are you sure you want to delete this vital signs record?',
      name: 'delete_vital_confirm',
      desc: '',
      args: [],
    );
  }

  /// `Vital Details`
  String get vital_details {
    return Intl.message(
      'Vital Details',
      name: 'vital_details',
      desc: '',
      args: [],
    );
  }

  /// `No vital signs recorded yet.`
  String get no_vitals_found {
    return Intl.message(
      'No vital signs recorded yet.',
      name: 'no_vitals_found',
      desc: '',
      args: [],
    );
  }

  /// `No latest vital signs available.`
  String get no_latest_vital {
    return Intl.message(
      'No latest vital signs available.',
      name: 'no_latest_vital',
      desc: '',
      args: [],
    );
  }

  /// `Pain Level`
  String get pain_label {
    return Intl.message('Pain Level', name: 'pain_label', desc: '', args: []);
  }

  /// `Recorded At`
  String get recorded_at {
    return Intl.message('Recorded At', name: 'recorded_at', desc: '', args: []);
  }

  /// `My Location`
  String get my_location {
    return Intl.message('My Location', name: 'my_location', desc: '', args: []);
  }

  /// `My Saved Locations`
  String get my_saved_locations {
    return Intl.message(
      'My Saved Locations',
      name: 'my_saved_locations',
      desc: '',
      args: [],
    );
  }

  /// `Street`
  String get street {
    return Intl.message('Street', name: 'street', desc: '', args: []);
  }

  /// `House Number`
  String get house_number {
    return Intl.message(
      'House Number',
      name: 'house_number',
      desc: '',
      args: [],
    );
  }

  /// `Apartment Number`
  String get apartment_number {
    return Intl.message(
      'Apartment Number',
      name: 'apartment_number',
      desc: '',
      args: [],
    );
  }

  /// `House Code`
  String get house_code {
    return Intl.message('House Code', name: 'house_code', desc: '', args: []);
  }

  /// `Respiratory Rate`
  String get respiratory_rate {
    return Intl.message(
      'Respiratory Rate',
      name: 'respiratory_rate',
      desc: '',
      args: [],
    );
  }

  /// `No saved locations yet.`
  String get no_saved_locations {
    return Intl.message(
      'No saved locations yet.',
      name: 'no_saved_locations',
      desc: '',
      args: [],
    );
  }

  /// `Add locations like Home or Work to quickly book services.`
  String get add_locations_desc {
    return Intl.message(
      'Add locations like Home or Work to quickly book services.',
      name: 'add_locations_desc',
      desc: '',
      args: [],
    );
  }

  /// `Primary Address`
  String get primary_address {
    return Intl.message(
      'Primary Address',
      name: 'primary_address',
      desc: '',
      args: [],
    );
  }

  /// `No primary address selected`
  String get no_primary_address {
    return Intl.message(
      'No primary address selected',
      name: 'no_primary_address',
      desc: '',
      args: [],
    );
  }

  /// `Set as primary`
  String get set_as_primary {
    return Intl.message(
      'Set as primary',
      name: 'set_as_primary',
      desc: '',
      args: [],
    );
  }

  /// `Add New Address`
  String get add_new_address {
    return Intl.message(
      'Add New Address',
      name: 'add_new_address',
      desc: '',
      args: [],
    );
  }

  /// `Verification of your addresses helps us match you with local providers.`
  String get address_verification_desc {
    return Intl.message(
      'Verification of your addresses helps us match you with local providers.',
      name: 'address_verification_desc',
      desc: '',
      args: [],
    );
  }

  /// `Done`
  String get done_btn {
    return Intl.message('Done', name: 'done_btn', desc: '', args: []);
  }

  /// `Add Saved Location`
  String get add_saved_location_title {
    return Intl.message(
      'Add Saved Location',
      name: 'add_saved_location_title',
      desc: '',
      args: [],
    );
  }

  /// `Label (e.g. Home, Work, Parents)`
  String get label_hint {
    return Intl.message(
      'Label (e.g. Home, Work, Parents)',
      name: 'label_hint',
      desc: '',
      args: [],
    );
  }

  /// `Address (Street, City)`
  String get address_hint {
    return Intl.message(
      'Address (Street, City)',
      name: 'address_hint',
      desc: '',
      args: [],
    );
  }

  /// `Could not detect location: {error}`
  String detect_location_error(Object error) {
    return Intl.message(
      'Could not detect location: $error',
      name: 'detect_location_error',
      desc: '',
      args: [error],
    );
  }

  /// `Set as primary location`
  String get set_as_primary_loc {
    return Intl.message(
      'Set as primary location',
      name: 'set_as_primary_loc',
      desc: '',
      args: [],
    );
  }

  /// `Save Location`
  String get save_location_btn {
    return Intl.message(
      'Save Location',
      name: 'save_location_btn',
      desc: '',
      args: [],
    );
  }

  /// `Label is required`
  String get label_required {
    return Intl.message(
      'Label is required',
      name: 'label_required',
      desc: '',
      args: [],
    );
  }

  /// `Address is required`
  String get address_required {
    return Intl.message(
      'Address is required',
      name: 'address_required',
      desc: '',
      args: [],
    );
  }

  /// `Primary`
  String get primary {
    return Intl.message('Primary', name: 'primary', desc: '', args: []);
  }

  /// `Checkout`
  String get checkout_title {
    return Intl.message('Checkout', name: 'checkout_title', desc: '', args: []);
  }

  /// `No address selected`
  String get no_address_selected {
    return Intl.message(
      'No address selected',
      name: 'no_address_selected',
      desc: '',
      args: [],
    );
  }

  /// `CONFIRM ADDRESS`
  String get confirm_address_header {
    return Intl.message(
      'CONFIRM ADDRESS',
      name: 'confirm_address_header',
      desc: '',
      args: [],
    );
  }

  /// `PRICE BREAKDOWN`
  String get price_breakdown_header {
    return Intl.message(
      'PRICE BREAKDOWN',
      name: 'price_breakdown_header',
      desc: '',
      args: [],
    );
  }

  /// `Confirm & Pay`
  String get confirm_pay {
    return Intl.message(
      'Confirm & Pay',
      name: 'confirm_pay',
      desc: '',
      args: [],
    );
  }

  /// `Selected Address`
  String get selected_address_label {
    return Intl.message(
      'Selected Address',
      name: 'selected_address_label',
      desc: '',
      args: [],
    );
  }

  /// `Booking Fee`
  String get booking_fee_label {
    return Intl.message(
      'Booking Fee',
      name: 'booking_fee_label',
      desc: '',
      args: [],
    );
  }

  /// `Total Amount`
  String get total_amount_label {
    return Intl.message(
      'Total Amount',
      name: 'total_amount_label',
      desc: '',
      args: [],
    );
  }

  /// `VETTED PRO`
  String get vetted_pro_badge {
    return Intl.message(
      'VETTED PRO',
      name: 'vetted_pro_badge',
      desc: '',
      args: [],
    );
  }

  /// `SECURE PAY`
  String get secure_pay_badge {
    return Intl.message(
      'SECURE PAY',
      name: 'secure_pay_badge',
      desc: '',
      args: [],
    );
  }

  /// `INSURED`
  String get insured_badge {
    return Intl.message('INSURED', name: 'insured_badge', desc: '', args: []);
  }

  /// `Payment Method`
  String get payment_method_title {
    return Intl.message(
      'Payment Method',
      name: 'payment_method_title',
      desc: '',
      args: [],
    );
  }

  /// `Choose Payment`
  String get choose_payment_header {
    return Intl.message(
      'Choose Payment',
      name: 'choose_payment_header',
      desc: '',
      args: [],
    );
  }

  /// `Choose how you'd like to pay for your home visit.`
  String get choose_payment_subtitle {
    return Intl.message(
      'Choose how you\'d like to pay for your home visit.',
      name: 'choose_payment_subtitle',
      desc: '',
      args: [],
    );
  }

  /// `Visa`
  String get visa_label {
    return Intl.message('Visa', name: 'visa_label', desc: '', args: []);
  }

  /// `Cash`
  String get cash_label {
    return Intl.message('Cash', name: 'cash_label', desc: '', args: []);
  }

  /// `Pay at the home visit`
  String get cash_subtitle {
    return Intl.message(
      'Pay at the home visit',
      name: 'cash_subtitle',
      desc: '',
      args: [],
    );
  }

  /// `Add New Card`
  String get add_new_card {
    return Intl.message(
      'Add New Card',
      name: 'add_new_card',
      desc: '',
      args: [],
    );
  }

  /// `SECURE & ENCRYPTED`
  String get secure_encrypted_badge {
    return Intl.message(
      'SECURE & ENCRYPTED',
      name: 'secure_encrypted_badge',
      desc: '',
      args: [],
    );
  }

  /// `Booking Total`
  String get booking_total_label {
    return Intl.message(
      'Booking Total',
      name: 'booking_total_label',
      desc: '',
      args: [],
    );
  }

  /// `Tax included`
  String get tax_included_label {
    return Intl.message(
      'Tax included',
      name: 'tax_included_label',
      desc: '',
      args: [],
    );
  }

  /// `Continue to Booking`
  String get continue_to_booking {
    return Intl.message(
      'Continue to Booking',
      name: 'continue_to_booking',
      desc: '',
      args: [],
    );
  }

  /// `Back`
  String get back_label {
    return Intl.message('Back', name: 'back_label', desc: '', args: []);
  }

  /// `Verification Pending`
  String get pending_verification {
    return Intl.message(
      'Verification Pending',
      name: 'pending_verification',
      desc: '',
      args: [],
    );
  }

  /// `Identity Verified`
  String get identity_verified {
    return Intl.message(
      'Identity Verified',
      name: 'identity_verified',
      desc: '',
      args: [],
    );
  }

  /// `Verification Rejected`
  String get verification_rejected {
    return Intl.message(
      'Verification Rejected',
      name: 'verification_rejected',
      desc: '',
      args: [],
    );
  }

  /// `Identity Not Verified`
  String get not_verified {
    return Intl.message(
      'Identity Not Verified',
      name: 'not_verified',
      desc: '',
      args: [],
    );
  }

  /// `To access all professional medical services, please submit your National ID for verification.`
  String get verify_identity_desc {
    return Intl.message(
      'To access all professional medical services, please submit your National ID for verification.',
      name: 'verify_identity_desc',
      desc: '',
      args: [],
    );
  }

  /// `Your document is currently being reviewed by our team. We'll update you soon.`
  String get pending_verification_desc {
    return Intl.message(
      'Your document is currently being reviewed by our team. We\'ll update you soon.',
      name: 'pending_verification_desc',
      desc: '',
      args: [],
    );
  }

  /// `Thank you! Your identity has been successfully verified.`
  String get verified_desc {
    return Intl.message(
      'Thank you! Your identity has been successfully verified.',
      name: 'verified_desc',
      desc: '',
      args: [],
    );
  }

  /// `Upload ID Document`
  String get upload_id_document {
    return Intl.message(
      'Upload ID Document',
      name: 'upload_id_document',
      desc: '',
      args: [],
    );
  }

  /// `Your document did not meet our requirements. Please submit again.`
  String get verification_rejected_desc {
    return Intl.message(
      'Your document did not meet our requirements. Please submit again.',
      name: 'verification_rejected_desc',
      desc: '',
      args: [],
    );
  }

  /// `National ID Number`
  String get national_id_number {
    return Intl.message(
      'National ID Number',
      name: 'national_id_number',
      desc: '',
      args: [],
    );
  }

  /// `Select Document File`
  String get select_document_file {
    return Intl.message(
      'Select Document File',
      name: 'select_document_file',
      desc: '',
      args: [],
    );
  }

  /// `Please select a document file first`
  String get please_select_document {
    return Intl.message(
      'Please select a document file first',
      name: 'please_select_document',
      desc: '',
      args: [],
    );
  }

  /// `Submitting...`
  String get submitting_verification {
    return Intl.message(
      'Submitting...',
      name: 'submitting_verification',
      desc: '',
      args: [],
    );
  }

  /// `Medical Files`
  String get medical_files {
    return Intl.message(
      'Medical Files',
      name: 'medical_files',
      desc: '',
      args: [],
    );
  }

  /// `Upload Medical File`
  String get upload_medical_file {
    return Intl.message(
      'Upload Medical File',
      name: 'upload_medical_file',
      desc: '',
      args: [],
    );
  }

  /// `Title`
  String get medical_file_title {
    return Intl.message(
      'Title',
      name: 'medical_file_title',
      desc: '',
      args: [],
    );
  }

  /// `Category`
  String get medical_file_category {
    return Intl.message(
      'Category',
      name: 'medical_file_category',
      desc: '',
      args: [],
    );
  }

  /// `Description`
  String get medical_file_description {
    return Intl.message(
      'Description',
      name: 'medical_file_description',
      desc: '',
      args: [],
    );
  }

  /// `Title is required`
  String get title_required {
    return Intl.message(
      'Title is required',
      name: 'title_required',
      desc: '',
      args: [],
    );
  }

  /// `Category is required`
  String get category_required {
    return Intl.message(
      'Category is required',
      name: 'category_required',
      desc: '',
      args: [],
    );
  }

  /// `File is required`
  String get file_required {
    return Intl.message(
      'File is required',
      name: 'file_required',
      desc: '',
      args: [],
    );
  }

  /// `Medical file uploaded successfully!`
  String get medical_file_uploaded_success {
    return Intl.message(
      'Medical file uploaded successfully!',
      name: 'medical_file_uploaded_success',
      desc: '',
      args: [],
    );
  }

  /// `No medical files found.`
  String get no_medical_files_found {
    return Intl.message(
      'No medical files found.',
      name: 'no_medical_files_found',
      desc: '',
      args: [],
    );
  }

  /// `Lab Result`
  String get lab_result {
    return Intl.message('Lab Result', name: 'lab_result', desc: '', args: []);
  }

  /// `Prescription`
  String get prescription {
    return Intl.message(
      'Prescription',
      name: 'prescription',
      desc: '',
      args: [],
    );
  }

  /// `Other`
  String get other {
    return Intl.message('Other', name: 'other', desc: '', args: []);
  }

  /// `Please specify`
  String get please_specify_hint {
    return Intl.message(
      'Please specify',
      name: 'please_specify_hint',
      desc: '',
      args: [],
    );
  }

  /// `Select Category`
  String get select_category {
    return Intl.message(
      'Select Category',
      name: 'select_category',
      desc: '',
      args: [],
    );
  }

  /// `Size: {size}`
  String file_size_label(Object size) {
    return Intl.message(
      'Size: $size',
      name: 'file_size_label',
      desc: '',
      args: [size],
    );
  }

  /// `Uploaded at {date}`
  String uploaded_at_label(Object date) {
    return Intl.message(
      'Uploaded at $date',
      name: 'uploaded_at_label',
      desc: '',
      args: [date],
    );
  }

  /// `Earnings`
  String get earnings_title {
    return Intl.message('Earnings', name: 'earnings_title', desc: '', args: []);
  }

  /// `Request Payout`
  String get request_payout {
    return Intl.message(
      'Request Payout',
      name: 'request_payout',
      desc: '',
      args: [],
    );
  }

  /// `AVAILABLE FOR PAYOUT`
  String get available_for_payout_caps {
    return Intl.message(
      'AVAILABLE FOR PAYOUT',
      name: 'available_for_payout_caps',
      desc: '',
      args: [],
    );
  }

  /// `Total Earnings (MTD)`
  String get total_earnings_mtd {
    return Intl.message(
      'Total Earnings (MTD)',
      name: 'total_earnings_mtd',
      desc: '',
      args: [],
    );
  }

  /// `Pending`
  String get pending_payout_label {
    return Intl.message(
      'Pending',
      name: 'pending_payout_label',
      desc: '',
      args: [],
    );
  }

  /// `Weekly Performance`
  String get weekly_performance {
    return Intl.message(
      'Weekly Performance',
      name: 'weekly_performance',
      desc: '',
      args: [],
    );
  }

  /// `Daily breakdown not available yet`
  String get no_daily_breakdown_yet {
    return Intl.message(
      'Daily breakdown not available yet',
      name: 'no_daily_breakdown_yet',
      desc: '',
      args: [],
    );
  }

  /// `Recent Payouts`
  String get recent_payouts {
    return Intl.message(
      'Recent Payouts',
      name: 'recent_payouts',
      desc: '',
      args: [],
    );
  }

  /// `Visit History`
  String get visit_history {
    return Intl.message(
      'Visit History',
      name: 'visit_history',
      desc: '',
      args: [],
    );
  }

  /// `Payout to Bank`
  String get payout_to_bank {
    return Intl.message(
      'Payout to Bank',
      name: 'payout_to_bank',
      desc: '',
      args: [],
    );
  }

  /// `Payout Requested`
  String get payout_requested {
    return Intl.message(
      'Payout Requested',
      name: 'payout_requested',
      desc: '',
      args: [],
    );
  }

  /// `Your funds are being processed and will be available soon.`
  String get payout_requested_desc {
    return Intl.message(
      'Your funds are being processed and will be available soon.',
      name: 'payout_requested_desc',
      desc: '',
      args: [],
    );
  }

  /// `Destination`
  String get destination_label {
    return Intl.message(
      'Destination',
      name: 'destination_label',
      desc: '',
      args: [],
    );
  }

  /// `Estimated Arrival`
  String get estimated_arrival {
    return Intl.message(
      'Estimated Arrival',
      name: 'estimated_arrival',
      desc: '',
      args: [],
    );
  }

  /// `PROCESSING REQUEST`
  String get processing_request_caps {
    return Intl.message(
      'PROCESSING REQUEST',
      name: 'processing_request_caps',
      desc: '',
      args: [],
    );
  }

  /// `Done`
  String get done_label {
    return Intl.message('Done', name: 'done_label', desc: '', args: []);
  }

  /// `AVAILABLE BALANCE`
  String get available_balance_caps {
    return Intl.message(
      'AVAILABLE BALANCE',
      name: 'available_balance_caps',
      desc: '',
      args: [],
    );
  }

  /// `WITHDRAWAL AMOUNT`
  String get withdrawal_amount_caps {
    return Intl.message(
      'WITHDRAWAL AMOUNT',
      name: 'withdrawal_amount_caps',
      desc: '',
      args: [],
    );
  }

  /// `SELECT PAYOUT METHOD`
  String get select_payout_method_caps {
    return Intl.message(
      'SELECT PAYOUT METHOD',
      name: 'select_payout_method_caps',
      desc: '',
      args: [],
    );
  }

  /// `+ Add New`
  String get add_new_label {
    return Intl.message('+ Add New', name: 'add_new_label', desc: '', args: []);
  }

  /// `Requested Amount`
  String get requested_amount {
    return Intl.message(
      'Requested Amount',
      name: 'requested_amount',
      desc: '',
      args: [],
    );
  }

  /// `Processing Fee (1.5%)`
  String get processing_fee {
    return Intl.message(
      'Processing Fee (1.5%)',
      name: 'processing_fee',
      desc: '',
      args: [],
    );
  }

  /// `Net Amount`
  String get net_amount {
    return Intl.message('Net Amount', name: 'net_amount', desc: '', args: []);
  }

  /// `Confirm Request`
  String get confirm_request {
    return Intl.message(
      'Confirm Request',
      name: 'confirm_request',
      desc: '',
      args: [],
    );
  }

  /// `Payouts are usually processed within 2-3 business days depending on your bank's policies.`
  String get payout_processing_note {
    return Intl.message(
      'Payouts are usually processed within 2-3 business days depending on your bank\'s policies.',
      name: 'payout_processing_note',
      desc: '',
      args: [],
    );
  }

  /// `Professional Credentials`
  String get credentials_title {
    return Intl.message(
      'Professional Credentials',
      name: 'credentials_title',
      desc: '',
      args: [],
    );
  }

  /// `Professional Credentials`
  String get professional_credentials {
    return Intl.message(
      'Professional Credentials',
      name: 'professional_credentials',
      desc: '',
      args: [],
    );
  }

  /// `Manage your medical licenses, certifications, and compliance documentation.`
  String get credentials_subtitle {
    return Intl.message(
      'Manage your medical licenses, certifications, and compliance documentation.',
      name: 'credentials_subtitle',
      desc: '',
      args: [],
    );
  }

  /// `Active Documents`
  String get active_documents {
    return Intl.message(
      'Active Documents',
      name: 'active_documents',
      desc: '',
      args: [],
    );
  }

  /// `TOTAL`
  String get total_caps {
    return Intl.message('TOTAL', name: 'total_caps', desc: '', args: []);
  }

  /// `Upload New Document`
  String get upload_new_document {
    return Intl.message(
      'Upload New Document',
      name: 'upload_new_document',
      desc: '',
      args: [],
    );
  }

  /// `Verification History`
  String get verification_history {
    return Intl.message(
      'Verification History',
      name: 'verification_history',
      desc: '',
      args: [],
    );
  }

  /// `Verified`
  String get verified_label {
    return Intl.message('Verified', name: 'verified_label', desc: '', args: []);
  }

  /// `Expiring Soon`
  String get expiring_soon {
    return Intl.message(
      'Expiring Soon',
      name: 'expiring_soon',
      desc: '',
      args: [],
    );
  }

  /// `Pending`
  String get pending_label {
    return Intl.message('Pending', name: 'pending_label', desc: '', args: []);
  }

  /// `Awaiting Verification`
  String get awaiting_verification {
    return Intl.message(
      'Awaiting Verification',
      name: 'awaiting_verification',
      desc: '',
      args: [],
    );
  }

  /// `Provider Quality Score`
  String get provider_quality_score {
    return Intl.message(
      'Provider Quality Score',
      name: 'provider_quality_score',
      desc: '',
      args: [],
    );
  }

  /// `PROVIDER STATUS`
  String get provider_status_caps {
    return Intl.message(
      'PROVIDER STATUS',
      name: 'provider_status_caps',
      desc: '',
      args: [],
    );
  }

  /// `Excellent Provider`
  String get excellent_provider {
    return Intl.message(
      'Excellent Provider',
      name: 'excellent_provider',
      desc: '',
      args: [],
    );
  }

  /// `Great Provider`
  String get great_provider {
    return Intl.message(
      'Great Provider',
      name: 'great_provider',
      desc: '',
      args: [],
    );
  }

  /// `Good Provider`
  String get good_provider {
    return Intl.message(
      'Good Provider',
      name: 'good_provider',
      desc: '',
      args: [],
    );
  }

  /// `Provider`
  String get provider {
    return Intl.message('Provider', name: 'provider', desc: '', args: []);
  }

  /// `{count} ratings`
  String ratings_count(Object count) {
    return Intl.message(
      '$count ratings',
      name: 'ratings_count',
      desc: '',
      args: [count],
    );
  }

  /// `No patient reviews yet`
  String get no_reviews_yet {
    return Intl.message(
      'No patient reviews yet',
      name: 'no_reviews_yet',
      desc: '',
      args: [],
    );
  }

  /// `Average Rating`
  String get average_rating {
    return Intl.message(
      'Average Rating',
      name: 'average_rating',
      desc: '',
      args: [],
    );
  }

  /// `Acceptance Rate`
  String get acceptance_rate {
    return Intl.message(
      'Acceptance Rate',
      name: 'acceptance_rate',
      desc: '',
      args: [],
    );
  }

  /// `Completion Rate`
  String get completion_rate {
    return Intl.message(
      'Completion Rate',
      name: 'completion_rate',
      desc: '',
      args: [],
    );
  }

  /// `Late Visits (30d)`
  String get late_visits_30d {
    return Intl.message(
      'Late Visits (30d)',
      name: 'late_visits_30d',
      desc: '',
      args: [],
    );
  }

  /// `Down from`
  String get down_from {
    return Intl.message('Down from', name: 'down_from', desc: '', args: []);
  }

  /// `last month`
  String get last_month {
    return Intl.message('last month', name: 'last_month', desc: '', args: []);
  }

  /// `Low Risk`
  String get low_risk {
    return Intl.message('Low Risk', name: 'low_risk', desc: '', args: []);
  }

  /// `Weekly Goals`
  String get weekly_goals {
    return Intl.message(
      'Weekly Goals',
      name: 'weekly_goals',
      desc: '',
      args: [],
    );
  }

  /// `Adjust Goals ›`
  String get adjust_goals {
    return Intl.message(
      'Adjust Goals ›',
      name: 'adjust_goals',
      desc: '',
      args: [],
    );
  }

  /// `Patient Feedback`
  String get patient_feedback {
    return Intl.message(
      'Patient Feedback',
      name: 'patient_feedback',
      desc: '',
      args: [],
    );
  }

  /// `View All Reviews`
  String get view_all_reviews {
    return Intl.message(
      'View All Reviews',
      name: 'view_all_reviews',
      desc: '',
      args: [],
    );
  }

  /// `Service Performance Trend`
  String get service_performance_trend {
    return Intl.message(
      'Service Performance Trend',
      name: 'service_performance_trend',
      desc: '',
      args: [],
    );
  }

  /// `QUARTERLY`
  String get quarterly_caps {
    return Intl.message(
      'QUARTERLY',
      name: 'quarterly_caps',
      desc: '',
      args: [],
    );
  }

  /// `Availability`
  String get availability_title {
    return Intl.message(
      'Availability',
      name: 'availability_title',
      desc: '',
      args: [],
    );
  }

  /// `Update Availability`
  String get update_availability {
    return Intl.message(
      'Update Availability',
      name: 'update_availability',
      desc: '',
      args: [],
    );
  }

  /// `Emergency Dispatch`
  String get emergency_dispatch {
    return Intl.message(
      'Emergency Dispatch',
      name: 'emergency_dispatch',
      desc: '',
      args: [],
    );
  }

  /// `Enable high-priority status to signal your immediate availability for urgent critical care cases. You will be prioritized in the dispatch queue.`
  String get emergency_dispatch_desc {
    return Intl.message(
      'Enable high-priority status to signal your immediate availability for urgent critical care cases. You will be prioritized in the dispatch queue.',
      name: 'emergency_dispatch_desc',
      desc: '',
      args: [],
    );
  }

  /// `ON CALL`
  String get on_call_caps {
    return Intl.message('ON CALL', name: 'on_call_caps', desc: '', args: []);
  }

  /// `OFFLINE`
  String get offline_caps {
    return Intl.message('OFFLINE', name: 'offline_caps', desc: '', args: []);
  }

  /// `Standard Working Hours`
  String get standard_working_hours {
    return Intl.message(
      'Standard Working Hours',
      name: 'standard_working_hours',
      desc: '',
      args: [],
    );
  }

  /// `Copy Monday to all`
  String get copy_monday_to_all {
    return Intl.message(
      'Copy Monday to all',
      name: 'copy_monday_to_all',
      desc: '',
      args: [],
    );
  }

  /// `Unavailable`
  String get unavailable_label {
    return Intl.message(
      'Unavailable',
      name: 'unavailable_label',
      desc: '',
      args: [],
    );
  }

  /// `Scheduled Breaks`
  String get scheduled_breaks {
    return Intl.message(
      'Scheduled Breaks',
      name: 'scheduled_breaks',
      desc: '',
      args: [],
    );
  }

  /// `Add Break`
  String get add_break {
    return Intl.message('Add Break', name: 'add_break', desc: '', args: []);
  }

  /// `Time Off`
  String get time_off {
    return Intl.message('Time Off', name: 'time_off', desc: '', args: []);
  }

  /// `Schedule New Absence`
  String get schedule_new_absence {
    return Intl.message(
      'Schedule New Absence',
      name: 'schedule_new_absence',
      desc: '',
      args: [],
    );
  }

  /// `Coverage`
  String get coverage_label {
    return Intl.message('Coverage', name: 'coverage_label', desc: '', args: []);
  }

  /// `Assign Substitute`
  String get assign_substitute {
    return Intl.message(
      'Assign Substitute',
      name: 'assign_substitute',
      desc: '',
      args: [],
    );
  }

  /// `Substitute will receive all non-critical dispatch requests during your scheduled absences.`
  String get substitute_coverage_note {
    return Intl.message(
      'Substitute will receive all non-critical dispatch requests during your scheduled absences.',
      name: 'substitute_coverage_note',
      desc: '',
      args: [],
    );
  }

  /// `Priority Alerts Center`
  String get priority_alerts_center {
    return Intl.message(
      'Priority Alerts Center',
      name: 'priority_alerts_center',
      desc: '',
      args: [],
    );
  }

  /// `Centralized operational oversight and critical patient escalations for immediate response.`
  String get priority_alerts_desc {
    return Intl.message(
      'Centralized operational oversight and critical patient escalations for immediate response.',
      name: 'priority_alerts_desc',
      desc: '',
      args: [],
    );
  }

  /// `Emergency SOS`
  String get emergency_sos {
    return Intl.message(
      'Emergency SOS',
      name: 'emergency_sos',
      desc: '',
      args: [],
    );
  }

  /// `Urgent Visits`
  String get urgent_visits {
    return Intl.message(
      'Urgent Visits',
      name: 'urgent_visits',
      desc: '',
      args: [],
    );
  }

  /// `Late Warnings`
  String get late_warnings {
    return Intl.message(
      'Late Warnings',
      name: 'late_warnings',
      desc: '',
      args: [],
    );
  }

  /// `Missing Reports`
  String get missing_reports {
    return Intl.message(
      'Missing Reports',
      name: 'missing_reports',
      desc: '',
      args: [],
    );
  }

  /// `Unread Only`
  String get unread_only {
    return Intl.message('Unread Only', name: 'unread_only', desc: '', args: []);
  }

  /// `Dispatch Help`
  String get dispatch_help {
    return Intl.message(
      'Dispatch Help',
      name: 'dispatch_help',
      desc: '',
      args: [],
    );
  }

  /// `Urgent Visit`
  String get urgent_visit_label {
    return Intl.message(
      'Urgent Visit',
      name: 'urgent_visit_label',
      desc: '',
      args: [],
    );
  }

  /// `Accept Visit`
  String get accept_visit {
    return Intl.message(
      'Accept Visit',
      name: 'accept_visit',
      desc: '',
      args: [],
    );
  }

  /// `Late Warning`
  String get late_warning_label {
    return Intl.message(
      'Late Warning',
      name: 'late_warning_label',
      desc: '',
      args: [],
    );
  }

  /// `Contact Provider`
  String get contact_provider {
    return Intl.message(
      'Contact Provider',
      name: 'contact_provider',
      desc: '',
      args: [],
    );
  }

  /// `Missing Report`
  String get missing_report_label {
    return Intl.message(
      'Missing Report',
      name: 'missing_report_label',
      desc: '',
      args: [],
    );
  }

  /// `Start Report`
  String get start_report {
    return Intl.message(
      'Start Report',
      name: 'start_report',
      desc: '',
      args: [],
    );
  }

  /// `Unified Health Feed`
  String get unified_health_feed {
    return Intl.message(
      'Unified Health Feed',
      name: 'unified_health_feed',
      desc: '',
      args: [],
    );
  }

  /// `Chronological patient journey and medical history.`
  String get chronological_journey {
    return Intl.message(
      'Chronological patient journey and medical history.',
      name: 'chronological_journey',
      desc: '',
      args: [],
    );
  }

  /// `Critical Lab Result`
  String get critical_lab_result {
    return Intl.message(
      'Critical Lab Result',
      name: 'critical_lab_result',
      desc: '',
      args: [],
    );
  }

  /// `Medication Update`
  String get medication_update {
    return Intl.message(
      'Medication Update',
      name: 'medication_update',
      desc: '',
      args: [],
    );
  }

  /// `Imaging`
  String get imaging_label {
    return Intl.message('Imaging', name: 'imaging_label', desc: '', args: []);
  }

  /// `Follow-up Visit`
  String get follow_up_visit {
    return Intl.message(
      'Follow-up Visit',
      name: 'follow_up_visit',
      desc: '',
      args: [],
    );
  }

  /// `Hospitalization`
  String get hospitalization_label {
    return Intl.message(
      'Hospitalization',
      name: 'hospitalization_label',
      desc: '',
      args: [],
    );
  }

  /// `ACTIVE CARE PLAN`
  String get active_care_plan {
    return Intl.message(
      'ACTIVE CARE PLAN',
      name: 'active_care_plan',
      desc: '',
      args: [],
    );
  }

  /// `Print Plan`
  String get print_plan {
    return Intl.message('Print Plan', name: 'print_plan', desc: '', args: []);
  }

  /// `+ Add New Goal`
  String get add_new_goal {
    return Intl.message(
      '+ Add New Goal',
      name: 'add_new_goal',
      desc: '',
      args: [],
    );
  }

  /// `Edit`
  String get edit {
    return Intl.message('Edit', name: 'edit', desc: '', args: []);
  }

  /// `Add Note`
  String get add_note {
    return Intl.message('Add Note', name: 'add_note', desc: '', args: []);
  }

  /// `NEXT FOLLOW-UP`
  String get next_follow_up {
    return Intl.message(
      'NEXT FOLLOW-UP',
      name: 'next_follow_up',
      desc: '',
      args: [],
    );
  }

  /// `PROGRESS`
  String get progress_label {
    return Intl.message('PROGRESS', name: 'progress_label', desc: '', args: []);
  }

  /// `SPECIFIC TASKS`
  String get specific_tasks_caps {
    return Intl.message(
      'SPECIFIC TASKS',
      name: 'specific_tasks_caps',
      desc: '',
      args: [],
    );
  }

  /// `Task Adherence`
  String get task_adherence {
    return Intl.message(
      'Task Adherence',
      name: 'task_adherence',
      desc: '',
      args: [],
    );
  }

  /// `Weekly Engagement`
  String get weekly_engagement {
    return Intl.message(
      'Weekly Engagement',
      name: 'weekly_engagement',
      desc: '',
      args: [],
    );
  }

  /// `Health Feed`
  String get health_feed_label {
    return Intl.message(
      'Health Feed',
      name: 'health_feed_label',
      desc: '',
      args: [],
    );
  }

  /// `Care Plan`
  String get care_plan_label {
    return Intl.message(
      'Care Plan',
      name: 'care_plan_label',
      desc: '',
      args: [],
    );
  }

  /// `Finalize Encounter`
  String get finalize_encounter {
    return Intl.message(
      'Finalize Encounter',
      name: 'finalize_encounter',
      desc: '',
      args: [],
    );
  }

  /// `AI ASSISTANT ACTIVE`
  String get ai_assistant_active {
    return Intl.message(
      'AI ASSISTANT ACTIVE',
      name: 'ai_assistant_active',
      desc: '',
      args: [],
    );
  }

  /// `SOAP Note Draft`
  String get soap_note_draft {
    return Intl.message(
      'SOAP Note Draft',
      name: 'soap_note_draft',
      desc: '',
      args: [],
    );
  }

  /// `Scribing Live...`
  String get scribing_live {
    return Intl.message(
      'Scribing Live...',
      name: 'scribing_live',
      desc: '',
      args: [],
    );
  }

  /// `SUBJECTIVE`
  String get subjective_caps {
    return Intl.message(
      'SUBJECTIVE',
      name: 'subjective_caps',
      desc: '',
      args: [],
    );
  }

  /// `OBJECTIVE`
  String get objective_caps {
    return Intl.message(
      'OBJECTIVE',
      name: 'objective_caps',
      desc: '',
      args: [],
    );
  }

  /// `ASSESSMENT`
  String get assessment_caps {
    return Intl.message(
      'ASSESSMENT',
      name: 'assessment_caps',
      desc: '',
      args: [],
    );
  }

  /// `PLAN`
  String get plan_caps {
    return Intl.message('PLAN', name: 'plan_caps', desc: '', args: []);
  }

  /// `Clinical Insights & History`
  String get clinical_insights_history {
    return Intl.message(
      'Clinical Insights & History',
      name: 'clinical_insights_history',
      desc: '',
      args: [],
    );
  }

  /// `VITALS TREND`
  String get vitals_trend_caps {
    return Intl.message(
      'VITALS TREND',
      name: 'vitals_trend_caps',
      desc: '',
      args: [],
    );
  }

  /// `AI CRITICAL FLAGS`
  String get ai_critical_flags {
    return Intl.message(
      'AI CRITICAL FLAGS',
      name: 'ai_critical_flags',
      desc: '',
      args: [],
    );
  }

  /// `DDx Suggestions`
  String get ddx_suggestions {
    return Intl.message(
      'DDx Suggestions',
      name: 'ddx_suggestions',
      desc: '',
      args: [],
    );
  }

  /// `Reasoning`
  String get reasoning_label {
    return Intl.message(
      'Reasoning',
      name: 'reasoning_label',
      desc: '',
      args: [],
    );
  }

  /// `Medication administration confirmed`
  String get medication_confirmed {
    return Intl.message(
      'Medication administration confirmed',
      name: 'medication_confirmed',
      desc: '',
      args: [],
    );
  }

  /// `Medication Administration`
  String get medication_administration {
    return Intl.message(
      'Medication Administration',
      name: 'medication_administration',
      desc: '',
      args: [],
    );
  }

  /// `Log medication delivery and patient immediate response.`
  String get log_medication_desc {
    return Intl.message(
      'Log medication delivery and patient immediate response.',
      name: 'log_medication_desc',
      desc: '',
      args: [],
    );
  }

  /// `Administration Details`
  String get administration_details {
    return Intl.message(
      'Administration Details',
      name: 'administration_details',
      desc: '',
      args: [],
    );
  }

  /// `Medication Name`
  String get medication_name {
    return Intl.message(
      'Medication Name',
      name: 'medication_name',
      desc: '',
      args: [],
    );
  }

  /// `e.g. Furosemide`
  String get medication_name_hint {
    return Intl.message(
      'e.g. Furosemide',
      name: 'medication_name_hint',
      desc: '',
      args: [],
    );
  }

  /// `Dose Administered`
  String get dose_administered {
    return Intl.message(
      'Dose Administered',
      name: 'dose_administered',
      desc: '',
      args: [],
    );
  }

  /// `e.g. 40mg`
  String get dose_hint {
    return Intl.message('e.g. 40mg', name: 'dose_hint', desc: '', args: []);
  }

  /// `Route`
  String get route_label {
    return Intl.message('Route', name: 'route_label', desc: '', args: []);
  }

  /// `Patient Reaction Log`
  String get patient_reaction_log {
    return Intl.message(
      'Patient Reaction Log',
      name: 'patient_reaction_log',
      desc: '',
      args: [],
    );
  }

  /// `No reaction`
  String get no_reaction_option {
    return Intl.message(
      'No reaction',
      name: 'no_reaction_option',
      desc: '',
      args: [],
    );
  }

  /// `Dizziness`
  String get dizziness_option {
    return Intl.message(
      'Dizziness',
      name: 'dizziness_option',
      desc: '',
      args: [],
    );
  }

  /// `Nausea`
  String get nausea_option {
    return Intl.message('Nausea', name: 'nausea_option', desc: '', args: []);
  }

  /// `Itching`
  String get itching_option {
    return Intl.message('Itching', name: 'itching_option', desc: '', args: []);
  }

  /// `BPM`
  String get bpm_unit {
    return Intl.message('BPM', name: 'bpm_unit', desc: '', args: []);
  }

  /// `Additional clinical notes regarding reaction or administration quirks...`
  String get additional_clinical_notes {
    return Intl.message(
      'Additional clinical notes regarding reaction or administration quirks...',
      name: 'additional_clinical_notes',
      desc: '',
      args: [],
    );
  }

  /// `Confirm Administration`
  String get confirm_administration {
    return Intl.message(
      'Confirm Administration',
      name: 'confirm_administration',
      desc: '',
      args: [],
    );
  }

  /// `FALL RISK`
  String get fall_risk_caps {
    return Intl.message(
      'FALL RISK',
      name: 'fall_risk_caps',
      desc: '',
      args: [],
    );
  }

  /// `Blood Pressure`
  String get blood_pressure_label {
    return Intl.message(
      'Blood Pressure',
      name: 'blood_pressure_label',
      desc: '',
      args: [],
    );
  }

  /// `Oxygen Sat.`
  String get oxygen_sat_label {
    return Intl.message(
      'Oxygen Sat.',
      name: 'oxygen_sat_label',
      desc: '',
      args: [],
    );
  }

  /// `Recent History`
  String get recent_history {
    return Intl.message(
      'Recent History',
      name: 'recent_history',
      desc: '',
      args: [],
    );
  }

  /// `Logged by`
  String get logged_by {
    return Intl.message('Logged by', name: 'logged_by', desc: '', args: []);
  }

  /// `Request Submitted Successfully`
  String get request_submitted_successfully {
    return Intl.message(
      'Request Submitted Successfully',
      name: 'request_submitted_successfully',
      desc: '',
      args: [],
    );
  }

  /// `Your medical request has been submitted and is being processed by our team.`
  String get request_submitted_desc {
    return Intl.message(
      'Your medical request has been submitted and is being processed by our team.',
      name: 'request_submitted_desc',
      desc: '',
      args: [],
    );
  }

  /// `Request ID`
  String get request_id_label {
    return Intl.message(
      'Request ID',
      name: 'request_id_label',
      desc: '',
      args: [],
    );
  }

  /// `Service Type`
  String get service_type_label {
    return Intl.message(
      'Service Type',
      name: 'service_type_label',
      desc: '',
      args: [],
    );
  }

  /// `View Request Details`
  String get view_request_details {
    return Intl.message(
      'View Request Details',
      name: 'view_request_details',
      desc: '',
      args: [],
    );
  }

  /// `Request Lab Test`
  String get request_lab_test {
    return Intl.message(
      'Request Lab Test',
      name: 'request_lab_test',
      desc: '',
      args: [],
    );
  }

  /// `Select Laboratory Tests`
  String get select_lab_tests {
    return Intl.message(
      'Select Laboratory Tests',
      name: 'select_lab_tests',
      desc: '',
      args: [],
    );
  }

  /// `Order Priority`
  String get order_priority {
    return Intl.message(
      'Order Priority',
      name: 'order_priority',
      desc: '',
      args: [],
    );
  }

  /// `Routine`
  String get routine_label {
    return Intl.message('Routine', name: 'routine_label', desc: '', args: []);
  }

  /// `24-48 Hours`
  String get hours_24_48 {
    return Intl.message('24-48 Hours', name: 'hours_24_48', desc: '', args: []);
  }

  /// `Urgent`
  String get urgent_label {
    return Intl.message('Urgent', name: 'urgent_label', desc: '', args: []);
  }

  /// `4-6 Hours`
  String get hours_4_6 {
    return Intl.message('4-6 Hours', name: 'hours_4_6', desc: '', args: []);
  }

  /// `STAT`
  String get stat_label {
    return Intl.message('STAT', name: 'stat_label', desc: '', args: []);
  }

  /// `Immediate`
  String get immediate_label {
    return Intl.message(
      'Immediate',
      name: 'immediate_label',
      desc: '',
      args: [],
    );
  }

  /// `Indicate symptoms, diagnosis codes (ICD-10), or specific collection instructions...`
  String get indicate_symptoms_hint {
    return Intl.message(
      'Indicate symptoms, diagnosis codes (ICD-10), or specific collection instructions...',
      name: 'indicate_symptoms_hint',
      desc: '',
      args: [],
    );
  }

  /// `Selected Tests:`
  String get selected_tests {
    return Intl.message(
      'Selected Tests:',
      name: 'selected_tests',
      desc: '',
      args: [],
    );
  }

  /// `Submit Request`
  String get submit_request {
    return Intl.message(
      'Submit Request',
      name: 'submit_request',
      desc: '',
      args: [],
    );
  }

  /// `Request Radiology`
  String get request_radiology {
    return Intl.message(
      'Request Radiology',
      name: 'request_radiology',
      desc: '',
      args: [],
    );
  }

  /// `Verified Patient`
  String get verified_patient {
    return Intl.message(
      'Verified Patient',
      name: 'verified_patient',
      desc: '',
      args: [],
    );
  }

  /// `SELECT SCAN TYPE`
  String get select_scan_type {
    return Intl.message(
      'SELECT SCAN TYPE',
      name: 'select_scan_type',
      desc: '',
      args: [],
    );
  }

  /// `SELECT SPECIFIC AREA`
  String get select_specific_area {
    return Intl.message(
      'SELECT SPECIFIC AREA',
      name: 'select_specific_area',
      desc: '',
      args: [],
    );
  }

  /// `Select Anatomical Region`
  String get select_anatomical_region {
    return Intl.message(
      'Select Anatomical Region',
      name: 'select_anatomical_region',
      desc: '',
      args: [],
    );
  }

  /// `PRIORITY LEVEL`
  String get priority_level_caps {
    return Intl.message(
      'PRIORITY LEVEL',
      name: 'priority_level_caps',
      desc: '',
      args: [],
    );
  }

  /// `REASON FOR SCAN / NOTES`
  String get reason_for_scan {
    return Intl.message(
      'REASON FOR SCAN / NOTES',
      name: 'reason_for_scan',
      desc: '',
      args: [],
    );
  }

  /// `Enter clinical indications, ICD-10 codes, or specific instructions...`
  String get enter_clinical_indications {
    return Intl.message(
      'Enter clinical indications, ICD-10 codes, or specific instructions...',
      name: 'enter_clinical_indications',
      desc: '',
      args: [],
    );
  }

  /// `By submitting this order, you confirm clinical necessity and that appropriate patient consent has been obtained for this radiological procedure.`
  String get radiology_consent_note {
    return Intl.message(
      'By submitting this order, you confirm clinical necessity and that appropriate patient consent has been obtained for this radiological procedure.',
      name: 'radiology_consent_note',
      desc: '',
      args: [],
    );
  }

  /// `Save Draft`
  String get save_draft {
    return Intl.message('Save Draft', name: 'save_draft', desc: '', args: []);
  }

  /// `Submit Order`
  String get submit_order {
    return Intl.message(
      'Submit Order',
      name: 'submit_order',
      desc: '',
      args: [],
    );
  }

  /// `Patient Documentation`
  String get patient_documentation {
    return Intl.message(
      'Patient Documentation',
      name: 'patient_documentation',
      desc: '',
      args: [],
    );
  }

  /// `Update clinical record for:`
  String get update_clinical_record_for {
    return Intl.message(
      'Update clinical record for:',
      name: 'update_clinical_record_for',
      desc: '',
      args: [],
    );
  }

  /// `DOB`
  String get dob_short {
    return Intl.message('DOB', name: 'dob_short', desc: '', args: []);
  }

  /// `Biometric Vitals`
  String get biometric_vitals {
    return Intl.message(
      'Biometric Vitals',
      name: 'biometric_vitals',
      desc: '',
      args: [],
    );
  }

  /// `SPO2`
  String get oxygen_sat_short {
    return Intl.message('SPO2', name: 'oxygen_sat_short', desc: '', args: []);
  }

  /// `TEMP`
  String get temp_short {
    return Intl.message('TEMP', name: 'temp_short', desc: '', args: []);
  }

  /// `Data Completeness`
  String get data_completeness {
    return Intl.message(
      'Data Completeness',
      name: 'data_completeness',
      desc: '',
      args: [],
    );
  }

  /// `Media`
  String get media_label {
    return Intl.message('Media', name: 'media_label', desc: '', args: []);
  }

  /// `Upload Symptom Photo`
  String get upload_symptom_photo {
    return Intl.message(
      'Upload Symptom Photo',
      name: 'upload_symptom_photo',
      desc: '',
      args: [],
    );
  }

  /// `Documentation & Forms`
  String get documentation_forms {
    return Intl.message(
      'Documentation & Forms',
      name: 'documentation_forms',
      desc: '',
      args: [],
    );
  }

  /// `LAB REPORTS & FINDINGS`
  String get lab_reports_findings {
    return Intl.message(
      'LAB REPORTS & FINDINGS',
      name: 'lab_reports_findings',
      desc: '',
      args: [],
    );
  }

  /// `Upload New Report`
  String get upload_new_report {
    return Intl.message(
      'Upload New Report',
      name: 'upload_new_report',
      desc: '',
      args: [],
    );
  }

  /// `CLINICAL ASSESSMENT`
  String get clinical_assessment_caps {
    return Intl.message(
      'CLINICAL ASSESSMENT',
      name: 'clinical_assessment_caps',
      desc: '',
      args: [],
    );
  }

  /// `Type clinical findings here...`
  String get type_clinical_findings {
    return Intl.message(
      'Type clinical findings here...',
      name: 'type_clinical_findings',
      desc: '',
      args: [],
    );
  }

  /// `Provider Digital Signature`
  String get provider_digital_signature {
    return Intl.message(
      'Provider Digital Signature',
      name: 'provider_digital_signature',
      desc: '',
      args: [],
    );
  }

  /// `Clear Pad`
  String get clear_pad {
    return Intl.message('Clear Pad', name: 'clear_pad', desc: '', args: []);
  }

  /// `I hereby certify that the clinical information provided above is accurate to the best of my knowledge and follows the established patient care protocol.`
  String get certify_documentation_accurate {
    return Intl.message(
      'I hereby certify that the clinical information provided above is accurate to the best of my knowledge and follows the established patient care protocol.',
      name: 'certify_documentation_accurate',
      desc: '',
      args: [],
    );
  }

  /// `Save as Draft`
  String get save_as_draft {
    return Intl.message(
      'Save as Draft',
      name: 'save_as_draft',
      desc: '',
      args: [],
    );
  }

  /// `Submit Documentation`
  String get submit_documentation {
    return Intl.message(
      'Submit Documentation',
      name: 'submit_documentation',
      desc: '',
      args: [],
    );
  }

  /// `Documentation submitted successfully`
  String get documentation_submitted {
    return Intl.message(
      'Documentation submitted successfully',
      name: 'documentation_submitted',
      desc: '',
      args: [],
    );
  }

  /// `Please fill in all required fields before continuing`
  String get please_fill_required_fields {
    return Intl.message(
      'Please fill in all required fields before continuing',
      name: 'please_fill_required_fields',
      desc: '',
      args: [],
    );
  }

  /// `Medical Credentials`
  String get medical_credentials {
    return Intl.message(
      'Medical Credentials',
      name: 'medical_credentials',
      desc: '',
      args: [],
    );
  }

  /// `e.g. MBBS, MD Cardiology`
  String get medical_credentials_hint {
    return Intl.message(
      'e.g. MBBS, MD Cardiology',
      name: 'medical_credentials_hint',
      desc: '',
      args: [],
    );
  }

  /// `Years of Experience`
  String get years_of_experience_label {
    return Intl.message(
      'Years of Experience',
      name: 'years_of_experience_label',
      desc: '',
      args: [],
    );
  }

  /// `Bio / About`
  String get bio_about {
    return Intl.message('Bio / About', name: 'bio_about', desc: '', args: []);
  }

  /// `Accepting New Patients`
  String get accepting_new_patients {
    return Intl.message(
      'Accepting New Patients',
      name: 'accepting_new_patients',
      desc: '',
      args: [],
    );
  }

  /// `Show your profile in discovery results`
  String get show_profile_in_discovery {
    return Intl.message(
      'Show your profile in discovery results',
      name: 'show_profile_in_discovery',
      desc: '',
      args: [],
    );
  }

  /// `ACTIVE CASE`
  String get active_case_caps {
    return Intl.message(
      'ACTIVE CASE',
      name: 'active_case_caps',
      desc: '',
      args: [],
    );
  }

  /// `Wellness Score`
  String get wellness_score {
    return Intl.message(
      'Wellness Score',
      name: 'wellness_score',
      desc: '',
      args: [],
    );
  }

  /// `AI Health Insight`
  String get ai_health_insight {
    return Intl.message(
      'AI Health Insight',
      name: 'ai_health_insight',
      desc: '',
      args: [],
    );
  }

  /// `AI Score`
  String get ai_score_label {
    return Intl.message('AI Score', name: 'ai_score_label', desc: '', args: []);
  }

  /// `Heart Health`
  String get heart_health {
    return Intl.message(
      'Heart Health',
      name: 'heart_health',
      desc: '',
      args: [],
    );
  }

  /// `Read latest article`
  String get read_latest_article {
    return Intl.message(
      'Read latest article',
      name: 'read_latest_article',
      desc: '',
      args: [],
    );
  }

  /// `Loyalty Points`
  String get loyalty_points {
    return Intl.message(
      'Loyalty Points',
      name: 'loyalty_points',
      desc: '',
      args: [],
    );
  }

  /// `Shift Hours`
  String get shift_hours_label {
    return Intl.message(
      'Shift Hours',
      name: 'shift_hours_label',
      desc: '',
      args: [],
    );
  }

  /// `Rest Tip`
  String get rest_recommendation_label {
    return Intl.message(
      'Rest Tip',
      name: 'rest_recommendation_label',
      desc: '',
      args: [],
    );
  }

  /// `Redeem`
  String get redeem_label {
    return Intl.message('Redeem', name: 'redeem_label', desc: '', args: []);
  }

  /// `View`
  String get view_label {
    return Intl.message('View', name: 'view_label', desc: '', args: []);
  }

  /// `EXPIRING SOON`
  String get expiring_soon_caps {
    return Intl.message(
      'EXPIRING SOON',
      name: 'expiring_soon_caps',
      desc: '',
      args: [],
    );
  }

  /// `Distance`
  String get distance_label {
    return Intl.message('Distance', name: 'distance_label', desc: '', args: []);
  }

  /// `miles away`
  String get miles_away {
    return Intl.message('miles away', name: 'miles_away', desc: '', args: []);
  }

  /// `Tap for directions`
  String get tap_for_directions {
    return Intl.message(
      'Tap for directions',
      name: 'tap_for_directions',
      desc: '',
      args: [],
    );
  }

  /// `Locating you…`
  String get locating_you {
    return Intl.message(
      'Locating you…',
      name: 'locating_you',
      desc: '',
      args: [],
    );
  }

  /// `Change Photo`
  String get change_photo {
    return Intl.message(
      'Change Photo',
      name: 'change_photo',
      desc: '',
      args: [],
    );
  }

  /// `Medical Practitioner`
  String get medical_practitioner {
    return Intl.message(
      'Medical Practitioner',
      name: 'medical_practitioner',
      desc: '',
      args: [],
    );
  }

  /// `Passwords do not match`
  String get passwords_do_not_match {
    return Intl.message(
      'Passwords do not match',
      name: 'passwords_do_not_match',
      desc: '',
      args: [],
    );
  }

  /// `Password must be at least 8 characters`
  String get password_min_length {
    return Intl.message(
      'Password must be at least 8 characters',
      name: 'password_min_length',
      desc: '',
      args: [],
    );
  }

  /// `Weak`
  String get password_strength_weak {
    return Intl.message(
      'Weak',
      name: 'password_strength_weak',
      desc: '',
      args: [],
    );
  }

  /// `Medium`
  String get password_strength_medium {
    return Intl.message(
      'Medium',
      name: 'password_strength_medium',
      desc: '',
      args: [],
    );
  }

  /// `Patient verified successfully`
  String get patient_verified_success {
    return Intl.message(
      'Patient verified successfully',
      name: 'patient_verified_success',
      desc: '',
      args: [],
    );
  }

  /// `Complete Visit`
  String get complete_visit_btn {
    return Intl.message(
      'Complete Visit',
      name: 'complete_visit_btn',
      desc: '',
      args: [],
    );
  }

  /// `IV / Treatment Report`
  String get iv_treatment_report_link {
    return Intl.message(
      'IV / Treatment Report',
      name: 'iv_treatment_report_link',
      desc: '',
      args: [],
    );
  }

  /// `Please select a fluid type`
  String get select_fluid_type {
    return Intl.message(
      'Please select a fluid type',
      name: 'select_fluid_type',
      desc: '',
      args: [],
    );
  }

  /// `IV report submitted successfully`
  String get iv_report_submitted {
    return Intl.message(
      'IV report submitted successfully',
      name: 'iv_report_submitted',
      desc: '',
      args: [],
    );
  }

  /// `IV Treatment Report`
  String get iv_treatment_report_title {
    return Intl.message(
      'IV Treatment Report',
      name: 'iv_treatment_report_title',
      desc: '',
      args: [],
    );
  }

  /// `IV FLUID TYPE`
  String get iv_fluid_type_caps {
    return Intl.message(
      'IV FLUID TYPE',
      name: 'iv_fluid_type_caps',
      desc: '',
      args: [],
    );
  }

  /// `BATCH NUMBER`
  String get batch_number_caps {
    return Intl.message(
      'BATCH NUMBER',
      name: 'batch_number_caps',
      desc: '',
      args: [],
    );
  }

  /// `DRIP RATE (GTT/MIN)`
  String get drip_rate_caps {
    return Intl.message(
      'DRIP RATE (GTT/MIN)',
      name: 'drip_rate_caps',
      desc: '',
      args: [],
    );
  }

  /// `INSERTION SITE`
  String get insertion_site_caps {
    return Intl.message(
      'INSERTION SITE',
      name: 'insertion_site_caps',
      desc: '',
      args: [],
    );
  }

  /// `Submit IV Report`
  String get submit_iv_report {
    return Intl.message(
      'Submit IV Report',
      name: 'submit_iv_report',
      desc: '',
      args: [],
    );
  }

  /// `Visit completion report submitted`
  String get visit_completion_submitted {
    return Intl.message(
      'Visit completion report submitted',
      name: 'visit_completion_submitted',
      desc: '',
      args: [],
    );
  }

  /// `Visit Completion`
  String get visit_completion_title {
    return Intl.message(
      'Visit Completion',
      name: 'visit_completion_title',
      desc: '',
      args: [],
    );
  }

  /// `Add any additional notes about this visit`
  String get visit_completion_notes_hint {
    return Intl.message(
      'Add any additional notes about this visit',
      name: 'visit_completion_notes_hint',
      desc: '',
      args: [],
    );
  }

  /// `Priority Actions`
  String get priority_actions {
    return Intl.message(
      'Priority Actions',
      name: 'priority_actions',
      desc: '',
      args: [],
    );
  }

  /// `Escalation Required`
  String get escalation_required_label {
    return Intl.message(
      'Escalation Required',
      name: 'escalation_required_label',
      desc: '',
      args: [],
    );
  }

  /// `Flag for immediate clinical follow-up`
  String get escalation_required_desc {
    return Intl.message(
      'Flag for immediate clinical follow-up',
      name: 'escalation_required_desc',
      desc: '',
      args: [],
    );
  }

  /// `Medication Reconciliation`
  String get medication_reconciliation {
    return Intl.message(
      'Medication Reconciliation',
      name: 'medication_reconciliation',
      desc: '',
      args: [],
    );
  }

  /// `Review and confirm current medications`
  String get medication_reconciliation_desc {
    return Intl.message(
      'Review and confirm current medications',
      name: 'medication_reconciliation_desc',
      desc: '',
      args: [],
    );
  }

  /// `Plan of Care Update`
  String get plan_of_care_update {
    return Intl.message(
      'Plan of Care Update',
      name: 'plan_of_care_update',
      desc: '',
      args: [],
    );
  }

  /// `Requires signature`
  String get plan_of_care_update_desc {
    return Intl.message(
      'Requires signature',
      name: 'plan_of_care_update_desc',
      desc: '',
      args: [],
    );
  }

  /// `Sign and Submit`
  String get sign_and_submit {
    return Intl.message(
      'Sign and Submit',
      name: 'sign_and_submit',
      desc: '',
      args: [],
    );
  }

  /// `By signing, you confirm that the documented care reflects the visit provided.`
  String get sign_confirm_desc {
    return Intl.message(
      'By signing, you confirm that the documented care reflects the visit provided.',
      name: 'sign_confirm_desc',
      desc: '',
      args: [],
    );
  }

  /// `Visit Outcome`
  String get visit_outcome {
    return Intl.message(
      'Visit Outcome',
      name: 'visit_outcome',
      desc: '',
      args: [],
    );
  }

  /// `Complete`
  String get outcome_complete {
    return Intl.message(
      'Complete',
      name: 'outcome_complete',
      desc: '',
      args: [],
    );
  }

  /// `Incomplete`
  String get outcome_incomplete {
    return Intl.message(
      'Incomplete',
      name: 'outcome_incomplete',
      desc: '',
      args: [],
    );
  }

  /// `Primary Reason for Outcome`
  String get primary_reason_for_outcome {
    return Intl.message(
      'Primary Reason for Outcome',
      name: 'primary_reason_for_outcome',
      desc: '',
      args: [],
    );
  }

  /// `Select a reason`
  String get select_reason {
    return Intl.message(
      'Select a reason',
      name: 'select_reason',
      desc: '',
      args: [],
    );
  }

  /// `Coverage Zones`
  String get coverage_zones_label {
    return Intl.message(
      'Coverage Zones',
      name: 'coverage_zones_label',
      desc: '',
      args: [],
    );
  }

  /// `Languages Spoken`
  String get languages_spoken {
    return Intl.message(
      'Languages Spoken',
      name: 'languages_spoken',
      desc: '',
      args: [],
    );
  }

  /// `Specializations`
  String get specializations_label {
    return Intl.message(
      'Specializations',
      name: 'specializations_label',
      desc: '',
      args: [],
    );
  }

  /// `e.g. Pediatrics`
  String get add_specialization_hint {
    return Intl.message(
      'e.g. Pediatrics',
      name: 'add_specialization_hint',
      desc: '',
      args: [],
    );
  }

  /// `SUGGESTIONS`
  String get suggestions_label {
    return Intl.message(
      'SUGGESTIONS',
      name: 'suggestions_label',
      desc: '',
      args: [],
    );
  }

  /// `Sign here with your finger`
  String get sign_here_hint {
    return Intl.message(
      'Sign here with your finger',
      name: 'sign_here_hint',
      desc: '',
      args: [],
    );
  }

  /// `No options available`
  String get no_options_available {
    return Intl.message(
      'No options available',
      name: 'no_options_available',
      desc: '',
      args: [],
    );
  }

  /// `Take Photo`
  String get take_photo {
    return Intl.message('Take Photo', name: 'take_photo', desc: '', args: []);
  }

  /// `Choose from Gallery`
  String get choose_from_gallery {
    return Intl.message(
      'Choose from Gallery',
      name: 'choose_from_gallery',
      desc: '',
      args: [],
    );
  }

  /// `Uploading...`
  String get uploading_label {
    return Intl.message(
      'Uploading...',
      name: 'uploading_label',
      desc: '',
      args: [],
    );
  }

  /// `Case ID`
  String get case_id_label {
    return Intl.message('Case ID', name: 'case_id_label', desc: '', args: []);
  }

  /// `Scan Patient ID`
  String get scan_patient_id {
    return Intl.message(
      'Scan Patient ID',
      name: 'scan_patient_id',
      desc: '',
      args: [],
    );
  }

  /// `Scan with Camera`
  String get scan_id_with_camera {
    return Intl.message(
      'Scan with Camera',
      name: 'scan_id_with_camera',
      desc: '',
      args: [],
    );
  }

  /// `ID photo captured and saved`
  String get id_photo_captured {
    return Intl.message(
      'ID photo captured and saved',
      name: 'id_photo_captured',
      desc: '',
      args: [],
    );
  }

  /// `Please scan the patient's ID before continuing`
  String get scan_id_required {
    return Intl.message(
      'Please scan the patient\'s ID before continuing',
      name: 'scan_id_required',
      desc: '',
      args: [],
    );
  }

  /// `Please confirm patient consent before continuing`
  String get consent_required {
    return Intl.message(
      'Please confirm patient consent before continuing',
      name: 'consent_required',
      desc: '',
      args: [],
    );
  }

  /// `Tap to scan ID`
  String get tap_to_scan_id {
    return Intl.message(
      'Tap to scan ID',
      name: 'tap_to_scan_id',
      desc: '',
      args: [],
    );
  }

  /// `VERIFIED`
  String get id_verified_caps {
    return Intl.message(
      'VERIFIED',
      name: 'id_verified_caps',
      desc: '',
      args: [],
    );
  }

  /// `FAILED - TAP TO RETRY`
  String get upload_failed_caps {
    return Intl.message(
      'FAILED - TAP TO RETRY',
      name: 'upload_failed_caps',
      desc: '',
      args: [],
    );
  }

  /// `Retake`
  String get retake_label {
    return Intl.message('Retake', name: 'retake_label', desc: '', args: []);
  }

  /// `Dashboard`
  String get nurse_dashboard_tab {
    return Intl.message(
      'Dashboard',
      name: 'nurse_dashboard_tab',
      desc: '',
      args: [],
    );
  }

  /// `Routes`
  String get nurse_routes_tab {
    return Intl.message('Routes', name: 'nurse_routes_tab', desc: '', args: []);
  }

  /// `Visits`
  String get nurse_visits_tab {
    return Intl.message('Visits', name: 'nurse_visits_tab', desc: '', args: []);
  }

  /// `Clinical`
  String get nurse_clinical_tab {
    return Intl.message(
      'Clinical',
      name: 'nurse_clinical_tab',
      desc: '',
      args: [],
    );
  }

  /// `Account`
  String get nurse_account_tab {
    return Intl.message(
      'Account',
      name: 'nurse_account_tab',
      desc: '',
      args: [],
    );
  }

  /// `Nurse Dashboard`
  String get nurse_dashboard_title {
    return Intl.message(
      'Nurse Dashboard',
      name: 'nurse_dashboard_title',
      desc: '',
      args: [],
    );
  }

  /// `Waiting Patients`
  String get nurse_dashboard_waiting_patients {
    return Intl.message(
      'Waiting Patients',
      name: 'nurse_dashboard_waiting_patients',
      desc: '',
      args: [],
    );
  }

  /// `Active Visit`
  String get nurse_dashboard_active_visit {
    return Intl.message(
      'Active Visit',
      name: 'nurse_dashboard_active_visit',
      desc: '',
      args: [],
    );
  }

  /// `Today's Routes`
  String get nurse_dashboard_todays_routes {
    return Intl.message(
      'Today\'s Routes',
      name: 'nurse_dashboard_todays_routes',
      desc: '',
      args: [],
    );
  }

  /// `Not yet available`
  String get stat_not_available {
    return Intl.message(
      'Not yet available',
      name: 'stat_not_available',
      desc: '',
      args: [],
    );
  }

  /// `In Progress`
  String get active_visit_yes {
    return Intl.message(
      'In Progress',
      name: 'active_visit_yes',
      desc: '',
      args: [],
    );
  }

  /// `None`
  String get active_visit_none {
    return Intl.message('None', name: 'active_visit_none', desc: '', args: []);
  }

  /// `Today's Route`
  String get routes_title {
    return Intl.message(
      'Today\'s Route',
      name: 'routes_title',
      desc: '',
      args: [],
    );
  }

  /// `No visits scheduled for this day`
  String get no_routes_today {
    return Intl.message(
      'No visits scheduled for this day',
      name: 'no_routes_today',
      desc: '',
      args: [],
    );
  }

  /// `Waiting Patients`
  String get waiting_patients_title {
    return Intl.message(
      'Waiting Patients',
      name: 'waiting_patients_title',
      desc: '',
      args: [],
    );
  }

  /// `Today's queue`
  String get waiting_patients_subtitle {
    return Intl.message(
      'Today\'s queue',
      name: 'waiting_patients_subtitle',
      desc: '',
      args: [],
    );
  }

  /// `Patients Waiting`
  String get patients_waiting_count {
    return Intl.message(
      'Patients Waiting',
      name: 'patients_waiting_count',
      desc: '',
      args: [],
    );
  }

  /// `Scheduled`
  String get scheduled_prefix {
    return Intl.message(
      'Scheduled',
      name: 'scheduled_prefix',
      desc: '',
      args: [],
    );
  }

  /// `Waiting`
  String get waiting_status_label {
    return Intl.message(
      'Waiting',
      name: 'waiting_status_label',
      desc: '',
      args: [],
    );
  }

  /// `No patients waiting right now`
  String get no_waiting_patients {
    return Intl.message(
      'No patients waiting right now',
      name: 'no_waiting_patients',
      desc: '',
      args: [],
    );
  }

  /// `Schedule a Home Visit`
  String get schedule_home_visit_title {
    return Intl.message(
      'Schedule a Home Visit',
      name: 'schedule_home_visit_title',
      desc: '',
      args: [],
    );
  }

  /// `Enter the details below to schedule a new visit for the patient.`
  String get schedule_home_visit_subtitle {
    return Intl.message(
      'Enter the details below to schedule a new visit for the patient.',
      name: 'schedule_home_visit_subtitle',
      desc: '',
      args: [],
    );
  }

  /// `Save Visit Details`
  String get schedule_home_visit_button {
    return Intl.message(
      'Save Visit Details',
      name: 'schedule_home_visit_button',
      desc: '',
      args: [],
    );
  }

  /// `Patient Name`
  String get home_visit_patient_label {
    return Intl.message(
      'Patient Name',
      name: 'home_visit_patient_label',
      desc: '',
      args: [],
    );
  }

  /// `Select or type patient name`
  String get home_visit_select_patient {
    return Intl.message(
      'Select or type patient name',
      name: 'home_visit_select_patient',
      desc: '',
      args: [],
    );
  }

  /// `Start Date`
  String get home_visit_date_label {
    return Intl.message(
      'Start Date',
      name: 'home_visit_date_label',
      desc: '',
      args: [],
    );
  }

  /// `mm/dd/yyyy`
  String get home_visit_date_hint {
    return Intl.message(
      'mm/dd/yyyy',
      name: 'home_visit_date_hint',
      desc: '',
      args: [],
    );
  }

  /// `Start Time`
  String get home_visit_time_label {
    return Intl.message(
      'Start Time',
      name: 'home_visit_time_label',
      desc: '',
      args: [],
    );
  }

  /// `--:-- --`
  String get home_visit_time_hint {
    return Intl.message(
      '--:-- --',
      name: 'home_visit_time_hint',
      desc: '',
      args: [],
    );
  }

  /// `Visit Notes`
  String get home_visit_notes_label {
    return Intl.message(
      'Visit Notes',
      name: 'home_visit_notes_label',
      desc: '',
      args: [],
    );
  }

  /// `Any specific requirements or preparations...`
  String get home_visit_notes_hint {
    return Intl.message(
      'Any specific requirements or preparations...',
      name: 'home_visit_notes_hint',
      desc: '',
      args: [],
    );
  }

  /// `Please select a patient`
  String get home_visit_select_patient_required {
    return Intl.message(
      'Please select a patient',
      name: 'home_visit_select_patient_required',
      desc: '',
      args: [],
    );
  }

  /// `Please select a date`
  String get home_visit_date_required {
    return Intl.message(
      'Please select a date',
      name: 'home_visit_date_required',
      desc: '',
      args: [],
    );
  }

  /// `Please select a time`
  String get home_visit_time_required {
    return Intl.message(
      'Please select a time',
      name: 'home_visit_time_required',
      desc: '',
      args: [],
    );
  }

  /// `Home visit scheduling isn't connected to the backend yet - check back soon.`
  String get home_visit_not_available_yet {
    return Intl.message(
      'Home visit scheduling isn\'t connected to the backend yet - check back soon.',
      name: 'home_visit_not_available_yet',
      desc: '',
      args: [],
    );
  }

  /// `Select Journal`
  String get select_journal_title {
    return Intl.message(
      'Select Journal',
      name: 'select_journal_title',
      desc: '',
      args: [],
    );
  }

  /// `Search and manage patient journals, policies, and departmental records across clinical sites.`
  String get select_journal_subtitle {
    return Intl.message(
      'Search and manage patient journals, policies, and departmental records across clinical sites.',
      name: 'select_journal_subtitle',
      desc: '',
      args: [],
    );
  }

  /// `Site`
  String get journal_site_label {
    return Intl.message('Site', name: 'journal_site_label', desc: '', args: []);
  }

  /// `Department`
  String get journal_department_label {
    return Intl.message(
      'Department',
      name: 'journal_department_label',
      desc: '',
      args: [],
    );
  }

  /// `Select Site`
  String get select_site_hint {
    return Intl.message(
      'Select Site',
      name: 'select_site_hint',
      desc: '',
      args: [],
    );
  }

  /// `Select Department`
  String get select_department_hint {
    return Intl.message(
      'Select Department',
      name: 'select_department_hint',
      desc: '',
      args: [],
    );
  }

  /// `Search Results`
  String get journal_search_results_label {
    return Intl.message(
      'Search Results',
      name: 'journal_search_results_label',
      desc: '',
      args: [],
    );
  }

  /// `Search by journal name, patient, or policy...`
  String get clinical_search_hint {
    return Intl.message(
      'Search by journal name, patient, or policy...',
      name: 'clinical_search_hint',
      desc: '',
      args: [],
    );
  }

  /// `No journals available yet - this feature is coming soon.`
  String get clinical_not_available_yet {
    return Intl.message(
      'No journals available yet - this feature is coming soon.',
      name: 'clinical_not_available_yet',
      desc: '',
      args: [],
    );
  }

  /// `Logged in as {name}`
  String nurse_dashboard_greeting(Object name) {
    return Intl.message(
      'Logged in as $name',
      name: 'nurse_dashboard_greeting',
      desc: '',
      args: [name],
    );
  }

  /// `Waiting for a Visit`
  String get waiting_for_visit_label {
    return Intl.message(
      'Waiting for a Visit',
      name: 'waiting_for_visit_label',
      desc: '',
      args: [],
    );
  }

  /// `Today's Schedule`
  String get todays_schedule_label {
    return Intl.message(
      'Today\'s Schedule',
      name: 'todays_schedule_label',
      desc: '',
      args: [],
    );
  }

  /// `Patient File`
  String get patient_file_label {
    return Intl.message(
      'Patient File',
      name: 'patient_file_label',
      desc: '',
      args: [],
    );
  }

  /// `Search & Records`
  String get search_records_label {
    return Intl.message(
      'Search & Records',
      name: 'search_records_label',
      desc: '',
      args: [],
    );
  }

  /// `Critical`
  String get critical_label {
    return Intl.message('Critical', name: 'critical_label', desc: '', args: []);
  }

  /// `Hospedale Nurse`
  String get app_brand_name {
    return Intl.message(
      'Hospedale Nurse',
      name: 'app_brand_name',
      desc: '',
      args: [],
    );
  }

  /// `Search Patient Name, ID, or Case...`
  String get search_patient_case_hint {
    return Intl.message(
      'Search Patient Name, ID, or Case...',
      name: 'search_patient_case_hint',
      desc: '',
      args: [],
    );
  }

  /// `New Note`
  String get new_note_label {
    return Intl.message('New Note', name: 'new_note_label', desc: '', args: []);
  }

  /// `Scan Meds`
  String get scan_meds_label {
    return Intl.message(
      'Scan Meds',
      name: 'scan_meds_label',
      desc: '',
      args: [],
    );
  }

  /// `No active visit right now`
  String get no_active_visit_for_action {
    return Intl.message(
      'No active visit right now',
      name: 'no_active_visit_for_action',
      desc: '',
      args: [],
    );
  }

  /// `Today's Tasks`
  String get todays_tasks_label {
    return Intl.message(
      'Today\'s Tasks',
      name: 'todays_tasks_label',
      desc: '',
      args: [],
    );
  }

  /// `Documentation`
  String get documentation_label {
    return Intl.message(
      'Documentation',
      name: 'documentation_label',
      desc: '',
      args: [],
    );
  }

  /// `View All`
  String get view_all_label {
    return Intl.message('View All', name: 'view_all_label', desc: '', args: []);
  }

  /// `Recent Activity`
  String get recent_activity_label {
    return Intl.message(
      'Recent Activity',
      name: 'recent_activity_label',
      desc: '',
      args: [],
    );
  }

  /// `Active Patient Workspace`
  String get active_patient_workspace_label {
    return Intl.message(
      'Active Patient Workspace',
      name: 'active_patient_workspace_label',
      desc: '',
      args: [],
    );
  }

  /// `Chart`
  String get chart_label {
    return Intl.message('Chart', name: 'chart_label', desc: '', args: []);
  }

  /// `No active patient right now`
  String get no_active_patient {
    return Intl.message(
      'No active patient right now',
      name: 'no_active_patient',
      desc: '',
      args: [],
    );
  }

  /// `Critical Allergies`
  String get critical_allergies_label {
    return Intl.message(
      'Critical Allergies',
      name: 'critical_allergies_label',
      desc: '',
      args: [],
    );
  }

  /// `Current Status`
  String get current_status_label {
    return Intl.message(
      'Current Status',
      name: 'current_status_label',
      desc: '',
      args: [],
    );
  }

  /// `Clinical Timeline`
  String get clinical_timeline_label {
    return Intl.message(
      'Clinical Timeline',
      name: 'clinical_timeline_label',
      desc: '',
      args: [],
    );
  }

  /// `Not available yet`
  String get not_available_from_backend {
    return Intl.message(
      'Not available yet',
      name: 'not_available_from_backend',
      desc: '',
      args: [],
    );
  }

  /// `Assigned Patients`
  String get assigned_patients_label {
    return Intl.message(
      'Assigned Patients',
      name: 'assigned_patients_label',
      desc: '',
      args: [],
    );
  }

  /// `Total`
  String get total_suffix {
    return Intl.message('Total', name: 'total_suffix', desc: '', args: []);
  }

  /// `ACTIVE`
  String get active_badge {
    return Intl.message('ACTIVE', name: 'active_badge', desc: '', args: []);
  }

  /// `PENDING`
  String get pending_badge {
    return Intl.message('PENDING', name: 'pending_badge', desc: '', args: []);
  }

  /// `My Route`
  String get my_route_label {
    return Intl.message('My Route', name: 'my_route_label', desc: '', args: []);
  }

  /// `Tracking Active`
  String get tracking_active_label {
    return Intl.message(
      'Tracking Active',
      name: 'tracking_active_label',
      desc: '',
      args: [],
    );
  }

  /// `Tracking Inactive`
  String get tracking_inactive_label {
    return Intl.message(
      'Tracking Inactive',
      name: 'tracking_inactive_label',
      desc: '',
      args: [],
    );
  }

  /// `Optimize`
  String get optimize_label {
    return Intl.message('Optimize', name: 'optimize_label', desc: '', args: []);
  }

  /// `Route optimization isn't available yet`
  String get route_optimize_not_available {
    return Intl.message(
      'Route optimization isn\'t available yet',
      name: 'route_optimize_not_available',
      desc: '',
      args: [],
    );
  }

  /// `Route Progress`
  String get route_progress_label {
    return Intl.message(
      'Route Progress',
      name: 'route_progress_label',
      desc: '',
      args: [],
    );
  }

  /// `Total Visits`
  String get total_visits_label {
    return Intl.message(
      'Total Visits',
      name: 'total_visits_label',
      desc: '',
      args: [],
    );
  }

  /// `Remaining`
  String get remaining_label {
    return Intl.message(
      'Remaining',
      name: 'remaining_label',
      desc: '',
      args: [],
    );
  }

  /// `Est. Time`
  String get est_time_label {
    return Intl.message(
      'Est. Time',
      name: 'est_time_label',
      desc: '',
      args: [],
    );
  }

  /// `Total Distance`
  String get total_distance_label {
    return Intl.message(
      'Total Distance',
      name: 'total_distance_label',
      desc: '',
      args: [],
    );
  }

  /// `Next Visit`
  String get next_visit_label {
    return Intl.message(
      'Next Visit',
      name: 'next_visit_label',
      desc: '',
      args: [],
    );
  }

  /// `Visit Code`
  String get visit_code_label {
    return Intl.message(
      'Visit Code',
      name: 'visit_code_label',
      desc: '',
      args: [],
    );
  }

  /// `Dose`
  String get dose_label {
    return Intl.message('Dose', name: 'dose_label', desc: '', args: []);
  }

  /// `Blood Type`
  String get blood_type_label {
    return Intl.message(
      'Blood Type',
      name: 'blood_type_label',
      desc: '',
      args: [],
    );
  }

  /// `Pain Level`
  String get pain_level_label {
    return Intl.message(
      'Pain Level',
      name: 'pain_level_label',
      desc: '',
      args: [],
    );
  }

  /// `Policy Number`
  String get policy_number_label {
    return Intl.message(
      'Policy Number',
      name: 'policy_number_label',
      desc: '',
      args: [],
    );
  }

  /// `Prescribed Medications`
  String get prescribed_medications_label {
    return Intl.message(
      'Prescribed Medications',
      name: 'prescribed_medications_label',
      desc: '',
      args: [],
    );
  }

  /// `Remaining Visits`
  String get remaining_visits_label {
    return Intl.message(
      'Remaining Visits',
      name: 'remaining_visits_label',
      desc: '',
      args: [],
    );
  }

  /// `Care Package`
  String get care_package_label {
    return Intl.message(
      'Care Package',
      name: 'care_package_label',
      desc: '',
      args: [],
    );
  }

  /// `Recorded`
  String get recorded_label {
    return Intl.message('Recorded', name: 'recorded_label', desc: '', args: []);
  }

  /// `Allergy Warning`
  String get allergy_warning_label {
    return Intl.message(
      'Allergy Warning',
      name: 'allergy_warning_label',
      desc: '',
      args: [],
    );
  }

  /// `Latest Vitals`
  String get latest_vitals_label {
    return Intl.message(
      'Latest Vitals',
      name: 'latest_vitals_label',
      desc: '',
      args: [],
    );
  }

  /// `No known allergies recorded`
  String get no_allergies_recorded {
    return Intl.message(
      'No known allergies recorded',
      name: 'no_allergies_recorded',
      desc: '',
      args: [],
    );
  }

  /// `Signed by`
  String get journal_signed_by_label {
    return Intl.message(
      'Signed by',
      name: 'journal_signed_by_label',
      desc: '',
      args: [],
    );
  }

  /// `Earnings`
  String get earnings_overview_label {
    return Intl.message(
      'Earnings',
      name: 'earnings_overview_label',
      desc: '',
      args: [],
    );
  }

  /// `Total Earnings`
  String get total_earnings_label {
    return Intl.message(
      'Total Earnings',
      name: 'total_earnings_label',
      desc: '',
      args: [],
    );
  }

  /// `Working Hours`
  String get working_hours_label {
    return Intl.message(
      'Working Hours',
      name: 'working_hours_label',
      desc: '',
      args: [],
    );
  }

  /// `Standard Hours`
  String get standard_hours_label {
    return Intl.message(
      'Standard Hours',
      name: 'standard_hours_label',
      desc: '',
      args: [],
    );
  }

  /// `Scheduled Break`
  String get scheduled_break_label {
    return Intl.message(
      'Scheduled Break',
      name: 'scheduled_break_label',
      desc: '',
      args: [],
    );
  }

  /// `Working Days`
  String get working_days_label {
    return Intl.message(
      'Working Days',
      name: 'working_days_label',
      desc: '',
      args: [],
    );
  }

  /// `Emergency Standby`
  String get emergency_standby_label {
    return Intl.message(
      'Emergency Standby',
      name: 'emergency_standby_label',
      desc: '',
      args: [],
    );
  }

  /// `Key Skills`
  String get key_skills_label {
    return Intl.message(
      'Key Skills',
      name: 'key_skills_label',
      desc: '',
      args: [],
    );
  }

  /// `License Number`
  String get license_number_label {
    return Intl.message(
      'License Number',
      name: 'license_number_label',
      desc: '',
      args: [],
    );
  }

  /// `Issuer`
  String get issuer_label {
    return Intl.message('Issuer', name: 'issuer_label', desc: '', args: []);
  }

  /// `Expires`
  String get expires_label {
    return Intl.message('Expires', name: 'expires_label', desc: '', args: []);
  }

  /// `This visit may have been removed, reassigned, or is no longer available.`
  String get visit_not_found_subtitle {
    return Intl.message(
      'This visit may have been removed, reassigned, or is no longer available.',
      name: 'visit_not_found_subtitle',
      desc: '',
      args: [],
    );
  }

  /// `Something Went Wrong`
  String get something_went_wrong_label {
    return Intl.message(
      'Something Went Wrong',
      name: 'something_went_wrong_label',
      desc: '',
      args: [],
    );
  }

  /// `Pending Reports`
  String get pending_reports_label {
    return Intl.message(
      'Pending Reports',
      name: 'pending_reports_label',
      desc: '',
      args: [],
    );
  }

  /// `Urgent Alerts`
  String get urgent_alerts_label {
    return Intl.message(
      'Urgent Alerts',
      name: 'urgent_alerts_label',
      desc: '',
      args: [],
    );
  }

  /// `Active Patients`
  String get active_patients_label {
    return Intl.message(
      'Active Patients',
      name: 'active_patients_label',
      desc: '',
      args: [],
    );
  }

  /// `Patient Files`
  String get patient_files_label {
    return Intl.message(
      'Patient Files',
      name: 'patient_files_label',
      desc: '',
      args: [],
    );
  }

  /// `Completed Visits`
  String get completed_visits_label {
    return Intl.message(
      'Completed Visits',
      name: 'completed_visits_label',
      desc: '',
      args: [],
    );
  }

  /// `#{position} in Route`
  String in_route_position(Object position) {
    return Intl.message(
      '#$position in Route',
      name: 'in_route_position',
      desc: '',
      args: [position],
    );
  }

  /// `Start Visit`
  String get start_visit_label {
    return Intl.message(
      'Start Visit',
      name: 'start_visit_label',
      desc: '',
      args: [],
    );
  }

  /// `View Details`
  String get view_details_label {
    return Intl.message(
      'View Details',
      name: 'view_details_label',
      desc: '',
      args: [],
    );
  }

  /// `View full visit details`
  String get view_visit_details_desc {
    return Intl.message(
      'View full visit details',
      name: 'view_visit_details_desc',
      desc: '',
      args: [],
    );
  }

  /// `Today`
  String get today_tab {
    return Intl.message('Today', name: 'today_tab', desc: '', args: []);
  }

  /// `Urgent`
  String get urgent_tab {
    return Intl.message('Urgent', name: 'urgent_tab', desc: '', args: []);
  }

  /// `mi away`
  String get mi_away_suffix {
    return Intl.message('mi away', name: 'mi_away_suffix', desc: '', args: []);
  }

  /// `Scheduled`
  String get scheduled_status_label {
    return Intl.message(
      'Scheduled',
      name: 'scheduled_status_label',
      desc: '',
      args: [],
    );
  }

  /// `No visits match this filter`
  String get no_stops_for_filter {
    return Intl.message(
      'No visits match this filter',
      name: 'no_stops_for_filter',
      desc: '',
      args: [],
    );
  }

  /// `In Progress`
  String get in_progress_tab {
    return Intl.message(
      'In Progress',
      name: 'in_progress_tab',
      desc: '',
      args: [],
    );
  }

  /// `Completed`
  String get completed_tab {
    return Intl.message('Completed', name: 'completed_tab', desc: '', args: []);
  }

  /// `Case`
  String get case_prefix {
    return Intl.message('Case', name: 'case_prefix', desc: '', args: []);
  }

  /// `Active Status`
  String get active_status_label {
    return Intl.message(
      'Active Status',
      name: 'active_status_label',
      desc: '',
      args: [],
    );
  }

  /// `Patient Rating`
  String get patient_rating_label {
    return Intl.message(
      'Patient Rating',
      name: 'patient_rating_label',
      desc: '',
      args: [],
    );
  }

  /// `On-Time Rate`
  String get on_time_rate_label {
    return Intl.message(
      'On-Time Rate',
      name: 'on_time_rate_label',
      desc: '',
      args: [],
    );
  }

  /// `Professional Info`
  String get professional_info_label {
    return Intl.message(
      'Professional Info',
      name: 'professional_info_label',
      desc: '',
      args: [],
    );
  }

  /// `Specialties`
  String get specialties_label {
    return Intl.message(
      'Specialties',
      name: 'specialties_label',
      desc: '',
      args: [],
    );
  }

  /// `Experience`
  String get experience_label {
    return Intl.message(
      'Experience',
      name: 'experience_label',
      desc: '',
      args: [],
    );
  }

  /// `{years} Years in Clinical Practice`
  String years_in_practice(Object years) {
    return Intl.message(
      '$years Years in Clinical Practice',
      name: 'years_in_practice',
      desc: '',
      args: [years],
    );
  }

  /// `Credentials`
  String get credentials_label {
    return Intl.message(
      'Credentials',
      name: 'credentials_label',
      desc: '',
      args: [],
    );
  }

  /// `Manage`
  String get manage_label {
    return Intl.message('Manage', name: 'manage_label', desc: '', args: []);
  }

  /// `License`
  String get license_label {
    return Intl.message('License', name: 'license_label', desc: '', args: []);
  }

  /// `Unverified`
  String get unverified_label {
    return Intl.message(
      'Unverified',
      name: 'unverified_label',
      desc: '',
      args: [],
    );
  }

  /// `Availability`
  String get availability_status_label {
    return Intl.message(
      'Availability',
      name: 'availability_status_label',
      desc: '',
      args: [],
    );
  }

  /// `Earnings`
  String get earnings_section_label {
    return Intl.message(
      'Earnings',
      name: 'earnings_section_label',
      desc: '',
      args: [],
    );
  }

  /// `Current Balance`
  String get current_balance_label {
    return Intl.message(
      'Current Balance',
      name: 'current_balance_label',
      desc: '',
      args: [],
    );
  }

  /// `Payment History`
  String get payment_history_label {
    return Intl.message(
      'Payment History',
      name: 'payment_history_label',
      desc: '',
      args: [],
    );
  }

  /// `Notification Preferences`
  String get notification_preferences_label {
    return Intl.message(
      'Notification Preferences',
      name: 'notification_preferences_label',
      desc: '',
      args: [],
    );
  }

  /// `Security & Biometrics`
  String get security_biometrics_label {
    return Intl.message(
      'Security & Biometrics',
      name: 'security_biometrics_label',
      desc: '',
      args: [],
    );
  }

  /// `Help & Support`
  String get help_support_label {
    return Intl.message(
      'Help & Support',
      name: 'help_support_label',
      desc: '',
      args: [],
    );
  }

  /// `RN`
  String get nurse_credential_suffix {
    return Intl.message(
      'RN',
      name: 'nurse_credential_suffix',
      desc: '',
      args: [],
    );
  }

  /// `Live map isn't available yet`
  String get map_not_available_yet {
    return Intl.message(
      'Live map isn\'t available yet',
      name: 'map_not_available_yet',
      desc: '',
      args: [],
    );
  }

  /// `Address`
  String get home_visit_address_label {
    return Intl.message(
      'Address',
      name: 'home_visit_address_label',
      desc: '',
      args: [],
    );
  }

  /// `This field is required`
  String get field_required {
    return Intl.message(
      'This field is required',
      name: 'field_required',
      desc: '',
      args: [],
    );
  }

  /// `Shift`
  String get shift_label {
    return Intl.message('Shift', name: 'shift_label', desc: '', args: []);
  }

  /// `Clock In`
  String get clock_in_label {
    return Intl.message('Clock In', name: 'clock_in_label', desc: '', args: []);
  }

  /// `Clock Out`
  String get clock_out_label {
    return Intl.message(
      'Clock Out',
      name: 'clock_out_label',
      desc: '',
      args: [],
    );
  }

  /// `Clocked In`
  String get clocked_in_label {
    return Intl.message(
      'Clocked In',
      name: 'clocked_in_label',
      desc: '',
      args: [],
    );
  }

  /// `Clocked Out`
  String get clocked_out_label {
    return Intl.message(
      'Clocked Out',
      name: 'clocked_out_label',
      desc: '',
      args: [],
    );
  }

  /// `No emergency contact on file`
  String get no_emergency_contact {
    return Intl.message(
      'No emergency contact on file',
      name: 'no_emergency_contact',
      desc: '',
      args: [],
    );
  }

  /// `On-Call`
  String get on_call_label {
    return Intl.message('On-Call', name: 'on_call_label', desc: '', args: []);
  }

  /// `Available`
  String get available_label {
    return Intl.message(
      'Available',
      name: 'available_label',
      desc: '',
      args: [],
    );
  }

  /// `Record Vitals`
  String get record_vitals_label {
    return Intl.message(
      'Record Vitals',
      name: 'record_vitals_label',
      desc: '',
      args: [],
    );
  }

  /// `Temperature`
  String get temperature_label {
    return Intl.message(
      'Temperature',
      name: 'temperature_label',
      desc: '',
      args: [],
    );
  }

  /// `Oxygen Saturation`
  String get oxygen_saturation_label {
    return Intl.message(
      'Oxygen Saturation',
      name: 'oxygen_saturation_label',
      desc: '',
      args: [],
    );
  }

  /// `Save`
  String get save_label {
    return Intl.message('Save', name: 'save_label', desc: '', args: []);
  }

  /// `Cannot Proceed`
  String get cannot_proceed_label {
    return Intl.message(
      'Cannot Proceed',
      name: 'cannot_proceed_label',
      desc: '',
      args: [],
    );
  }

  /// `Complete Visit`
  String get complete_visit_label {
    return Intl.message(
      'Complete Visit',
      name: 'complete_visit_label',
      desc: '',
      args: [],
    );
  }

  /// `Tasks`
  String get tasks_label {
    return Intl.message('Tasks', name: 'tasks_label', desc: '', args: []);
  }

  /// `Visit Details`
  String get visit_details_title {
    return Intl.message(
      'Visit Details',
      name: 'visit_details_title',
      desc: '',
      args: [],
    );
  }

  /// `Online Consultation`
  String get online_consultation_label {
    return Intl.message(
      'Online Consultation',
      name: 'online_consultation_label',
      desc: '',
      args: [],
    );
  }

  /// `Join Consultation`
  String get join_consultation_action {
    return Intl.message(
      'Join Consultation',
      name: 'join_consultation_action',
      desc: '',
      args: [],
    );
  }

  /// `Preparing your call...`
  String get preparing_your_call {
    return Intl.message(
      'Preparing your call...',
      name: 'preparing_your_call',
      desc: '',
      args: [],
    );
  }

  /// `Connecting...`
  String get connecting_call {
    return Intl.message(
      'Connecting...',
      name: 'connecting_call',
      desc: '',
      args: [],
    );
  }

  /// `Could not start the call. Please try again.`
  String get call_setup_failed {
    return Intl.message(
      'Could not start the call. Please try again.',
      name: 'call_setup_failed',
      desc: '',
      args: [],
    );
  }

  /// `Microphone permission is required for this call.`
  String get microphone_permission_required {
    return Intl.message(
      'Microphone permission is required for this call.',
      name: 'microphone_permission_required',
      desc: '',
      args: [],
    );
  }

  /// `Camera permission is required for this video call.`
  String get camera_permission_required {
    return Intl.message(
      'Camera permission is required for this video call.',
      name: 'camera_permission_required',
      desc: '',
      args: [],
    );
  }

  /// `Call Ended`
  String get call_ended {
    return Intl.message('Call Ended', name: 'call_ended', desc: '', args: []);
  }

  /// `Waiting for the patient to join...`
  String get waiting_for_patient {
    return Intl.message(
      'Waiting for the patient to join...',
      name: 'waiting_for_patient',
      desc: '',
      args: [],
    );
  }

  /// `You'll be able to join at {time}`
  String join_window_opens_label(Object time) {
    return Intl.message(
      'You\'ll be able to join at $time',
      name: 'join_window_opens_label',
      desc: '',
      args: [time],
    );
  }
}

class AppLocalizationDelegate extends LocalizationsDelegate<S> {
  const AppLocalizationDelegate();

  List<Locale> get supportedLocales {
    return const <Locale>[
      Locale.fromSubtags(languageCode: 'en'),
      Locale.fromSubtags(languageCode: 'ar'),
      Locale.fromSubtags(languageCode: 'he'),
    ];
  }

  @override
  bool isSupported(Locale locale) => _isSupported(locale);
  @override
  Future<S> load(Locale locale) => S.load(locale);
  @override
  bool shouldReload(AppLocalizationDelegate old) => false;

  bool _isSupported(Locale locale) {
    for (var supportedLocale in supportedLocales) {
      if (supportedLocale.languageCode == locale.languageCode) {
        return true;
      }
    }
    return false;
  }
}
