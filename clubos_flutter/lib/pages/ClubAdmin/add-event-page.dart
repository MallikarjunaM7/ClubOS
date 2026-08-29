import 'package:clubos_flutter/components/button.dart';
import 'package:clubos_flutter/components/customflushbar.dart';
import 'package:clubos_flutter/components/dropdown.dart';
import 'package:clubos_flutter/components/input.dart';
import 'package:clubos_flutter/models/club-member.dart';
import 'package:clubos_flutter/models/club-model.dart';
import 'package:clubos_flutter/models/user-model.dart';
import 'package:clubos_flutter/pages/ClubAdmin/services.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';

class AddEventPage extends StatefulWidget {
  Club club;
  AddEventPage({super.key, required this.club});

  @override
  State<AddEventPage> createState() => _AddEventPageState();
}

class _AddEventPageState extends State<AddEventPage> {
  Future<Club?>? clubDetails;

  String? selectedCategory;
  User? selectedContactMember;

  List<String> categories = ['Informative', 'Fun', 'Competition'];
  DateTime? selectedDateTime;

  TextEditingController eventNameController = TextEditingController();
  TextEditingController eventDescriptionController = TextEditingController();
  TextEditingController eventvenueController = TextEditingController();
  ClubAdminServices clubAdminServices = ClubAdminServices();

  @override
  void initState() {
    super.initState();
    clubDetails = clubAdminServices.getClubById(widget.club);
  }

  @override
  Widget build(BuildContext context) {
    Future<void> pickDateTime(BuildContext context) async {
      DateTime now = DateTime.now();
      DateTime? pickedDate = await showDatePicker(
        context: context,
        initialDate: now,
        firstDate: DateTime(2024),
        lastDate: now.add(Duration(days: 7)),
      );

      if (pickedDate == null) return;

      TimeOfDay? pickedTime = await showTimePicker(
        context: context,
        initialTime: TimeOfDay.now(),
      );

      if (pickedTime == null) return;

      DateTime finalDateTime = DateTime(
        pickedDate.year,
        pickedDate.month,
        pickedDate.day,
        pickedTime.hour,
        pickedTime.minute,
      );

      setState(() {
        selectedDateTime = finalDateTime;
      });
    }

    String getFormattedDateTime(DateTime dateTime) {
      final formatter = DateFormat('d MMMM yyyy, EEEE \'at\' h:mm a');
      return formatter.format(dateTime);
    }

    String eventname = eventNameController.text;
    String eventdescription = eventDescriptionController.text;
    String eventvenue = eventvenueController.text;

    void onAddEvent() async {
      if (selectedCategory == null ||
          selectedContactMember == null ||
          selectedDateTime == null ||
          eventvenue == "" ||
          eventname == "" ||
          eventdescription == "") {
        showCustomFlushbar("Enter All Details", Colors.red, Icons.cancel);
        return;
      }
      Map<String, dynamic> response = await clubAdminServices.addEvent(
        widget.club,
        eventname,
        eventdescription,
        selectedCategory!,
        selectedDateTime!,
        eventvenue,
        selectedContactMember!,
      );

      if (response["success"]) {
        print("Added Event Successfully");
        setState(() {
          eventNameController.clear();
          eventDescriptionController.clear();
          eventvenueController.clear();
          selectedCategory = null;
          selectedContactMember = null;
          selectedDateTime = null;
        });
        // showCustomFlushbar(
        //     context, response["message"], Colors.green, Icons.check_rounded);
        // Navigator.pop(context);
      } else {
        showCustomFlushbar(response["message"], Colors.red, Icons.cancel);
      }
    }

    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      body: FutureBuilder(
        future: clubDetails,
        builder: (context, snapshot) {
          print(snapshot.data);
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(
              child: CircularProgressIndicator(),
            );
          } else if (snapshot.hasError) {
            return Center(
              child: Text("${snapshot.error}"),
            );
          } else if (snapshot.hasData) {
            Club? club = snapshot.data;
            late List<User?> contactList = [];
            for (int i = 0; i < club!.members!.length!; i++) {
              contactList.add(club!.members![i].user);
            }
            return SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SizedBox(
                    height: 20,
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(left: 27.0),
                        child: Text(
                          "Enter Event Name :",
                          style: GoogleFonts.sofiaSans(
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      Input(
                        hintText: "Event Name",
                        controller: eventNameController,
                      ),
                      Padding(
                        padding: const EdgeInsets.only(left: 27.0, top: 10),
                        child: Text(
                          "Enter Description:",
                          style: GoogleFonts.sofiaSans(
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 25.0)
                            .copyWith(top: 7),
                        child: TextField(
                          controller: eventDescriptionController,
                          maxLines: 5,
                          decoration: InputDecoration(
                            hintText: "This is showed in description section",
                            hintStyle: TextStyle(color: Colors.grey),
                            enabledBorder: OutlineInputBorder(
                              borderRadius:
                                  BorderRadius.all(Radius.circular(15)),
                              borderSide: BorderSide(
                                color: Colors.black,
                                width: 1,
                              ),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius:
                                  BorderRadius.all(Radius.circular(15)),
                              borderSide: BorderSide(
                                color: Colors.black,
                                width: 1,
                              ),
                            ),
                            filled: true,
                            fillColor: Colors.white,
                            border: OutlineInputBorder(
                              borderSide: BorderSide(width: 0.88),
                            ),
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(left: 27.0, top: 10),
                        child: Text(
                          "Select Category:",
                          style: GoogleFonts.sofiaSans(
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(
                            left: 27.0, right: 27, top: 5),
                        child: DropdownComponent(
                          type: "Category",
                          selected: selectedCategory,
                          options: categories,
                          onSelect: (String? newCategory) {
                            setState(
                              () {
                                selectedCategory = newCategory;
                              },
                            );
                          },
                        ),
                      ),
                      selectedDateTime == null
                          ? Padding(
                              padding:
                                  const EdgeInsets.only(left: 27.0, top: 15),
                              child: Text(
                                "No Date Selected ",
                                style: GoogleFonts.sofiaSans(
                                  fontSize: 28,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            )
                          : Padding(
                              padding:
                                  const EdgeInsets.only(left: 27.0, top: 15),
                              child: Text(
                                getFormattedDateTime(selectedDateTime!),
                                style: GoogleFonts.sofiaSans(
                                  fontSize: 22,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                      Padding(
                        padding: const EdgeInsets.only(left: 17.0),
                        child: CustomButton(
                          buttontext: "Date and Time",
                          color: Theme.of(context).colorScheme.primary,
                          fontsize: 18,
                          onTap: () {
                            pickDateTime(context);
                          },
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(left: 27.0),
                        child: Text(
                          "Enter Venue :",
                          style: GoogleFonts.sofiaSans(
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      Input(
                        hintText: "Enter Venue of Event",
                        controller: eventvenueController,
                      ),
                      Padding(
                        padding: const EdgeInsets.only(left: 27.0, top: 10),
                        child: Text(
                          "Select Contact Member:",
                          style: GoogleFonts.sofiaSans(
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(
                            left: 27.0, right: 27, top: 5),
                        child: DropdownComponent<User?>(
                          type: "Contact Member",
                          getLabel: (user) => user?.username!,
                          selected: selectedContactMember,
                          options: contactList,
                          onSelect: (User? selectedUsername) {
                            setState(
                              () {
                                selectedContactMember = selectedUsername;
                                print(selectedContactMember!.usn);
                              },
                            );
                          },
                        ),
                      ),
                      Center(
                        child: CustomButton(
                          color: Theme.of(context).colorScheme.primary,
                          buttontext: "Create",
                          onTap: onAddEvent,
                        ),
                      ),
                      SizedBox(
                        height: 20,
                      )
                    ],
                  )
                ],
              ),
            );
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
