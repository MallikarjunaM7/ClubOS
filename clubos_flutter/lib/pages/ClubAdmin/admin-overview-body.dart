import 'package:clubos_flutter/components/button.dart';
import 'package:clubos_flutter/components/customflushbar.dart';
import 'package:clubos_flutter/components/dropdown.dart';
import 'package:clubos_flutter/components/input.dart';
import 'package:clubos_flutter/models/club-model.dart';
import 'package:clubos_flutter/models/user-model.dart';
import 'package:clubos_flutter/pages/AddMember/add-member-page.dart';
import 'package:clubos_flutter/pages/ClubAdmin/services.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AdminOverviewBody extends StatefulWidget {
  Club? club;
  AdminOverviewBody({super.key, this.club});

  @override
  State<AdminOverviewBody> createState() => _AdminOverviewBodyState();
}

class _AdminOverviewBodyState extends State<AdminOverviewBody> {
  TextEditingController newclubdescriptioncontroller = TextEditingController();
  TextEditingController newclubnameController = TextEditingController();
  TextEditingController currentcreatorroleController = TextEditingController();
  ClubAdminServices clubAdminServices = ClubAdminServices();

  String? newselectedCategory;
  User? newselectedMember;
  Future<Club?>? clubDetails;

  List<String> categories = [
    'Adventure',
    'Acting',
    'Dance',
    'Technical',
  ];

  void editDetails() async {
    print("Clicked");
    Map<String, dynamic> data = await clubAdminServices.editClubDetails(
      widget.club!,
      newclubnameController.text,
      newclubdescriptioncontroller.text,
      newselectedMember,
      currentcreatorroleController.text,
      newselectedCategory!,
    );

    if (data["success"]) {
      Navigator.pop(context);
    } else {
      showCustomFlushbar(data["message"], Colors.red, Icons.cancel);
    }
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    clubDetails = clubAdminServices.getClubById(widget.club!);
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
        future: clubDetails,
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
            Club? club = snapshot.data;
            newclubdescriptioncontroller.text = club!.description!;
            newclubnameController.text = club!.clubname!;
            newselectedCategory = club!.category!;
            List<User> members = [];
            for (int i = 0; i < club!.members!.length; i++) {
              members.add(club!.members![i].user);
            }
            print(members);
            return SizedBox(
              width: double.infinity,
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    SizedBox(
                      height: 14,
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(left: 27.0),
                          child: Text(
                            "Enter Club Name :",
                            style: GoogleFonts.signikaNegative(
                              fontSize: 28,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ),
                        Input(
                          hintText: "Club Name",
                          controller: newclubnameController,
                          borderRadius: 8,
                        ),
                        Padding(
                          padding: const EdgeInsets.only(left: 27.0, top: 10),
                          child: Text(
                            "Enter Description:",
                            style: GoogleFonts.signikaNegative(
                              fontSize: 28,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 25.0)
                              .copyWith(top: 7),
                          child: TextField(
                            controller: newclubdescriptioncontroller,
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
                            "Change Creator:",
                            style: GoogleFonts.signikaNegative(
                              fontSize: 28,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(
                              left: 27.0, right: 27, top: 5),
                          child: DropdownComponent<User>(
                            type: members.length == 0
                                ? "(No Members)"
                                : "New Creator",
                            selected: newselectedMember,
                            options: members,
                            getLabel: (user) => user!.username,
                            onSelect: (User? newmember) {
                              setState(
                                () {
                                  newselectedMember = newmember;
                                },
                              );
                            },
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(left: 27.0),
                          child: Text(
                            "Enter Your Role :",
                            style: GoogleFonts.signikaNegative(
                              fontSize: 28,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ),
                        Input(
                          hintText: "Your Future Role",
                          controller: currentcreatorroleController,
                          borderRadius: 8,
                        ),
                        Padding(
                          padding: const EdgeInsets.only(left: 27.0, top: 10),
                          child: Text(
                            "Change Category:",
                            style: GoogleFonts.signikaNegative(
                              fontSize: 28,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(
                              left: 27.0, right: 27, top: 5),
                          child: DropdownComponent(
                            type: "Category",
                            selected: newselectedCategory,
                            options: categories,
                            onSelect: (String? newCategory) {
                              setState(
                                () {
                                  newselectedCategory = newCategory;
                                },
                              );
                            },
                          ),
                        ),
                        Center(
                          child: CustomButton(
                            color: Theme.of(context).colorScheme.primary,
                            buttontext: "Edit Changes",
                            fontsize: 20,
                            onTap: () {
                              editDetails();
                            },
                          ),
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
          } else {
            return Center(
              child: Text("Unknown Error"),
            );
          }
        });
  }
}
