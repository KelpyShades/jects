import 'package:another_flushbar/flushbar.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:jects/core/theme.dart';

enum SnackType { warning, success, info, error }

class FlushbarManager {
  static final FlushbarManager _instance = FlushbarManager._internal();
  factory FlushbarManager() => _instance;
  FlushbarManager._internal();

  Flushbar? _currentFlushbar;

  void showFlushbar(
    String content, {
    SnackType type = SnackType.info,
    int duration = 4,
    bool isDismissible = true,
    BuildContext? context,
  }) {
    if (context == null) return;
    // Dismiss current flushbar if it exists
    _currentFlushbar?.dismiss();

    _currentFlushbar = Flushbar(
      messageText: Text(
        content,
        textAlign: TextAlign.center,
        style: const TextStyle(color: AppColors.black),
      ),
      margin: const EdgeInsets.all(7),
      borderRadius: BorderRadius.circular(25),
      backgroundColor: Colors.white,
      icon: Icon(
        type == SnackType.success
            ? CupertinoIcons.check_mark_circled
            : type == SnackType.warning
            ? CupertinoIcons.exclamationmark_circle
            : type == SnackType.info
            ? CupertinoIcons.exclamationmark_circle
            : CupertinoIcons.exclamationmark_circle,
        color: type == SnackType.success
            ? Colors.green
            : type == SnackType.warning
            ? Colors.yellow
            : type == SnackType.info
            ? Colors.blue
            : Colors.red,
      ),
      flushbarPosition: FlushbarPosition.TOP,
      duration: Duration(seconds: duration),
      isDismissible: isDismissible,
      onStatusChanged: (FlushbarStatus? status) {
        if (status == FlushbarStatus.DISMISSED) {
          _currentFlushbar = null;
        }
      },
    );
    _currentFlushbar!.show(context);
  }

  void dismissCurrent() {
    _currentFlushbar?.dismiss();
    _currentFlushbar = null;
  }
}

void customSnackbar(
  String content, {
  SnackType type = SnackType.info,
  int duration = 2,
  bool isDismissible = true,
  required BuildContext? context,
}) {
  FlushbarManager().showFlushbar(
    content,
    type: type,
    duration: duration,
    isDismissible: isDismissible,
    context: context,
  );
}
