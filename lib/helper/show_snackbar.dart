import 'package:flutter/material.dart';

void showCustomSnackBar(
  String message, {
  required BuildContext context,
  IconData? icon,
  bool isError = true,
  bool isPosition = true,
  int? duration,
  TextStyle? textStyle,
  Color? textColor,
  Color? backgroundColor,
  SnackBarBehavior? behavior
}) {
  final snackBar = SnackBar(
    duration: Duration(seconds: duration ?? 3),
    behavior: behavior ?? SnackBarBehavior.floating,
    
    content: Container(
      margin: const EdgeInsets.all(5),
      child: Text(
        message,
        style: textStyle ?? TextStyle(color: textColor ?? Colors.white),
      ),
    ),
    backgroundColor: backgroundColor ?? Colors.grey,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(10),
    ),
  );
  ScaffoldMessenger.of(context).showSnackBar(snackBar);
}
