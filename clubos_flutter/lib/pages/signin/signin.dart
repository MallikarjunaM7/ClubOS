import 'package:clubos_flutter/components/Background.dart';
import 'package:clubos_flutter/components/button.dart';
import 'package:clubos_flutter/components/customflushbar.dart';
import 'package:clubos_flutter/components/input.dart';
import 'package:clubos_flutter/components/circleavatar.dart';
import 'package:clubos_flutter/models/user-model.dart';
import 'package:clubos_flutter/pages/Mainpage/mainpage.dart';
import 'package:clubos_flutter/pages/SignUp/signup.dart';
import 'package:clubos_flutter/pages/signin/services.dart';
import 'package:clubos_flutter/preferences/user-preference.dart';
import 'package:clubos_flutter/utils/socket.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:another_flushbar/flushbar.dart';
import 'package:socket_io_client/socket_io_client.dart' as IO;

class SignInPage extends StatelessWidget {
  SignInPage({super.key});
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    SignInServices signInServices = SignInServices();

    void signInButton() async {
      if (emailController.text.isEmpty || passwordController.text.isEmpty) {
        showCustomFlushbar(
          "Please enter all details !",
          Colors.red,
          Icons.cancel,
        );
      } else {
        Map<String, dynamic> data = await signInServices.login(
          emailController.text,
          passwordController.text,
        );

        if (data["success"]) {
          print(data["user"]);
          User? user = User.fromJSON(data["user"]);
          await saveUserLocally(user);
          initSocket(user.username!);

          Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(builder: (context) => MainPage()),
              (route) => false);
        } else {
          showCustomFlushbar(data["message"], Colors.red, Icons.cancel);
        }
      }
    }

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Color(0xFF8dc1de), // <-- Make AppBar transparent
        elevation: 0,

        toolbarHeight: 70,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
            bottomLeft: Radius.circular(200),
            bottomRight: Radius.circular(200),
          ),
          side: BorderSide(width: 2.5),
        ),

        title: Padding(
          padding: const EdgeInsets.only(bottom: 8.0),
          child: Text(
            "CLUB OS",
            style: GoogleFonts.fjallaOne(
              fontWeight: FontWeight.bold,
              fontSize: 40,
              color: const Color(0xFF095495),
            ),
          ),
        ),
        centerTitle: true,
      ),
      body: Stack(
        children: [
          Background(
            background: "assets/BackgroundBluesvg.svg",
          ),
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(height: 150),
                Circleavatar(
                  image: "assets/man (1).png",
                  height: 100,
                ),
                SizedBox(height: 20),
                Text(
                  'Login too Account',
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 15),
                Input(
                  hintText: 'Email',
                  controller: emailController,
                ),
                Input(
                  hintText: 'Password',
                  controller: passwordController,
                ),
                CustomButton(
                  color: Color(0xFF095495),
                  buttontext: "Sign In",
                  onTap: signInButton,
                ),
                SizedBox(height: 20),
                Text(
                  "Dont have an Account ?",
                  style: TextStyle(fontSize: 17),
                ),
                GestureDetector(
                  onTap: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => SignUpPage(),
                      ),
                    );
                  },
                  child: Text(
                    "Sign up Here",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      decoration: TextDecoration.underline,
                      fontSize: 20,
                    ),
                  ),
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}
