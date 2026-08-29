import 'package:flutter/material.dart';

class Circleavatar extends StatelessWidget {
  String? image;
  double? height;
  Circleavatar({super.key, this.image, this.height});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(
          color: Colors.black,
          width: 4,
        ),
      ),
      child: CircleAvatar(
        radius: 50,
        backgroundColor: Colors.white,
        child: Image.asset(
          image!,
          height: height,
        ),
      ),
    );
  }
}
