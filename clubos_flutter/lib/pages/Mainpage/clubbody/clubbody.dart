import 'package:clubos_flutter/components/button.dart';
import 'package:clubos_flutter/pages/ClubAdmin/club-admin-page.dart';
import 'package:clubos_flutter/pages/CreateClub/createclub.dart';
import 'package:clubos_flutter/pages/Mainpage/clubbody/services.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:action_slider/action_slider.dart';
import '../../../components/ClubCard.dart';
import '../../../models/club-model.dart';

class ClubBody extends StatefulWidget {
  ClubBody({super.key});

  @override
  State<ClubBody> createState() => _ClubBodyState();
}

class _ClubBodyState extends State<ClubBody> {
  ClubBodyServices clubBodyServices = ClubBodyServices();

  Future<List<Club>> getMyClubs() async {
    return await clubBodyServices.getMyClubs();
  }

  late Future<List<Club>> clubsFuture;

  @override
  void initState() {
    super.initState();
    clubsFuture = getMyClubs();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Theme.of(context).colorScheme.surface,
        appBar: AppBar(
          backgroundColor: const Color.fromARGB(
              255, 214, 210, 239), // <-- Make AppBar transparent
          elevation: 9,
          shadowColor: Colors.black,
          toolbarHeight: 80,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(15),
              bottomRight: Radius.circular(15),
            ),
            side: BorderSide(width: 1.5),
          ),

          title: Padding(
            padding: const EdgeInsets.only(bottom: 8.0),
            child: Text(
              "Your Clubs",
              style: GoogleFonts.signikaNegative(
                fontWeight: FontWeight.w500,
                fontSize: 40,
                color: Colors.black,
              ),
            ),
          ),
          centerTitle: true,
        ),
        body: FutureBuilder(
          future: clubsFuture,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return Center(
                child: CircularProgressIndicator(),
              );
            } else if (snapshot.hasError) {
              return Center(
                child: Text("Error ${snapshot.error}"),
              );
            } else if (snapshot.hasData) {
              List<Club> clubs = snapshot.data!;
              return clubs.length == 0
                  ? SizedBox(
                      width: double.infinity,
                      child: Column(
                        children: [
                          SizedBox(
                            height: MediaQuery.of(context).size.height * 0.64,
                            child: Center(
                              child: Text(
                                "You have no Clubs",
                                style: TextStyle(
                                  fontSize: 22,
                                  fontWeight: FontWeight.w500,
                                  color: Colors.grey[700],
                                ),
                              ),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(25.0),
                            child: ActionSlider.standard(
                              reverseSlideAnimationDuration:
                                  Duration(seconds: 2),
                              rolling: true,
                              icon: Icon(
                                Icons.arrow_right_alt_rounded,
                                color: Colors.black,
                              ),
                              toggleColor:
                                  const Color.fromARGB(255, 255, 255, 255),
                              backgroundColor:
                                  const Color.fromARGB(255, 53, 52, 52),
                              child: Text(
                                "Swipe to Create",
                                style: TextStyle(
                                  color: Colors.white,
                                ),
                              ),
                              action: (controller) {
                                print("SCrolled");
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => ClubCreatePage(),
                                  ),
                                ).then((_) {
                                  setState(() {
                                    clubsFuture =
                                        getMyClubs(); // refreshes the list after coming back
                                  });
                                });
                              },
                            ),
                          )
                        ],
                      ),
                    )
                  : SingleChildScrollView(
                      child: Column(
                        children: [
                          SizedBox(
                            height: 5,
                          ),
                          // Text(
                          //   "YClubs",
                          //   style: TextStyle(
                          //     fontWeight: FontWeight.w600,
                          //     fontSize: 28,
                          //   ),
                          // ),
                          SizedBox(height: 15),
                          ...clubs.map(
                            (club) => Clubcard(
                              club: club,
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) {
                                      return ClubAdmin(
                                        club: club,
                                      );
                                    },
                                  ),
                                ).then((_) {
                                  setState(() {
                                    clubsFuture = getMyClubs();
                                  });
                                });
                              },
                            ),
                          ),
                          //   CustomButton(
                          //     buttontext: "Create",
                          //     color: Theme.of(context).colorScheme.primary,
                          //     onTap: () {
                          //       Navigator.push(
                          //         context,
                          //         MaterialPageRoute(
                          //           builder: (context) => ClubCreatePage(),
                          //         ),
                          //       ).then((_) {
                          //         setState(() {
                          //           clubsFuture =
                          //               getMyClubs(); // refreshes the list after coming back
                          //         });
                          //       });
                          //     },
                          //   ),
                          Padding(
                            padding: const EdgeInsets.all(25.0),
                            child: ActionSlider.standard(
                              reverseSlideAnimationDuration:
                                  Duration(seconds: 2),
                              rolling: true,
                              icon: Icon(
                                Icons.arrow_right_alt_rounded,
                                color: Colors.black,
                              ),
                              toggleColor:
                                  const Color.fromARGB(255, 255, 255, 255),
                              backgroundColor:
                                  const Color.fromARGB(255, 53, 52, 52),
                              child: Text(
                                "Swipe to Create",
                                style: TextStyle(
                                  color: Colors.white,
                                ),
                              ),
                              action: (controller) {
                                print("SCrolled");
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => ClubCreatePage(),
                                  ),
                                ).then((_) {
                                  setState(() {
                                    clubsFuture =
                                        getMyClubs(); // refreshes the list after coming back
                                  });
                                });
                              },
                            ),
                          )
                        ],
                      ),
                    );
            } else {
              return Center(
                child: Text("Failed to Fetch"),
              );
            }
          },
        ));
  }
}
