import 'package:logger/logger.dart';

class CustomLogger {
  static final logger = Logger(
    printer: PrettyPrinter(
      methodCount: 0, // Number of method calls to be displayed
      errorMethodCount: 8, // Number of method calls if stacktrace is provided
      lineLength: 120, // Width of the output
      colors: true, // Colorful log messages
      printEmojis: true, // Print an emoji for each log message
      // Should each log print contain a timestamp
      dateTimeFormat: DateTimeFormat.onlyTimeAndSinceStart,
    ),
  );

  static void debug(String message) {
    logger.d(message);
  }

  static void error(String message) {
    logger.e(message);
  }

  static void info(String message) {
    logger.i(message);
  }

  static void fatal(String message) {
    logger.f(message);
  }

  static void warning(String message) {
    logger.w(message);
  }
}
