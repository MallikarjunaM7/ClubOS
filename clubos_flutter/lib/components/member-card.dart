import 'package:clubos_flutter/models/club-model.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class MemberCard extends StatelessWidget {
  Club club;
  int index;
  MemberCard({super.key, required this.club, required this.index});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Container(
          margin: EdgeInsets.only(bottom: 15),
          decoration: BoxDecoration(
            border: Border.all(width: 1.5),
            shape: BoxShape.circle,
          ),
          child: CircleAvatar(
            radius: 35,
            backgroundImage:
                NetworkImage(club.members![index]!.user!.imageUrl!),
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(left: 18.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "${club.members?[index].user.username}",
                    style: GoogleFonts.barlowCondensed(
                      fontSize: 28,
                      color: Colors.black,
                    ),
                  ),
                  Text(
                    "${club.members?[index].role}",
                    style: GoogleFonts.barlowCondensed(
                      fontSize: 18,
                      color: Colors.black,
                    ),
                    softWrap: true,
                    overflow: TextOverflow.fade,
                  )
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}
