import 'package:flutter/material.dart';

class OTPInput extends StatelessWidget {
  TextEditingController controller;
  OTPInput(this.controller, {super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(width: 1),
        borderRadius: BorderRadius.all(Radius.circular(15)),
        color: Color(0xff27548af),
      ),
      height: 50,
      width: 50,
      child: TextField(
        controller: controller,
        cursorColor: Colors.white,
        style: TextStyle(
          color: Color(0xFFF5EEDC),
          fontSize: 22,
        ),
        textAlign: TextAlign.center,
        keyboardType: TextInputType.numberWithOptions(),
        maxLength: 1,
        decoration: InputDecoration(
          counterText: "",
          border: InputBorder.none,
        ),
      ),
    );
  }
}
