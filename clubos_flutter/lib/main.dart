import 'package:clubos_flutter/models/user-model.dart';
import 'package:clubos_flutter/pages/BasicDetalis/basicdetail.dart';
import 'package:clubos_flutter/pages/SignUp/signup.dart';
import 'package:clubos_flutter/pages/otp/otp.dart';
import 'package:clubos_flutter/preferences/user-preference.dart';
import 'package:clubos_flutter/utils/socket.dart';
import 'package:dart_jsonwebtoken/dart_jsonwebtoken.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import './components/input.dart';
import 'package:google_fonts/google_fonts.dart';
import 'pages/Mainpage/mainpage.dart';
import 'package:socket_io_client/socket_io_client.dart' as IO;

final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  User? user = await getUserLocally();
  bool isLogged = false;

  if (user != null && user.token != null) {
    try {
      final jwt = JWT.verify(user.token!, SecretKey('MALLIKARJUNA'));
      // token is valid
      initSocket(user!.username!);
      isLogged = true;
    } catch (e) {
      // token expired or invalid
      print('Invalid token: $e');
    }
  }

  runApp(MyApp(isLogged, user));
}

class MyApp extends StatelessWidget {
  final bool isLogged;
  final User? user;

  const MyApp(this.isLogged, this.user, {super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      navigatorKey: navigatorKey,
      theme: ThemeData(
          textTheme: GoogleFonts.poppinsTextTheme(),
          colorScheme: ColorScheme(
            brightness: Brightness.dark,
            // primary: Color.fromARGB(255, 58, 106, 109), // for buttons, accents
            primary: Color.fromARGB(255, 58, 106, 109),
            onPrimary: Colors.white, // text on primary
            // surface: Color(0xFFd9d9d9), // for cards, containers
            surface: Colors.white,
            onSurface: Colors.black,
            // secondary: Color(0xFFfefae0),
            secondary: Color(0xFFFFFFFF),
            onSecondary: Colors.white,
            error: Colors.red,
            onError: Colors.white,
          )),
      debugShowCheckedModeBanner: false,
      home: isLogged ? MainPage() : SignUpPage(),
    );
  }
}

// import 'package:clubos_flutter/homepage.dart';
// import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';
// // import 'home_page.dart';

// void main() {
//   runApp(const ClubOSApp());
// }

// class ClubOSApp extends StatelessWidget {
//   const ClubOSApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'Club OS',
//       debugShowCheckedModeBanner: false,
//       theme: ThemeData(
//         primarySwatch: Colors.deepPurple,
//         textTheme: GoogleFonts.poppinsTextTheme(),
//         visualDensity: VisualDensity.adaptivePlatformDensity,
//       ),
//       home: const HomePage(),
//     );
//   }
// }
