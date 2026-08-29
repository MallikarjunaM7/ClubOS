import 'package:another_flushbar/flushbar.dart';
import 'package:clubos_flutter/main.dart';
import 'package:flutter/material.dart';

void showCustomFlushbar(String message, Color color, IconData icondata) {
  final ctx = navigatorKey.currentContext;
  Flushbar(
    message: message,
    duration: Duration(seconds: 8),
    backgroundColor: color,
    borderRadius: BorderRadius.circular(16),
    margin: EdgeInsets.only(left: 45, right: 45, top: 10),
    flushbarPosition: FlushbarPosition.TOP,
    icon: Icon(icondata, color: Colors.white),
    borderWidth: 20,
    boxShadows: const [
      BoxShadow(
        color: Colors.black26,
        offset: Offset(0, 18),
        blurRadius: 15,
      ),
    ],
  ).show(ctx!);
}
