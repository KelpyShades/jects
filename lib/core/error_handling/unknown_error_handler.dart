import 'package:jects/core/logger.dart';

class UnknownErrorHandler {
  static String handleError(dynamic error, {String? trace}) {
    CustomLogger.error("An unknown error occurred: $error");
    return "An unknown error occurred! Please try again later.";
  }
}