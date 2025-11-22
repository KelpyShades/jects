import 'package:flutter/material.dart';
import 'package:jects/core/Widgets/custom_snackbar.dart';
import 'package:jects/core/error_handling/postgres_error_handler.dart';
import 'package:jects/core/error_handling/storage_error_handler.dart';
import 'package:jects/core/error_handling/unknown_error_handler.dart';

extension AsyncErrorHandlerExtension<T> on Future<T> {
  Future<T?> catchAsyncError(
    String? onErrorMessage,
    String? onSuccessMessage,
    BuildContext? context,
  ) async {
    return await asyncErrorHandler<T>(
      () => this,
      onErrorMessage: onErrorMessage,
      onSuccessMessage: onSuccessMessage,
      context: context,
    );
  }
}

extension SyncErrorHandlerExtension<T> on T {
  T? catchSyncError(
    String? onErrorMessage,
    String? onSuccessMessage,
    BuildContext? context,
  ) {
    return syncErrorHandler<T>(
      () => this,
      onErrorMessage: onErrorMessage,
      onSuccessMessage: onSuccessMessage,
      context: context,
    );
  }
}

Future<T?> asyncErrorHandler<T>(
  Future<T> Function() function, {
  String? onErrorMessage,
  String? onSuccessMessage,
  BuildContext? context,
}) async {
  try {
    final result = await function();
    if (onSuccessMessage != null && context != null && context.mounted) {
      WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
        customSnackbar(
          onSuccessMessage,
          context: context,
          type: SnackType.success,
        );
      });
    }
    return result;
  } catch (e) {
    if (context != null && context.mounted) {
      ErrorTranslator.translate(
        e,
        errorMessage: onErrorMessage,
        context: context,
      );
      return null;
    } else {
      rethrow;
    }
  }
}

T? syncErrorHandler<T>(
  T Function() function, {
  String? onErrorMessage,
  String? onSuccessMessage,
  BuildContext? context,
}) {
  try {
    final result = function();
    if (onSuccessMessage != null) {
      WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
        customSnackbar(
          onSuccessMessage,
          context: context,
          type: SnackType.success,
        );
      });
    }
    return result;
  } catch (e) {
    if (context != null && context.mounted) {
      ErrorTranslator.translate(
        e,
        errorMessage: onErrorMessage,
        context: context,
      );
      return null;
    } else {
      rethrow;
    }
  }
}

class ErrorTranslator {
  // The registry maps error types to their handlers
  static final Map<Type, String Function(dynamic, {String? trace})>
  _errorHandlers = {};

  // Static initialization - each handler registers itself
  static void _initializeHandlers() {
    if (_errorHandlers.isNotEmpty) return; // Already initialized

    // NetworkErrorHandler.register(_errorHandlers);
    PostgresErrorHandler.register(_errorHandlers);
    StorageErrorHandler.register(_errorHandlers);

    // AuthErrorHandler.register(_errorHandlers);

    // LocationErrorHandler.register(_errorHandlers);

    // PostgresErrorHandler.register(_errorHandlers);

    // ExcelErrorHandler.register(_errorHandlers);

    // More handlers can be added here as the app grows
  }

  static void translate(
    dynamic error, {
    String? errorMessage,
    BuildContext? context,
    SnackType? type,
    String? trace,
  }) {
    _initializeHandlers();

    // Look up the handler for this specific error type
    String translation = '';

    final handler = _errorHandlers[error.runtimeType];

    if (handler == null) {
      translation = UnknownErrorHandler.handleError(error, trace: trace);
    } else {
      translation = handler(error, trace: trace);
    }

    if (context != null) {
      WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
        customSnackbar(
          errorMessage ?? translation,
          type: type ?? SnackType.error,
          context: context,
        );
      });
    }
  }
}
