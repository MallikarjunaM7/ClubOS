import 'package:clubos_flutter/models/event-model.dart';
import 'package:clubos_flutter/pages/Mainpage/alleventsbody/services.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';

class PastEventsBody extends StatefulWidget {
  const PastEventsBody({super.key});

  @override
  State<PastEventsBody> createState() => _PastEventsBodyState();
}

class _PastEventsBodyState extends State<PastEventsBody> {
  AllEventsServices allEventsServices = AllEventsServices();
  late Future<List<Event>> fetchpastEvents;

  String getFormattedDateTime(DateTime dateTime) {
    final formatter = DateFormat('d MMMM yyyy, EEEE');
    return formatter.format(dateTime);
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    fetchpastEvents = allEventsServices.getAllUpcomingEvents(false);
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: fetchpastEvents,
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
          List<Event> pastEvents = snapshot.data!;
          print(pastEvents);
          return pastEvents.isEmpty
              ? Center(
                  child: Text(
                    "No Past Events",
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
                        itemCount: pastEvents.length,
                        itemBuilder: (context, index) {
                          Event event = pastEvents[index];
                          return Container(
                            margin: EdgeInsets.only(
                                left: 15, right: 15, top: 10, bottom: 0),
                            height: 160,
                            decoration: BoxDecoration(
                              color: Theme.of(context).colorScheme.primary,
                              border: Border.all(width: 1.5),
                              borderRadius: BorderRadius.all(
                                Radius.circular(10),
                              ),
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
                                      color: Theme.of(context)
                                          .colorScheme
                                          .secondary,
                                    ),
                                  ),
                                  SizedBox(
                                    height: 10,
                                  ),
                                  Text(
                                    'Event Name : ${event.eventname}',
                                    style: TextStyle(
                                      fontSize: 17,
                                      color: Theme.of(context)
                                          .colorScheme
                                          .secondary,
                                    ),
                                  ),
                                  SizedBox(
                                    height: 10,
                                  ),
                                  Text(
                                    'Event Type: ${event.eventcategory}',
                                    style: TextStyle(
                                      fontSize: 17,
                                      color: Theme.of(context)
                                          .colorScheme
                                          .secondary,
                                    ),
                                  ),
                                  SizedBox(
                                    height: 10,
                                  ),
                                  Text(
                                    "Event on: ${getFormattedDateTime(event.datetime!)}",
                                    style: TextStyle(
                                      fontSize: 17,
                                      color: Theme.of(context)
                                          .colorScheme
                                          .secondary,
                                    ),
                                  ),
                                  SizedBox(
                                    height: 10,
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                    SizedBox(
                      height: 20,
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
