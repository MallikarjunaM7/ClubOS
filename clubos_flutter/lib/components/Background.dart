import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class Background extends StatelessWidget {
  String? background;
  Background({super.key, this.background});

  @override
  Widget build(BuildContext context) {
    return Positioned.fill(
      child: SvgPicture.asset(
        background!,
        fit: BoxFit.cover,
      ),
    );
  }
}
