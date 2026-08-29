import 'package:action_slider/action_slider.dart';
import 'package:clubos_flutter/components/button.dart';
import 'package:clubos_flutter/components/customflushbar.dart';
import 'package:clubos_flutter/models/event-model.dart';
import 'package:clubos_flutter/pages/UpcomingEventDetails/services.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';

class UpcomingEventDetailsBody extends StatefulWidget {
  Event event;
  UpcomingEventDetailsBody({super.key, required this.event});

  @override
  State<UpcomingEventDetailsBody> createState() =>
      _UpcomingEventDetailsBodyState();
}

class _UpcomingEventDetailsBodyState extends State<UpcomingEventDetailsBody> {
  UpcomingEventDetailsServices upcomingEventDetailsServices =
      UpcomingEventDetailsServices();

  void registerForEvent() async {
    Map<String, dynamic> res =
        await upcomingEventDetailsServices.registerForEvent(widget.event);

    if (res["success"]) {
      showCustomFlushbar(res["message"], Colors.green, Icons.check_rounded);
    } else {
      showCustomFlushbar(res["message"], Colors.red, Icons.cancel);
    }
  }

  String getFormattedDateTime(DateTime dateTime) {
    final formatter = DateFormat('EEEE');
    return formatter.format(dateTime);
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SizedBox(
            height: 20,
          ),
          Padding(
            padding: const EdgeInsets.only(left: 0.0, top: 5),
            child: Text(
              "${widget.event.eventname}",
              style: TextStyle(
                fontSize: 28,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 0, top: 5),
            child: Text(
              "${widget.event.club!.clubname}",
              style: TextStyle(
                fontSize: 24,
              ),
            ),
          ),
          SizedBox(
            height: 10,
          ),
          Divider(),
          SizedBox(
            height: 10,
          ),
          Container(
            margin: EdgeInsets.symmetric(horizontal: 15),
            padding: EdgeInsets.all(20),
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
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.only(right: 10),
                  child: Text(
                    "Description of the Event: ",
                    style: TextStyle(
                      fontSize: 24,
                      color: Colors.black,
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(
                    left: 10.0,
                    top: 10,
                  ),
                  child: Text(
                    textAlign: TextAlign.left,
                    "${widget.event.eventdescription}",
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w500,
                      color: Colors.black,
                    ),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(25.0),
            child: ActionSlider.standard(
              reverseSlideAnimationDuration: Duration(seconds: 2),
              rolling: true,
              icon: Icon(
                Icons.arrow_right_alt_rounded,
                color: Colors.black,
              ),
              toggleColor: const Color.fromARGB(255, 255, 255, 255),
              backgroundColor: const Color.fromARGB(255, 53, 52, 52),
              child: Text(
                "Swipe to Create",
                style: TextStyle(
                  color: Colors.white,
                ),
              ),
              action: (controller) {
                print("SCrolled");
                registerForEvent();
              },
            ),
          ),
          SizedBox(
            height: 10,
          ),
          Divider(),
          SizedBox(
            height: 0,
          ),
          Padding(
            padding: const EdgeInsets.only(left: 2.0, top: 5),
            child: Text(
              "Other Details",
              style: TextStyle(
                fontSize: 28,
              ),
            ),
          ),
          SizedBox(
            height: 10,
          ),
          Container(
            height: 240,
            width: double.infinity,
            margin: EdgeInsets.symmetric(horizontal: 15),
            padding: EdgeInsets.all(20),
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
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      textAlign: TextAlign.left,
                      "Type of Event: ${widget.event.eventcategory}",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w500,
                        color: Colors.black,
                      ),
                    ),
                    SizedBox(
                      height: 10,
                    ),
                    Text(
                      textAlign: TextAlign.left,
                      "Venue of Event: ${widget.event.eventvenue}",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w500,
                        color: Colors.black,
                      ),
                    ),
                    SizedBox(
                      height: 10,
                    ),
                    Text(
                      textAlign: TextAlign.left,
                      "Date of Event: ${widget.event.datetime!.day} / ${widget.event.datetime!.month} / ${widget.event.datetime!.year}",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w500,
                        color: Colors.black,
                      ),
                    ),
                    SizedBox(
                      height: 10,
                    ),
                    Text(
                      textAlign: TextAlign.left,
                      "Day of Event: ${getFormattedDateTime(widget.event.datetime!)}",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w500,
                        color: Colors.black,
                      ),
                    ),
                    SizedBox(
                      height: 10,
                    ),
                    Text(
                      textAlign: TextAlign.left,
                      "TIme of Event: ${widget.event.datetime!.hour} : ${widget.event.datetime!.minute}",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w500,
                        color: Colors.black,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          SizedBox(
            height: 10,
          ),
          Divider(),
          SizedBox(
            height: 0,
          ),
          Padding(
            padding: const EdgeInsets.only(left: 2.0, top: 5),
            child: Text(
              "Contact for Queries",
              style: TextStyle(
                fontSize: 28,
              ),
            ),
          ),
          Container(
            margin: EdgeInsets.only(
              left: 15,
              right: 15,
              top: 10,
              bottom: 15,
            ),
            height: 140,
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
                padding: const EdgeInsets.only(left: 15.0, top: 15),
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
                            NetworkImage(widget.event.contactmember!.imageUrl!),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(left: 13.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              SizedBox(
                                height: 5,
                              ),
                              Text(
                                "${widget.event.contactmember!.username!}",
                                style: GoogleFonts.barlowCondensed(
                                  fontSize: 26,
                                  color: Colors.black,
                                ),
                                softWrap: true,
                                overflow: TextOverflow.fade,
                              ),
                              Text(
                                "+91 ${widget.event.contactmember!.phone!}",
                                style: GoogleFonts.barlowCondensed(
                                  fontSize: 22,
                                  color: Colors.black,
                                ),
                                softWrap: true,
                                overflow: TextOverflow.fade,
                              ),
                              Text(
                                "${widget.event.contactmember!.email!}",
                                style: GoogleFonts.barlowCondensed(
                                  fontSize: 22,
                                  color: Colors.black,
                                ),
                                softWrap: true,
                                overflow: TextOverflow.ellipsis,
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
          ),
          SizedBox(
            height: 15,
          ),
        ],
      ),
    );
  }
}
