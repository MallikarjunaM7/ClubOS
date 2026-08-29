import 'package:clubos_flutter/components/button.dart';
import 'package:clubos_flutter/components/customflushbar.dart';
import 'package:clubos_flutter/components/member-delete-card.dart';
import 'package:clubos_flutter/models/club-model.dart';
import 'package:clubos_flutter/models/user-model.dart';
import 'package:clubos_flutter/pages/AddMember/add-member-page.dart';
import 'package:clubos_flutter/pages/ClubAdmin/services.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AdminMemberBody extends StatefulWidget {
  Club club;
  AdminMemberBody({super.key, required this.club});

  @override
  State<AdminMemberBody> createState() => _AdminMemberBodyState();
}

class _AdminMemberBodyState extends State<AdminMemberBody> {
  ClubAdminServices clubAdminServices = ClubAdminServices();

  Future<Club?>? getClubById;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    getClubById = clubAdminServices.getClubById(widget.club);
  }

  @override
  Widget build(BuildContext context) {
    void removeMember(User member, Club club) async {
      Map<String, dynamic> response =
          await clubAdminServices.removeMember(member, club);

      if (response["success"]) {
        setState(() {
          getClubById = clubAdminServices.getClubById(club);
        });
      } else {
        showCustomFlushbar(response["message"], Colors.red, Icons.cancel);
      }
    }

    return FutureBuilder(
      future: getClubById,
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
          return SingleChildScrollView(
            child: Column(
              children: [
                SizedBox(
                  height: 20,
                ),
                club!.members!.isEmpty
                    ? Column(
                        children: [
                          Center(
                            child: Text(
                              "No Members",
                              style: GoogleFonts.bebasNeue(
                                fontSize: 34,
                              ),
                            ),
                          ),
                          CustomButton(
                            buttontext: "Add Member",
                            color: Color(0xFF3c6e71),
                            fontsize: 18,
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) =>
                                      AddMemberPage(club: club),
                                ),
                              ).then((_) {
                                setState(() {
                                  getClubById =
                                      clubAdminServices.getClubById(club);
                                });
                              });
                            },
                          )
                        ],
                      )
                    : Column(
                        children: [
                          ListView.builder(
                            shrinkWrap: true,
                            itemCount: club!.members?.length ?? 0,
                            itemBuilder: (context, index) {
                              return Container(
                                margin: EdgeInsets.only(
                                  left: 35,
                                  right: 35,
                                  top: 10,
                                  bottom: 15,
                                ),
                                height: 100,
                                decoration: BoxDecoration(
                                    color:
                                        Theme.of(context).colorScheme.primary,
                                    borderRadius:
                                        BorderRadius.all(Radius.circular(25))),
                                child: SizedBox(
                                  width: double.infinity,
                                  child: Padding(
                                    padding: const EdgeInsets.only(
                                        left: 15.0, top: 15),
                                    child: MemberDeleteCard(
                                      club: club,
                                      index: index,
                                      onTap: () {
                                        removeMember(
                                          club!.members![index].user,
                                          club,
                                        );
                                      },
                                    ),
                                  ),
                                ),
                              );
                            },
                          ),
                          CustomButton(
                            buttontext: "Add Member",
                            color: Color(0xFF3c6e71),
                            fontsize: 18,
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) =>
                                      AddMemberPage(club: club),
                                ),
                              ).then((_) {
                                setState(() {
                                  getClubById =
                                      clubAdminServices.getClubById(club);
                                });
                              });
                            },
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
    );
  }
}
