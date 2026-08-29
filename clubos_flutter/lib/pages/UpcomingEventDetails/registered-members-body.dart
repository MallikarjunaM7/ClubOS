import 'package:clubos_flutter/models/event-model.dart';
import 'package:clubos_flutter/models/user-model.dart';
import 'package:clubos_flutter/pages/UpcomingEventDetails/services.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class RegisteredMembersBody extends StatefulWidget {
  Event event;
  RegisteredMembersBody({super.key, required this.event});

  @override
  State<RegisteredMembersBody> createState() => _RegisteredMembersBodyState();
}

class _RegisteredMembersBodyState extends State<RegisteredMembersBody> {
  UpcomingEventDetailsServices upcomingEventDetailsServices =
      UpcomingEventDetailsServices();

  late Future<Map<String, dynamic>> getParticipants;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    getParticipants =
        upcomingEventDetailsServices.checkIfMemberOrCreater(widget.event);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: FutureBuilder(
        future: getParticipants,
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
            Map<String, dynamic>? map = snapshot.data;
            if (map!["belongsToClub"] == false) {
              return Center(
                child: Text(
                    "No are not part of this club to see registered Participants"),
              );
            } else {
              Map<String, dynamic>? map = snapshot.data;
              List<User> registedStudents = [];
              print(map!["event"]);
              Event event = Event.fromJSON(map!["event"]);
              print(event.registeredmembers);
              for (int i = 0; i < event.registeredmembers!.length; i++) {
                registedStudents.add(event.registeredmembers![i]);
              }
              return registedStudents.length == 0
                  ? Center(
                      child: Text("No Participants"),
                    )
                  : SingleChildScrollView(
                      child: Column(
                        children: [
                          ...registedStudents.map((student) {
                            return Container(
                              margin: EdgeInsets.only(
                                left: 15,
                                right: 15,
                                top: 10,
                                bottom: 15,
                              ),
                              height: 240,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(12),
                                color: const Color.fromARGB(255, 214, 210, 239),
                                boxShadow: const [
                                  BoxShadow(
                                    color: Color.fromARGB(255, 133, 131, 131),
                                    blurRadius: 2,
                                    spreadRadius: 1,
                                    offset: Offset(-10, 10),
                                  ),
                                ],
                              ),
                              child: SizedBox(
                                width: double.infinity,
                                child: Padding(
                                  padding: const EdgeInsets.only(
                                      left: 15.0, top: 15),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: [
                                      Container(
                                        margin: EdgeInsets.only(bottom: 30),
                                        decoration: BoxDecoration(
                                          border: Border.all(width: 1.5),
                                          shape: BoxShape.circle,
                                        ),
                                        child: CircleAvatar(
                                          radius: 40,
                                          backgroundImage:
                                              NetworkImage(student.imageUrl!),
                                        ),
                                      ),
                                      Padding(
                                        padding:
                                            const EdgeInsets.only(left: 13.0),
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.start,
                                          children: [
                                            Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                SizedBox(
                                                  height: 5,
                                                ),
                                                Text(
                                                  "${student.username!}",
                                                  style: GoogleFonts
                                                      .barlowCondensed(
                                                    fontSize: 26,
                                                    color: Colors.black,
                                                  ),
                                                  softWrap: true,
                                                  overflow: TextOverflow.fade,
                                                ),
                                                Text(
                                                  "+91 ${student.phone!}",
                                                  style: GoogleFonts
                                                      .barlowCondensed(
                                                    fontSize: 22,
                                                    color: Colors.black,
                                                  ),
                                                  softWrap: true,
                                                  overflow: TextOverflow.fade,
                                                ),
                                                Text(
                                                  "${student.email!}",
                                                  style: GoogleFonts
                                                      .barlowCondensed(
                                                    fontSize: 22,
                                                    color: Colors.black,
                                                  ),
                                                  softWrap: true,
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                ),
                                                Text(
                                                  "${student.usn}",
                                                  style: GoogleFonts
                                                      .barlowCondensed(
                                                    fontSize: 22,
                                                    color: Colors.black,
                                                  ),
                                                  softWrap: true,
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                ),
                                                Text(
                                                  "${student.year!}",
                                                  style: GoogleFonts
                                                      .barlowCondensed(
                                                    fontSize: 22,
                                                    color: Colors.black,
                                                  ),
                                                  softWrap: true,
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                ),
                                                Text(
                                                  "${student.department!}",
                                                  style: GoogleFonts
                                                      .barlowCondensed(
                                                    fontSize: 20,
                                                    color: Colors.black,
                                                  ),
                                                  softWrap: true,
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            );
                          })
                        ],
                      ),
                    );
            }
          } else {
            return Center(
              child: Text("Unknown Error"),
            );
          }
        },
      ),
    );
  }
}
