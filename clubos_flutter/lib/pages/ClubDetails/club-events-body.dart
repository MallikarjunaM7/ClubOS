import 'package:clubos_flutter/components/button.dart';
import 'package:clubos_flutter/models/club-model.dart';
import 'package:clubos_flutter/models/event-model.dart';
import 'package:clubos_flutter/pages/ClubAdmin/services.dart';
import 'package:clubos_flutter/pages/ClubDetails/services.dart';
import 'package:clubos_flutter/pages/Mainpage/alleventsbody/services.dart';
import 'package:clubos_flutter/pages/UpcomingEventDetails/upcoming-event-details-page.dart';
import 'package:clubos_flutter/pages/signin/signin.dart';
import 'package:clubos_flutter/preferences/user-preference.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';

class ClubEventsBody extends StatefulWidget {
  Club? club;
  ClubEventsBody({super.key, required this.club});

  @override
  State<ClubEventsBody> createState() => _ClubEventsBodyState();
}

class _ClubEventsBodyState extends State<ClubEventsBody> {
  final colors = [
    Color(0xFFFFD4B2),
    Color(0xFFFFF6BD),
    Color(0xFFCEEDC7),
    Color(0xFF86C8BC),
    Color(0xFFB9F3FC),
  ];

  ClubDetailsServices clubDetailsServices = ClubDetailsServices();
  late Future<List<List<Event>>> fetchupcomingEvents;

  String getFormattedDateTime(DateTime dateTime) {
    final formatter = DateFormat('d MMMM yyyy, EEEE');
    return formatter.format(dateTime);
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    fetchupcomingEvents = clubDetailsServices.getAllEventsOfClub(widget.club!);
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: fetchupcomingEvents,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return Center(child: CircularProgressIndicator());
        } else if (snapshot.hasError) {
          return Center(child: Text("${snapshot.error}"));
        } else if (snapshot.hasData) {
          List<List<Event>> allEvents = snapshot.data!;

          return allEvents[0].length == 0 && allEvents[1].length == 0
              ? Center(
                  child: Text(
                    "Currently No Events of this Club",
                    style: TextStyle(
                      color: Colors.grey,
                      fontSize: 22,
                    ),
                  ),
                )
              : SingleChildScrollView(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 20),
                    child: SizedBox(
                      width: double.infinity,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Center(
                            child: Center(
                                child: Text(
                              "Upcoming Events",
                              style: TextStyle(
                                fontSize: 24,
                              ),
                            )),
                          ),
                          ...allEvents[0].asMap().entries.map((eventEntry) {
                            Event event = eventEntry.value;
                            int index = eventEntry.key;
                            return GestureDetector(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) =>
                                        UpcomingEventDetailPage(event: event),
                                  ),
                                );
                              },
                              child: Container(
                                margin: EdgeInsets.symmetric(
                                    horizontal: 15, vertical: 10),
                                height: 180,
                                width: double.infinity,
                                decoration: BoxDecoration(
                                  boxShadow: const [
                                    BoxShadow(
                                      spreadRadius: 2,
                                      blurRadius: 1,
                                      offset: Offset(7, 8),
                                      color: const Color.fromARGB(
                                          255, 135, 134, 134),
                                    ),
                                  ],
                                  color: colors[index % colors.length],
                                  border: Border.all(width: 1.5),
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.only(
                                      left: 18.0, top: 10),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                          'Organized by: ${event.club!.clubname}',
                                          style: TextStyle(
                                              fontSize: 17,
                                              color: Colors.black)),
                                      SizedBox(height: 10),
                                      Text('Event Name : ${event.eventname}',
                                          style: TextStyle(
                                              fontSize: 17,
                                              color: Colors.black)),
                                      SizedBox(height: 10),
                                      Text('Event Type: ${event.eventcategory}',
                                          style: TextStyle(
                                              fontSize: 17,
                                              color: Colors.black)),
                                      SizedBox(height: 10),
                                      Text(
                                          "Event on: ${getFormattedDateTime(event.datetime!)}",
                                          style: TextStyle(
                                              fontSize: 17,
                                              color: Colors.black)),
                                    ],
                                  ),
                                ),
                              ),
                            );
                          }),
                          SizedBox(height: 20),
                          Center(
                              child: Text(
                            "Past Events",
                            style: TextStyle(
                              fontSize: 24,
                            ),
                          )),
                          ...allEvents[1].asMap().entries.map((eventEntry) {
                            Event event = eventEntry.value;
                            int index = eventEntry.key;
                            return GestureDetector(
                              //   onTap: () {
                              //     Navigator.push(
                              //       context,
                              //       MaterialPageRoute(
                              //         builder: (context) =>
                              //             UpcomingEventDetailPage(event: event),
                              //       ),
                              //     );
                              //},
                              child: Container(
                                margin: EdgeInsets.symmetric(
                                    horizontal: 15, vertical: 10),
                                height: 180,
                                width: double.infinity,
                                decoration: BoxDecoration(
                                  color: colors[index % colors.length],
                                  boxShadow: const [
                                    BoxShadow(
                                      spreadRadius: 2,
                                      blurRadius: 1,
                                      offset: Offset(7, 8),
                                      color: const Color.fromARGB(
                                          255, 135, 134, 134),
                                    ),
                                  ],
                                  border: Border.all(width: 1.5),
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.only(
                                      left: 18.0, top: 10),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                          'Organized by: ${event.club!.clubname}',
                                          style: TextStyle(
                                              fontSize: 17,
                                              color: Colors.black)),
                                      SizedBox(height: 10),
                                      Text('Event Name : ${event.eventname}',
                                          style: TextStyle(
                                              fontSize: 17,
                                              color: Colors.black)),
                                      SizedBox(height: 10),
                                      Text('Event Type: ${event.eventcategory}',
                                          style: TextStyle(
                                              fontSize: 17,
                                              color: Colors.black)),
                                      SizedBox(height: 10),
                                      Text(
                                          "Event on: ${getFormattedDateTime(event.datetime!)}",
                                          style: TextStyle(
                                              fontSize: 17,
                                              color: Colors.black)),
                                    ],
                                  ),
                                ),
                              ),
                            );
                          }),
                        ],
                      ),
                    ),
                  ),
                );
        } else {
          return Center(child: Text("Unknown Error"));
        }
      },
    );
  }
}
