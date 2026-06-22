
class ApiConstants {
  // TODO(prod-url): replace with the real HTTPS production base URL from the
  // backend team. Must be HTTPS — never ship the LAN IP below to production.
  // Known test endpoint (NOT prod): https://patientmobapp.alsalamhosp.com/mobileapitest/api/
  static const String baseUrl = 'http://192.168.1.3/MobileApi/api/';

  /// Debug builds talk to the local API ([DioFactory] selects this via kDebugMode).
  static const String devBaseUrl = 'http://192.168.1.3/MobileApi/api/';
  static const String empty = '';
  static const int zero = 0;

  /// Timeout in seconds — set to 30s to prevent infinite hanging.
  static const int apiTimeoutSeconds = 30;
}