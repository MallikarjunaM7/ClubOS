import 'package:flutter/material.dart';

class CustomButton extends StatelessWidget {
  Color? color, textColor;
  String? buttontext;
  VoidCallback? onTap;
  double? fontsize;
  double? height;
  CustomButton(
      {super.key,
      this.color,
      this.buttontext,
      this.onTap,
      this.textColor,
      this.fontsize,
      this.height});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height ?? 80,
      width: 160,
      child: Padding(
        padding: EdgeInsets.all(8.0),
        child: Container(
          margin: EdgeInsets.only(top: 10),
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: color,
              shape: RoundedRectangleBorder(
                side: BorderSide(
                  color: Colors.black,
                  width: 1.5,
                ),
                borderRadius: BorderRadius.circular(15),
              ),
              padding: EdgeInsets.symmetric(vertical: 10),
            ),
            onPressed: () {
              onTap?.call();
            },
            child: Text(
              buttontext!,
              style: TextStyle(
                color: textColor ?? Colors.white,
                fontSize: fontsize ?? 22,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
