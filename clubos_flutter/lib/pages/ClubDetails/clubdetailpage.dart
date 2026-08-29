import 'package:clubos_flutter/components/button.dart';
import 'package:clubos_flutter/models/club-model.dart';
import 'package:clubos_flutter/pages/ClubDetails/club-events-body.dart';
import 'package:clubos_flutter/pages/ClubDetails/membersbody.dart';
import 'package:clubos_flutter/pages/ClubDetails/overviewbody.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ClubDetails extends StatelessWidget {
  Club club;
  ClubDetails({super.key, required this.club});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          shadowColor: Colors.black,

          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(10),
              bottomRight: Radius.circular(10),
            ),
          ),
          toolbarHeight: 70,
          leading: Transform.translate(
            offset: Offset(15, 2),
            child: IconButton(
              icon: Icon(Icons.arrow_back, color: Colors.black),
              onPressed: () => Navigator.pop(context),
            ),
          ),
          backgroundColor: const Color.fromARGB(
              255, 229, 215, 242), // <-- Make AppBar transparent
          elevation: 6,
          title: Padding(
            padding: const EdgeInsets.only(top: 0, left: 8),
            child: Text(
              "${club.clubname}",
              style: GoogleFonts.signikaNegative(
                fontWeight: FontWeight.w500,
                fontSize: 30,
                color: Colors.black,
              ),
            ),
          ),
          centerTitle: true,
          bottom: TabBar(
            labelColor: Colors.black,
            unselectedLabelColor: Colors.black,
            tabs: const [
              Column(
                children: [
                  Icon(
                    Icons.account_balance,
                    size: 22,
                  ),
                  SizedBox(
                    height: 4,
                  ),
                  Text(
                    "Overview",
                    style: TextStyle(color: Colors.black),
                  ),
                ],
              ),
              Column(
                children: [
                  Icon(
                    Icons.people,
                    size: 24,
                  ),
                  SizedBox(
                    height: 0,
                  ),
                  Text(
                    "Members",
                    style: TextStyle(color: Colors.black),
                  ),
                ],
              ),
              Column(
                children: [
                  Icon(
                    Icons.event,
                    size: 24,
                  ),
                  SizedBox(
                    height: 0,
                  ),
                  Text(
                    "Events",
                    style: TextStyle(color: Colors.black),
                  ),
                ],
              ),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            OverviewBody(
              club: club,
            ),
            MembersBody(club: club),
            ClubEventsBody(
              club: club,
            ),
          ],
        ),
      ),
    );
  }
}
