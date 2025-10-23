// toast_util.dart

import 'package:beauty_connect_vendor/constants/styles.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

class ToastUtil {
  static late FToast fToast;

  static void init(BuildContext context) {
    fToast = FToast();
    fToast.init(context);
  }

  static void showToast(BuildContext context, String message,
      {bool isError = true,
      IconData icon = Icons.check,
      ToastGravity gravity = ToastGravity.TOP_LEFT,
      Duration duration = const Duration(seconds: 2),
      double top = 0,
      double left = 0}) {
    init(context);
    print('error is $isError');
    Widget toast = Container(
      padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 12.0),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(25.0),
        color: isError ? Colors.redAccent : Colors.greenAccent,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Icon(icon),
          const SizedBox(width: 12.0),
          Text(
            message,
            style: GlobalStyles.pSize14.copyWith(
              color: Colors.white,
            ),
          ),
        ],
      ),
    );

    if (top != 0 && left != 0) {
      // Custom position
      fToast.showToast(
        child: toast,
        toastDuration: duration,
        positionedToastBuilder: (context, child,c) {
          return Positioned(
            child: child,
            top: top,
            left: left,
          );
        },
      );
    } else {
      // Default position
      fToast.showToast(
        child: toast,
        gravity: gravity,
        toastDuration: duration,
      );
    }
  }
}

class SnackbarToast {
  static void showSnackbar(BuildContext context, String message,
      {bool isError = false}) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          message,
          style: GlobalStyles.pSize12,
        ),
      ),
    );
  }
}
