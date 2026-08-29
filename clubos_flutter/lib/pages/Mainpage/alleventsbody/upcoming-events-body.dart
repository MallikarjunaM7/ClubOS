import 'package:clubos_flutter/components/button.dart';
import 'package:clubos_flutter/models/event-model.dart';
import 'package:clubos_flutter/models/user-model.dart';
import 'package:clubos_flutter/pages/Mainpage/alleventsbody/services.dart';
import 'package:clubos_flutter/pages/UpcomingEventDetails/upcoming-event-details-page.dart';
import 'package:clubos_flutter/pages/signin/signin.dart';
import 'package:clubos_flutter/preferences/user-preference.dart';
import 'package:clubos_flutter/utils/socket.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:socket_io_client/socket_io_client.dart' as IO;

class UpcomingEventsBody extends StatefulWidget {
  const UpcomingEventsBody({super.key});

  @override
  State<UpcomingEventsBody> createState() => _UpcomingEventsBodyState();
}

class _UpcomingEventsBodyState extends State<UpcomingEventsBody> {
  AllEventsServices allEventsServices = AllEventsServices();
  late Future<List<Event>> fetchupcomingEvents;

  String getFormattedDateTime(DateTime dateTime) {
    final formatter = DateFormat('d MMMM yyyy, EEEE');
    return formatter.format(dateTime);
  }

  User? user;
  Future<User?> fetchUser() async {
    user = await getUserLocally();
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    fetchUser();
    print("HELLOOOOOO");
    fetchupcomingEvents = allEventsServices.getAllUpcomingEvents(true);
    print(socket!.connected);
    emitEvent("xxx", 'I am malli');
  }

  final colors = [
    Color(0xFFE3F2FD), // light blue
    Color(0xFFC8E6C9), // light green
    Color(0xFFFFF9C4), // light yellow
    Color(0xFFFFCCBC), // light orange
    Color(0xFFD1C4E9), // light purple
  ];
  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: fetchupcomingEvents,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return Center(
            child: CircularProgressIndicator(),
          );
        } else if (snapshot.hasError) {
          return Center(
            child: Text("${snapshot.error}"),
          );
        } else if (snapshot.hasData) {
          List<Event> upcomingEvents = snapshot.data!;
          print(upcomingEvents);
          return upcomingEvents.isEmpty
              ? Center(
                  child: Text(
                    "No Upcoming Events",
                    style: TextStyle(
                      color: Colors.grey,
                      fontSize: 24,
                    ),
                  ),
                )
              : Column(
                  children: [
                    SizedBox(
                      height: 20,
                    ),
                    Expanded(
                      child: ListView.builder(
                        itemCount: upcomingEvents.length,
                        itemBuilder: (context, index) {
                          Event event = upcomingEvents[index];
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
                              margin: EdgeInsets.only(
                                left: 15,
                                right: 15,
                                top: 15,
                                bottom: 0,
                              ),
                              height: 160,
                              decoration: BoxDecoration(
                                color: colors[index % colors.length],
                                border: Border.all(width: 1.5),
                                borderRadius: BorderRadius.all(
                                  Radius.circular(10),
                                ),
                                boxShadow: const [
                                  BoxShadow(
                                      blurRadius: 2,
                                      spreadRadius: 2,
                                      color: Color.fromARGB(255, 154, 152, 157),
                                      offset: Offset(5, 7))
                                ],
                              ),
                              child: Padding(
                                padding:
                                    const EdgeInsets.only(left: 18.0, top: 10),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Organized by: ${event.club!.clubname}',
                                      style: TextStyle(
                                        fontSize: 17,
                                        color: Colors.black,
                                      ),
                                    ),
                                    SizedBox(
                                      height: 10,
                                    ),
                                    Text(
                                      'Event Name : ${event.eventname}',
                                      style: TextStyle(
                                        fontSize: 17,
                                        color: Colors.black,
                                      ),
                                    ),
                                    SizedBox(
                                      height: 10,
                                    ),
                                    Text(
                                      'Event Type: ${event.eventcategory}',
                                      style: TextStyle(
                                        fontSize: 17,
                                        color: Colors.black,
                                      ),
                                    ),
                                    SizedBox(
                                      height: 10,
                                    ),
                                    Text(
                                      "Event on: ${getFormattedDateTime(event.datetime!)}",
                                      style: TextStyle(
                                        fontSize: 17,
                                        color: Colors.black,
                                      ),
                                    ),
                                    SizedBox(
                                      height: 10,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                    // SizedBox(
                    //   height: 20,
                    // ),
                    // CustomButton(
                    //   buttontext: "Logout",
                    //   color: Theme.of(context).colorScheme.primary,
                    //   onTap: () async {
                    //     await removeUserLocally();
                    //     Navigator.pushAndRemoveUntil(
                    //         context,
                    //         MaterialPageRoute(
                    //             builder: (context) => SignInPage()),
                    //         (route) => false);
                    //   },
                    // ),
                    SizedBox(
                      height: 70,
                    ),
                  ],
                );
        } else {
          return Center(
            child: Text("Unknown Error"),
          );
        }
      },
    );
  }
}
