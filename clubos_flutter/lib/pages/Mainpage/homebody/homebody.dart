import 'package:clubos_flutter/models/club-model.dart';
import 'package:clubos_flutter/models/user-model.dart';
import 'package:clubos_flutter/pages/ClubDetails/clubdetailpage.dart';
import 'package:clubos_flutter/pages/Mainpage/homebody/services.dart';
import 'package:clubos_flutter/pages/signin/signin.dart';
import 'package:clubos_flutter/preferences/user-preference.dart';
import 'package:clubos_flutter/utils/socket.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../components/ClubCard.dart';
import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:lottie/lottie.dart';
import 'package:socket_io_client/socket_io_client.dart' as IO;

class HomeBody extends StatefulWidget {
  const HomeBody({super.key});

  @override
  State<HomeBody> createState() => _HomeBodyState();
}

class _HomeBodyState extends State<HomeBody> {
  HomebodyServices homebodyServices = HomebodyServices();
  User? user;

  Future<List<Club>> getAllClubs() async {
    user = await getUserLocally();
    return await homebodyServices.getAllClubs();
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    print("object");

    print("Connect done");
  }

  @override
  Widget build(BuildContext context) {
    final colors = [
      Color(0xFFE3F2FD),
      Color(0xFFC8E6C9),
      Color(0xFFFFF9C4),
      Color(0xFFFFCCBC),
      Color(0xFFD1C4E9),
    ];

    return FutureBuilder<List<Club>>(
      future: getAllClubs(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return Center(
            child: Lottie.asset(
              "assets/loading-carga.json",
              width: 70,
              height: 70,
            ),
          );
        } else if (snapshot.hasError) {
          return Center(child: Text("${snapshot.error}"));
        } else if (!snapshot.hasData || user == null) {
          return Center(child: Text("Something went wrong"));
        }

        List<Club> clubs = snapshot.data!;

        return Scaffold(
          appBar: _appbar(user!),
          backgroundColor: const Color.fromARGB(255, 236, 234, 237),
          body: SingleChildScrollView(
            padding: const EdgeInsets.only(bottom: 40),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 15),
                _welcomeCard(user!),
                // Container(
                //   margin: EdgeInsets.all(30),
                //   decoration: BoxDecoration(
                //     borderRadius: BorderRadius.circular(12),
                //     color: const Color.fromARGB(255, 214, 210, 239),
                //     boxShadow: const [
                //       BoxShadow(
                //         color: Color.fromARGB(255, 170, 165, 165),
                //         blurRadius: 2,
                //         spreadRadius: 1,
                //         offset: Offset(-5, 10),
                //       ),
                //     ],
                //   ),
                //   height: 200,
                //   width: double.infinity,
                //   child: Row(
                //     mainAxisSize: MainAxisSize.min,
                //     children: <Widget>[
                //       const SizedBox(width: 20.0, height: 100.0),
                //       const Text(
                //         'Be',
                //         style: TextStyle(fontSize: 33.0),
                //       ),
                //       const SizedBox(width: 20.0, height: 100.0),
                //       DefaultTextStyle(
                //         style: GoogleFonts.josefinSans(
                //           fontSize: 40.0,
                //         ),
                //         child: AnimatedTextKit(
                //           animatedTexts: [
                //             RotateAnimatedText(
                //               'AWESOME',
                //               textStyle: TextStyle(
                //                 fontSize: 43,
                //                 color: Colors.orange,
                //               ),
                //             ),
                //             RotateAnimatedText(
                //               'OPTIMISTIC',
                //               textStyle: TextStyle(
                //                 fontSize: 43,
                //                 color: Colors.orange,
                //               ),
                //             ),
                //             RotateAnimatedText(
                //               'DIFFERENT',
                //               textStyle: TextStyle(
                //                 fontSize: 43,
                //                 color: Colors.orange,
                //               ),
                //             ),
                //           ],
                //           onTap: () {
                //             print("Tap Event");
                //           },
                //         ),
                //       ),
                //     ],
                //   ),
                // ),
                const SizedBox(height: 25),
                if (clubs.isEmpty)
                  SizedBox(
                    height: 300,
                    child: Center(
                      child: Text(
                        "No College Clubs",
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.w500,
                          color: Colors.grey[700],
                        ),
                      ),
                    ),
                  )
                else
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Text(
                      "Our College Clubs :",
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w500,
                        color: Color.fromARGB(255, 34, 33, 33),
                      ),
                    ),
                  ),
                ...clubs.asMap().entries.map(
                  (entry) {
                    final club = entry.value;
                    final index = entry.key;
                    return Clubcard(
                      color: colors[index % colors.length],
                      club: club,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => ClubDetails(club: club),
                          ),
                        );
                      },
                    );
                  },
                ).toList(),
                const SizedBox(height: 80),
              ],
            ),
          ),
        );
      },
    );
  }

  AppBar _appbar(User user) {
    return AppBar(
      elevation: 15,
      shadowColor: const Color.fromARGB(255, 0, 0, 0),
      toolbarHeight: 75,
      backgroundColor: const Color.fromARGB(255, 229, 215, 242),
      title: Text(
        "Home",
        style: GoogleFonts.sairaSemiCondensed(
          fontSize: 36,
          fontWeight: FontWeight.w600,
        ),
      ),
      centerTitle: true,
      actions: [
        GestureDetector(
          onTap: () async {
            disconnectSocket(user.username!);
            await removeUserLocally();
            Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (context) => SignInPage()),
                (route) => false);
          },
          child: Container(
            decoration: BoxDecoration(
                shape: BoxShape.circle, border: Border.all(width: 1.2)),
            margin: EdgeInsets.only(right: 20, top: 7),
            child: CircleAvatar(
              radius: 21,
              backgroundImage: NetworkImage(user.imageUrl!),
            ),
          ),
        )
      ],
    );
  }

  Widget _welcomeCard(User user) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      height: 250,
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: const Color.fromARGB(255, 214, 210, 239),
        boxShadow: const [
          BoxShadow(
            color: Color.fromARGB(255, 170, 165, 165),
            blurRadius: 2,
            spreadRadius: 1,
            offset: Offset(-5, 10),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Lottie.asset(
            reverse: true,
            "assets/wired-outline-2716-logo-clubhouse-hover-pinch.json",
            width: 70,
            height: 70,
          ),
          const SizedBox(height: 10),
          Padding(
            padding: const EdgeInsets.only(left: 20.0),
            child: AnimatedTextKit(
              totalRepeatCount: 1,
              repeatForever: false,
              animatedTexts: [
                TypewriterAnimatedText(
                  speed: const Duration(milliseconds: 130),
                  "Hello ${user.username}",
                  textStyle: const TextStyle(
                    color: Colors.black,
                    fontSize: 24,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 3),
          const Text(
            "All your college clubs in one place.",
            style: TextStyle(
              color: Colors.black,
              fontSize: 17,
              fontStyle: FontStyle.italic,
            ),
          ),
          Container(
            height: 1,
            width: 300,
            color: Colors.black,
            margin: const EdgeInsets.only(top: 2),
          ),
        ],
      ),
    );
  }
}
