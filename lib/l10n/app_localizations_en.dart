// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'Questionnaire App';

  @override
  String get receiveTimeoutError => 'The server took too long to respond. Please try again.';

  @override
  String get sendTimeoutError => 'Sending services took too long. Please try again.';

  @override
  String get badResponseError => 'The server returned an invalid response.';

  @override
  String get requestNotFoundError => 'The requested resource was not found.';

  @override
  String get internalServerError => 'Internal Server Error';

  @override
  String get somethingWentWrongError => 'Something went wrong. Please try again.';

  @override
  String get badRequestError => 'Bad Request: The server could not understand the request due to invalid syntax.';

  @override
  String get unauthorizedError => 'Unauthorized: You must authenticate yourself to get the requested response.';

  @override
  String get forbiddenError => 'Forbidden: You do not have permission to access this resource.notFoundError';

  @override
  String get notFoundError => 'Not Found: The server could not find the requested resource.';

  @override
  String get unprocessedEntityError => 'Unprocessable Entity: The server understands the content type of the request entity, but it could not process the instructions.';

  @override
  String get badGatewayError => 'Bad Gateway: The server received an invalid response while acting as a gateway or proxy.';

  @override
  String get serviceUnavailableError => 'Service Unavailable: The server is currently unavailable (overloaded or down for maintenance).';

  @override
  String get gatewayTimeoutError => 'Gateway Timeout: The server, while acting as a gateway or proxy, did not receive a timely response from an upstream server.';

  @override
  String get connectionTimeoutError => 'The connection timed out. Please try again.';

  @override
  String get requestCancelledError => 'The request was cancelled.';

  @override
  String get internetConnectionError => 'You’re offline, Connect Wifi or Network!';

  @override
  String get welcomeBack => 'Welcome Back';

  @override
  String get signUp => 'Sign Up';

  @override
  String get signIn => 'Sign In';

  @override
  String get signInToCont => 'Sign in to continue';

  @override
  String get createAc => 'Create Your Account';

  @override
  String get fillSignUpData => 'Fill in the details below to get started.';

  @override
  String get dontHaveAc => 'Don\'t Have An Account?';

  @override
  String get alreadyHaveAccount => 'Already Have An Account?';

  @override
  String get enter => 'Enter';

  @override
  String get mobileNo => 'Mobile Number';

  @override
  String get password => 'Password';

  @override
  String get confirm => 'Confirm';

  @override
  String get profile => 'Profile';

  @override
  String get subHistory => 'Submission History';

  @override
  String get noSubs => 'No submissions yet.\nStart filling in a questionnaire!';

  @override
  String get logout => 'Logout';

  @override
  String get logoutWarning => 'Are you sure want to logout?';

  @override
  String get cancel => 'Cancel';

  @override
  String get submit => 'Submit';
}
