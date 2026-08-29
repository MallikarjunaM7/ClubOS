import 'package:clubos_flutter/components/button.dart';
import 'package:clubos_flutter/components/customflushbar.dart';
import 'package:clubos_flutter/components/member-delete-card.dart';
import 'package:clubos_flutter/models/club-model.dart';
import 'package:clubos_flutter/models/user-model.dart';
import 'package:clubos_flutter/pages/AddMember/add-member-page.dart';
import 'package:clubos_flutter/pages/ClubAdmin/add-event-page.dart';
import 'package:clubos_flutter/pages/ClubAdmin/admin-members-body.dart';
import 'package:clubos_flutter/pages/ClubAdmin/admin-overview-body.dart';
import 'package:clubos_flutter/pages/ClubAdmin/services.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ClubAdmin extends StatefulWidget {
  Club club;
  ClubAdmin({super.key, required this.club});

  @override
  State<ClubAdmin> createState() => _ClubAdminState();
}

class _ClubAdminState extends State<ClubAdmin> {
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

    return DefaultTabController(
      length: 3,
      child: Scaffold(
          backgroundColor: Theme.of(context).colorScheme.surface,
          appBar: AppBar(
            bottom: TabBar(
              labelColor: Theme.of(context).colorScheme.secondary,
              unselectedLabelColor: Colors.grey,
              tabs: const [
                Column(
                  children: [
                    Icon(Icons.account_balance),
                    SizedBox(
                      height: 5,
                    ),
                    Text("Overview"),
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
                    Text("Members"),
                    SizedBox(
                      height: 4,
                    ),
                  ],
                ),
                Column(
                  children: [
                    Icon(Icons.event),
                    SizedBox(
                      height: 5,
                    ),
                    Text("Event"),
                    SizedBox(
                      height: 4,
                    ),
                  ],
                ),
              ],
            ),
            toolbarHeight: 70,
            leading: Transform.translate(
              offset: Offset(12, -1),
              child: IconButton(
                icon: Icon(Icons.arrow_back, color: Colors.white),
                onPressed: () => Navigator.pop(context),
              ),
            ),
            backgroundColor: Theme.of(context)
                .colorScheme
                .primary, // <-- Make AppBar transparent
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(10),
                bottomRight: Radius.circular(10),
              ),
              side: BorderSide(color: Colors.black, width: 1.5),
            ),
            title: Padding(
              padding: const EdgeInsets.only(top: 8, left: 8, bottom: 10),
              child: Text(
                "${widget.club!.clubname}",
                style: GoogleFonts.signikaNegative(
                  fontWeight: FontWeight.w500,
                  fontSize: 30,
                  color: Theme.of(context).colorScheme.secondary,
                ),
              ),
            ),
            centerTitle: true,
          ),
          body: TabBarView(children: [
            AdminOverviewBody(club: widget.club),
            AdminMemberBody(club: widget.club),
            AddEventPage(club: widget.club),
            // AdminMembersBody(),
          ])),
    );
  }
}
