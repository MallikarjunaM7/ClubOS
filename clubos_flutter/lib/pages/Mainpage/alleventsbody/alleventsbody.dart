import 'package:clubos_flutter/components/button.dart';
import 'package:clubos_flutter/pages/Mainpage/alleventsbody/past-events-body.dart';
import 'package:clubos_flutter/pages/Mainpage/alleventsbody/upcoming-events-body.dart';
import 'package:clubos_flutter/pages/SignUp/signup.dart';
import 'package:clubos_flutter/preferences/user-preference.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AllEventsBody extends StatelessWidget {
  const AllEventsBody({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        backgroundColor: Theme.of(context).colorScheme.surface,
        appBar: AppBar(
          backgroundColor: const Color.fromARGB(
              255, 214, 210, 239), // <-- Make AppBar transparent
          elevation: 4,
          shadowColor: const Color.fromARGB(255, 96, 94, 94),
          toolbarHeight: 60,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(10),
              bottomRight: Radius.circular(10),
            ),
            side: BorderSide(width: 1.5),
          ),
          bottom: TabBar(
            unselectedLabelColor: Colors.grey,
            labelColor: Colors.black,
            tabs: const [
              Column(
                children: [
                  Icon(Icons.schedule),
                  SizedBox(
                    height: 5,
                  ),
                  Text("Upcoming"),
                  SizedBox(
                    height: 4,
                  ),
                ],
              ),
              Column(
                children: [
                  Icon(Icons.history),
                  SizedBox(
                    height: 5,
                  ),
                  Text("Completed"),
                  SizedBox(
                    height: 4,
                  ),
                ],
              ),
            ],
          ),
          title: Padding(
            padding: const EdgeInsets.only(bottom: 15.0, top: 10),
            child: Text(
              "Club Events",
              style: GoogleFonts.signikaNegative(
                fontWeight: FontWeight.w500,
                fontSize: 32,
                color: Colors.black,
              ),
            ),
          ),
          centerTitle: true,
        ),
        body: TabBarView(children: const [
          UpcomingEventsBody(),
          PastEventsBody(),
        ]),
      ),
    );
  }
}
