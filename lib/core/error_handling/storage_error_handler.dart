import 'package:jects/core/logger.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class StorageErrorHandler {
  static void register(
    Map<Type, String Function(dynamic, {String? trace})> registry,
  ) {
    registry[StorageException] = _handleError;
  }

  static String _handleError(dynamic error, {String? trace}) {
    if (error is StorageException) {
      if (error.statusCode != null) {
        switch (error.statusCode) {
          case '404':
            return 'File not found.';
          case '401':
            return 'You are not authorized to perform this action.';
          case '400':
            return 'The request was invalid. Please check and try again.';
          case '409':
            return 'Conflict occurred. The file may already exist.';
          case '413':
            return 'File too large.';
          case '429':
            return 'Too many requests. Please try again later.';
          case '500':
            return 'A server error occurred. Please try again later.';
        }
      }
      // Custom Supabase error codes/messages
      if (error.message.contains('The resource already exists')) {
        return 'A file with the same name already exists.';
      }
      if (error.message.contains('Permission denied')) {
        return 'You do not have permission to access this resource.';
      }
      if (error.message.contains('Bucket not found')) {
        return 'Bucket not found. Please check your storage configuration.';
      }
      if (error.message.contains('File is missing')) {
        return 'File is missing from the storage.';
      }
      // Add more Supabase Storage-specific error checks as needed
    }
    CustomLogger.error("StorageException: $error");
    return "An unknown storage error occurred! Please try again later.";
  }
}
