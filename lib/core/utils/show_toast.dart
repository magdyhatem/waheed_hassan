import 'package:flutter/material.dart';

void showMassage(
  String? message,
  dynamic navigatorKey, {
  bool isError = true,
}) {
  if (message == null || message.isEmpty) {
    return;
  }
  ScaffoldMessenger.of(navigatorKey.currentContext!).showSnackBar(
    SnackBar(
      content: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Text(
          message,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 16,
            fontWeight: FontWeight.w400,
          ),
        ),
      ),
      backgroundColor: isError ? Colors.red : Colors.green,
    ),
  );
}
