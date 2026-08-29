import 'package:clubos_flutter/pages/ClubDetails/clubdetailpage.dart';
import 'package:flutter/material.dart';

import '../models/club-model.dart';

class Clubcard extends StatelessWidget {
  Club club;
  VoidCallback onTap;
  Color? color;
  Clubcard({super.key, required this.club, required this.onTap, this.color});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: EdgeInsets.only(left: 20, right: 20, top: 20),
        width: double.infinity,
        height: 150,
        decoration: BoxDecoration(
            color: color ?? const Color.fromARGB(255, 214, 210, 239),
            borderRadius: BorderRadius.all(Radius.circular(10)),
            border: Border.all(
              color: Colors.black,
              width: 0.42,
            ),
            boxShadow: const [
              BoxShadow(
                  blurRadius: 2,
                  spreadRadius: 1,
                  color: Color.fromARGB(255, 133, 132, 133),
                  offset: Offset(-5, 10))
            ]),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: EdgeInsets.only(left: 16.0, top: 12),
              child: Text(
                "Club Name: ${club.clubname}",
                style: TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.w400,
                  fontSize: 20,
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.only(left: 16.0, top: 12),
              child: Text(
                "Category Type: ${club.category}",
                style: TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.w400,
                  fontSize: 18,
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.only(left: 16.0, top: 12),
              child: Text(
                "Creator Name: ${club.creator?.username ?? 'Unknown'}",
                style: TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.w400,
                  fontSize: 18,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
