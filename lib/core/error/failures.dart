import 'package:easy_localization/easy_localization.dart';
import 'package:dr_baksh_dashboard/core/resources/app_strings.dart';

sealed class Failure implements Exception {
  final String rawMessage;
  final bool isLocalizationKey;
  const Failure(this.rawMessage, {this.isLocalizationKey = true});

  String get message => isLocalizationKey ? rawMessage.tr() : rawMessage;
}

class NetworkFailure extends Failure {
  const NetworkFailure([String message = AppStrings.noInternetConnection, bool isLocalizationKey = true]) : super(message, isLocalizationKey: isLocalizationKey);
}

class ServerFailure extends Failure {
  const ServerFailure([String message = AppStrings.serverErrorOccurred, bool isLocalizationKey = true]) : super(message, isLocalizationKey: isLocalizationKey);
}

class AuthFailure extends Failure {
  const AuthFailure([String message = AppStrings.authenticationFailed, bool isLocalizationKey = true]) : super(message, isLocalizationKey: isLocalizationKey);
}

class TimeoutFailure extends Failure {
  const TimeoutFailure([String message = AppStrings.connectionTimedOut, bool isLocalizationKey = true]) : super(message, isLocalizationKey: isLocalizationKey);
}

class CacheFailure extends Failure {
  const CacheFailure([String message = AppStrings.cacheError, bool isLocalizationKey = true]) : super(message, isLocalizationKey: isLocalizationKey);
}
