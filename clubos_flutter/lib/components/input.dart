import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class Input extends StatelessWidget {
  String? hintText;
  TextEditingController? controller;
  double? borderRadius;
  bool? areNumbers;
  bool? prefilled;
  String? prefillValue;
  Color? fillColor;
  Color? hintColor;
  final void Function(String)? onChange;
  Input({
    super.key,
    this.hintText,
    this.controller,
    this.borderRadius,
    this.areNumbers = false,
    this.prefilled = false,
    this.prefillValue,
    this.fillColor,
    this.hintColor,
    this.onChange,
  });
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 22, vertical: 5),
      child: TextField(
        onChanged: onChange,
        enabled: !prefilled!,
        inputFormatters: areNumbers == true
            ? [
                FilteringTextInputFormatter.digitsOnly,
                LengthLimitingTextInputFormatter(10)
              ]
            : [],
        keyboardType: areNumbers == true
            ? TextInputType.numberWithOptions()
            : TextInputType.text,
        controller: prefilled! == false
            ? controller
            : TextEditingController(text: prefillValue),
        decoration: InputDecoration(
          contentPadding: EdgeInsets.only(left: 15),
          filled: true,
          fillColor: fillColor ?? Color.fromARGB(255, 254, 254, 254),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.all(Radius.circular(borderRadius ?? 15)),
            borderSide: BorderSide(
              color: Colors.black,
              width: 0.88,
            ),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.all(Radius.circular(borderRadius ?? 15)),
            borderSide: BorderSide(
              color: Colors.black,
              width: 0.88,
            ),
          ),
          disabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.all(Radius.circular(borderRadius ?? 15)),
            borderSide: BorderSide(
              color: Colors.black,
              width: 0.88,
            ),
          ),
          hintText: hintText,
          hintStyle: TextStyle(color: hintColor ?? Colors.grey),
        ),
      ),
    );
  }
}
