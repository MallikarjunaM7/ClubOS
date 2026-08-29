import 'package:clubos_flutter/components/button.dart';
import 'package:clubos_flutter/components/customflushbar.dart';
import 'package:clubos_flutter/components/input.dart';
import 'package:clubos_flutter/models/club-model.dart';
import 'package:clubos_flutter/models/user-model.dart';
import 'package:clubos_flutter/pages/AddMember/services.dart';
import 'package:clubos_flutter/preferences/user-preference.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:socket_io_client/socket_io_client.dart' as IO;

class AddMemberPage extends StatefulWidget {
  Club club;
  AddMemberPage({super.key, required this.club});

  @override
  State<AddMemberPage> createState() => _AddMemberPageState();
}

class _AddMemberPageState extends State<AddMemberPage> {
  TextEditingController searchController = TextEditingController();
  TextEditingController roleController = TextEditingController();

  AddMemberServices addMemberServices = AddMemberServices();

  User? userFound;
  bool searched = false;

  void onSearch() async {
    IO.Socket socket = IO.io("http://10.174.41.243:5000", <String, dynamic>{
      'transports': ['websocket'],
      'autoConnect': true,
    });
    print("1");
    socket.connect();

    socket.on('welcome', (message) => {print(message)});
    userFound = await addMemberServices.searchUser(searchController.text);
    setState(() {
      searched = true;
    });
  }

  void addMember() async {
    Map<String, dynamic> response = await addMemberServices.addMember(
        userFound!, widget.club, roleController.text);

    if (response["success"]) {
      Navigator.pop(context);
    } else {
      showCustomFlushbar(response["message"], Colors.red, Icons.cancel);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      appBar: AppBar(
        backgroundColor: Color(0xFF3c6e71), // <-- Make AppBar transparent
        elevation: 0,

        leading: Transform.translate(
          offset: Offset(30, -8),
          child: IconButton(
            icon: Icon(Icons.arrow_back, color: Colors.white),
            onPressed: () => Navigator.pop(context),
          ),
        ),
        iconTheme: IconThemeData(color: Colors.white),

        toolbarHeight: 70,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
            bottomLeft: Radius.circular(10),
            bottomRight: Radius.circular(10),
          ),
          side: BorderSide(width: 2.5),
        ),

        title: Padding(
          padding: const EdgeInsets.only(bottom: 8.0),
          child: Text(
            "Add Member",
            style: GoogleFonts.signikaNegative(
              fontWeight: FontWeight.w500,
              fontSize: 28,
              color: const Color.fromARGB(233, 246, 244, 244),
            ),
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(
              height: 20,
            ),
            Input(
              hintText: "Search for Member",
              controller: searchController,
              borderRadius: 10,
            ),
            CustomButton(
              buttontext: "Search",
              color: Color(0xFF3c6e71),
              onTap: onSearch,
            ),
            userFound != null
                ? Container(
                    margin: EdgeInsets.all(20),
                    height: 460,
                    decoration: BoxDecoration(
                      border: Border.all(width: 1.5),
                      color: const Color(0xFF3c6e71),
                      borderRadius: BorderRadius.all(
                        Radius.circular(25),
                      ),
                    ),
                    child: SizedBox(
                      width: double.infinity,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(
                            height: 20,
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Container(
                                decoration: BoxDecoration(
                                  border: Border.all(width: 1.5),
                                  shape: BoxShape.circle,
                                ),
                                child: CircleAvatar(
                                  radius: 50,
                                  backgroundImage:
                                      NetworkImage(userFound!.imageUrl!),
                                ),
                              ),
                            ],
                          ),
                          Padding(
                            padding: const EdgeInsets.only(left: 18.0, top: 18),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "${userFound!.username}",
                                  style: TextStyle(
                                    color: const Color.fromARGB(
                                        233, 246, 244, 244),
                                    fontSize: 22,
                                  ),
                                ),
                                SizedBox(
                                  height: 5,
                                ),
                                Text(
                                  "${userFound!.email}",
                                  style: TextStyle(
                                    color: const Color.fromARGB(
                                        233, 246, 244, 244),
                                    fontSize: 18,
                                  ),
                                ),
                                SizedBox(
                                  height: 5,
                                ),
                                Text(
                                  "${userFound!.year}",
                                  style: TextStyle(
                                    color: const Color.fromARGB(
                                        233, 246, 244, 244),
                                    fontSize: 18,
                                  ),
                                ),
                                SizedBox(
                                  height: 5,
                                ),
                                Text(
                                  "${userFound!.usn}",
                                  style: TextStyle(
                                    color: const Color.fromARGB(
                                        233, 246, 244, 244),
                                    fontSize: 18,
                                  ),
                                ),
                                SizedBox(
                                  height: 5,
                                ),
                                Text(
                                  "${userFound!.department}",
                                  style: TextStyle(
                                    color: const Color.fromARGB(
                                        233, 246, 244, 244),
                                    fontSize: 18,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          SizedBox(
                            height: 10,
                          ),
                          Input(
                            hintText: "Enter Role",
                            controller: roleController,
                            borderRadius: 10,
                            hintColor: Colors.grey[700],
                            fillColor: Theme.of(context).colorScheme.surface,
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              CustomButton(
                                buttontext: "Add to Club",
                                color: Theme.of(context).colorScheme.surface,
                                textColor: Colors.black,
                                fontsize: 17,
                                height: 72,
                                onTap: addMember,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  )
                : Padding(
                    padding: const EdgeInsets.only(bottom: 178.0),
                    child: SizedBox(
                      height: 400,
                      child: Center(
                        child: !searched
                            ? Text(
                                "Search by Username / Email",
                                style: TextStyle(
                                  fontSize: 22,
                                  fontWeight: FontWeight.w500,
                                  color: Colors.grey[700],
                                ),
                              )
                            : Text(
                                "User Not Found",
                                style: TextStyle(
                                  fontSize: 22,
                                  fontWeight: FontWeight.w500,
                                  color: Colors.grey[700],
                                ),
                              ),
                      ),
                    ),
                  ),
          ],
        ),
      ),
    );
  }
}
