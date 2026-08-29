import 'package:clubos_flutter/components/button.dart';
import 'package:clubos_flutter/components/customflushbar.dart';
import 'package:clubos_flutter/models/event-model.dart';
import 'package:clubos_flutter/pages/UpcomingEventDetails/registered-members-body.dart';
import 'package:clubos_flutter/pages/UpcomingEventDetails/services.dart';
import 'package:clubos_flutter/pages/UpcomingEventDetails/upcoming-event-body.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';

class UpcomingEventDetailPage extends StatefulWidget {
  Event event;
  UpcomingEventDetailPage({super.key, required this.event});

  @override
  State<UpcomingEventDetailPage> createState() =>
      _UpcomingEventDetailPageState();
}

class _UpcomingEventDetailPageState extends State<UpcomingEventDetailPage> {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
          backgroundColor: const Color.fromARGB(255, 255, 255, 255),
          appBar: AppBar(
            bottom: TabBar(
              labelColor: Colors.black,
              unselectedLabelColor: const Color.fromARGB(255, 125, 124, 124),
              tabs: const [
                Column(
                  children: [
                    Icon(Icons.calendar_month_outlined),
                    SizedBox(
                      height: 5,
                    ),
                    Text("Description"),
                    SizedBox(
                      height: 4,
                    ),
                  ],
                ),
                Column(
                  children: [
                    Icon(Icons.group),
                    SizedBox(
                      height: 5,
                    ),
                    Text("Participants"),
                    SizedBox(
                      height: 4,
                    ),
                  ],
                ),
              ],
            ),
            leading: Transform.translate(
              offset: Offset(20, -6),
              child: IconButton(
                icon: Icon(Icons.arrow_back, color: Colors.black),
                onPressed: () => Navigator.pop(context),
              ),
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(10),
                bottomRight: Radius.circular(10),
              ),
              side: BorderSide(width: 1.5),
            ),
            iconTheme: IconThemeData(color: Colors.white),
            backgroundColor: const Color.fromARGB(
                255, 229, 215, 242), // <-- Make AppBar transparent
            elevation: 0,
            toolbarHeight: 70,

            title: Padding(
              padding: const EdgeInsets.only(bottom: 8.0),
              child: Text(
                "Event Details",
                style: GoogleFonts.signikaNegative(
                  fontWeight: FontWeight.w500,
                  fontSize: 34,
                  color: Colors.black,
                ),
              ),
            ),
            centerTitle: true,
          ),
          body: TabBarView(children: [
            UpcomingEventDetailsBody(event: widget.event),
            RegisteredMembersBody(event: widget.event),
          ])),
    );
  }
}
