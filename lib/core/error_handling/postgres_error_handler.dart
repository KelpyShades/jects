import 'package:jects/core/logger.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class PostgresErrorHandler {
  static void register(
    Map<Type, String Function(dynamic, {String? trace})> registry,
  ) {
    registry[PostgrestException] = _handleError;
  }

  static String _handleError(dynamic error, {String? trace}) {
    // Comprehensive handling of PostgREST/Postgres error codes and messages based on
    // the most common SQLSTATE/Postgres errors in Supabase/PostgREST context
    // See: https://www.postgresql.org/docs/current/errcodes-appendix.html
    // Common PostgREST-specific messages: https://postgrest.org/en/stable/references/errors.html
    if (error is PostgrestException) {
      // First, try to match by Postgres/PostgREST SQLSTATE error code
      switch (error.code) {
        // Permission/authorization errors
        case '42501': // INSUFFICIENT PRIVILEGE
          return 'You do not have permission to perform this action.';
        case '28P01': // INVALID_PASSWORD
          return 'Authentication failed. Please check your credentials.';
        // Unique / conflict
        case '23505': // UNIQUE_VIOLATION
          return 'A record with this unique value already exists.';
        case '409':  // Conflict (PostgREST REST code)
          return 'A conflict occurred. The record may already exist.';
        // Reference/foreign key
        case '23503': // FOREIGN_KEY_VIOLATION
          return 'This operation failed due to invalid relations to another table.';
        // Not-null constraint
        case '23502': // NOT_NULL_VIOLATION
          return 'A required field was not filled in.';
        // Check constraint
        case '23514': // CHECK_VIOLATION
          return 'Your input does not meet one of the allowed constraints.';
        // Data/format/value mismatch
        case '22P02': // INVALID_TEXT_REPRESENTATION
          return 'Invalid value for one of the fields.';
        case '22001': // STRING_DATA_RIGHT_TRUNCATION
          return 'One of your fields exceeds the character limit.';
        case '22003': // NUMERIC_VALUE_OUT_OF_RANGE
          return 'A number you entered is out of the allowed range.';
        case '22007': // INVALID_DATETIME_FORMAT
          return 'The date or time format entered is invalid.';
        // Serialization / deadlock
        case '40001': // SERIALIZATION_FAILURE
          return 'A concurrency error occurred. Please retry your request.';
        // Resource errors
        case '42P01': // UNDEFINED_TABLE
          return 'A referenced resource (table) was not found.';
        case '42703': // UNDEFINED_COLUMN
          return 'A requested field does not exist.';
        // Exclusion constraint
        case '23P01': // EXCLUSION_VIOLATION
          return 'A resource conflict occurred due to a rule violation.';
        // Query canceled (timeout)
        case '57014':
          return 'The request timed out. Please try again later.';
        // Syntax error, typically application dev error
        case '42601':
          return 'A technical database error occurred (syntax error).';
        default:
          break;
      }

      // Now match on PostgREST error messages (partial/contains for common cases)
      // These are common in REST APIs built with Supabase/PostgREST
      final msg = error.message.toLowerCase();

      // Uniqueness (duplicate key)
      if (msg.contains('duplicate key value') || msg.contains('already exists')) {
        return 'A record with this value already exists.';
      }
      // Foreign key violation
      if (msg.contains('violates foreign key constraint')) {
        return 'Operation failed due to related data missing.';
      }
      // Not-null
      if (msg.contains('violates not-null constraint')) {
        return 'Please provide a value for all required fields.';
      }
      // Permission
      if (msg.contains('permission denied') || msg.contains('insufficient privilege')) {
        return 'You do not have permission for this database action.';
      }
      // Value too long/overflow
      if (msg.contains('value too long') || msg.contains('right truncation')) {
        return 'A value you entered is too long.';
      }
      // Check constraint
      if (msg.contains('violates check constraint')) {
        return 'Your input failed validation rules. Please check allowed values.';
      }
      // Invalid text/numeric representation or syntax
      if (msg.contains('invalid input syntax') ||
          msg.contains('invalid input value') ||
          msg.contains('invalid text representation')) {
        return 'Invalid value or format for one of the fields.';
      }
      // Invalid date/time
      if (msg.contains('invalid input syntax for type date') ||
          msg.contains('invalid input syntax for type timestamp') ||
          msg.contains('invalid datetime format')) {
        return 'Invalid date or time format.';
      }
      // Out of range
      if (msg.contains('is out of range')) {
        return 'A value is out of the allowable range.';
      }
      // Not found
      if (msg.contains('not found') || msg.contains('does not exist')) {
        return 'The requested resource was not found.';
      }
      // Canceled/timeout
      if (msg.contains('canceling statement due to statement timeout')) {
        return 'The operation timed out. Please try again.';
      }
      // Serialization/concurrency
      if (msg.contains('could not serialize access')) {
        return 'A concurrency error occurred. Please retry.';
      }
      // General bad input
      if (msg.contains('invalid') && msg.contains('input')) {
        return 'Invalid input provided.';
      }
      // REST/HTTP errors
      if (msg.contains('authorization header missing')) {
        return 'You must be logged in to perform this operation.';
      }

      // Log unknown PostgrestException
      CustomLogger.error("PostgrestException: $error");

      // If nothing matched, generic fallback:
      return "A database error occurred. Please try again or contact support.";
    }

    // Not a PostgrestException -- fallback
    CustomLogger.error("Non-Postgrest error: $error");
    return "An unknown error occurred. Please try again later.";
  }
}
