import 'package:clubos_flutter/components/member-card.dart';
import 'package:clubos_flutter/models/club-model.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class MembersBody extends StatelessWidget {
  Club club;
  MembersBody({super.key, required this.club});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(
              height: 20,
            ),
            Row(
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 30.0),
                  child: Text("About : ${club!.creator!.username}",
                      style: GoogleFonts.bebasNeue(
                        fontSize: 34,
                      )),
                )
              ],
            ),
            Container(
              margin: EdgeInsets.only(left: 20, right: 20, bottom: 20, top: 10),
              height: 320,
              decoration: BoxDecoration(
                boxShadow: const [
                  BoxShadow(
                      blurRadius: 1,
                      spreadRadius: 2,
                      color: Color.fromARGB(255, 156, 153, 153),
                      offset: Offset(-7, 8))
                ],
                border: Border.all(width: 0.4),
                color: const Color.fromARGB(255, 214, 210, 239),
                borderRadius: BorderRadius.all(
                  Radius.circular(10),
                ),
              ),
              child: SizedBox(
                width: double.infinity,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      height: 20,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          decoration: BoxDecoration(
                            border: Border.all(width: 1.5),
                            shape: BoxShape.circle,
                          ),
                          child: CircleAvatar(
                            radius: 50,
                            backgroundImage:
                                NetworkImage(club.creator!.imageUrl!),
                          ),
                        ),
                      ],
                    ),
                    Padding(
                      padding: const EdgeInsets.only(left: 18.0, top: 18),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "${club.creator!.username}",
                            style: TextStyle(
                              color: Colors.black,
                              fontSize: 22,
                            ),
                          ),
                          SizedBox(
                            height: 5,
                          ),
                          Text(
                            "${club.creator!.email}",
                            style: TextStyle(
                              color: Colors.black,
                              fontSize: 18,
                            ),
                          ),
                          SizedBox(
                            height: 5,
                          ),
                          Text(
                            "${club.creator!.year}",
                            style: TextStyle(
                              color: Colors.black,
                              fontSize: 18,
                            ),
                          ),
                          SizedBox(
                            height: 5,
                          ),
                          Text(
                            "${club.creator!.usn}",
                            style: TextStyle(
                              color: Colors.black,
                              fontSize: 18,
                            ),
                          ),
                          SizedBox(
                            height: 5,
                          ),
                          Text(
                            "${club.creator!.department}",
                            style: TextStyle(
                              color: Colors.black,
                              fontSize: 18,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Divider(),
            club.members!.isEmpty
                ? SizedBox(
                    height: 150,
                    child: Center(
                      child: Text(
                        "No Members",
                        style: GoogleFonts.bebasNeue(
                          fontSize: 34,
                        ),
                      ),
                    ),
                  )
                : Row(
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(left: 30.0),
                        child: Text(
                          "Members",
                          style: GoogleFonts.bebasNeue(
                            fontSize: 34,
                          ),
                        ),
                      ),
                    ],
                  ),
            Column(
              children: [
                ListView.builder(
                  shrinkWrap: true,
                  itemCount: club.members?.length,
                  itemBuilder: (context, index) {
                    return Container(
                      margin: EdgeInsets.only(
                        left: 35,
                        right: 35,
                        top: 10,
                        bottom: 15,
                      ),
                      height: 100,
                      decoration: BoxDecoration(
                        boxShadow: const [
                          BoxShadow(
                              spreadRadius: 2,
                              blurRadius: 1,
                              offset: Offset(5, 6),
                              color: const Color.fromARGB(255, 135, 134, 134))
                        ],
                        color: const Color.fromARGB(255, 214, 210, 239),
                        borderRadius: BorderRadius.all(
                          Radius.circular(10),
                        ),
                        border: Border.all(width: 1.5),
                      ),
                      child: SizedBox(
                        width: double.infinity,
                        child: Padding(
                            padding: const EdgeInsets.only(left: 15.0, top: 15),
                            child: MemberCard(club: club, index: index)),
                      ),
                    );
                  },
                ),
                SizedBox(
                  height: 20,
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}
