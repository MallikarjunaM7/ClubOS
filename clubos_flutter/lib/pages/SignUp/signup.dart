import 'package:clubos_flutter/components/button.dart';
import 'package:clubos_flutter/components/customflushbar.dart';
import 'package:clubos_flutter/components/input.dart';
import 'package:clubos_flutter/components/Background.dart';
import 'package:clubos_flutter/components/circleavatar.dart';
import 'package:clubos_flutter/pages/SignUp/services.dart';
import 'package:clubos_flutter/pages/otp/otp.dart';
import 'package:clubos_flutter/pages/signin/signin.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';

class SignUpPage extends StatelessWidget {
  SignUpPage({super.key});
  TextEditingController usernameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    void signUpButton() async {
      final username = usernameController.text;
      final email = emailController.text;
      final password = passwordController.text;

      if (username.isEmpty || email.isEmpty || password.isEmpty) {
        showCustomFlushbar(
          "Enter all details !",
          Colors.red,
          Icons.cancel,
        );
      } else if (username.length < 6) {
        showCustomFlushbar(
          "Username must be atlease 6 characacters !",
          Colors.red,
          Icons.cancel,
        );
      } else if (password.length < 8) {
        showCustomFlushbar(
          "Password must be atlease 8 characacters !",
          Colors.red,
          Icons.cancel,
        );
      } else {
        SignUpServices signUpServices = SignUpServices();
        Map<String, dynamic> response = await signUpServices.sendotp(
          username,
          email,
          password,
        );

        if (response["success"] == true) {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => OTPPage(email)),
          );
        } else {
          showCustomFlushbar(
            response["message"],
            Colors.red,
            Icons.cancel,
          );
        }
      }
    }

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(
          255,
          168,
          199,
          169,
        ), // <-- Make AppBar transparent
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
              color: Theme.of(context).colorScheme.primary,
            ),
          ),
        ),
        centerTitle: true,
      ),
      body: Stack(
        children: [
          Background(
            background: "assets/BackgroundGreen.svg",
          ),
          Center(
            child: SingleChildScrollView(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(height: 160),
                  Circleavatar(image: "assets/man.png", height: 90),
                  SizedBox(height: 20),
                  Text(
                    'Create an Account',
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 10),
                  Input(
                    hintText: 'Username',
                    controller: usernameController,
                  ),
                  Input(
                    hintText: 'Email',
                    controller: emailController,
                  ),
                  Input(
                    hintText: 'Password',
                    controller: passwordController,
                  ),
                  CustomButton(
                    color: Theme.of(context).colorScheme.primary,
                    buttontext: "Sign Up",
                    onTap: signUpButton,
                  ),
                  SizedBox(height: 30),
                  Text(
                    "Already have an account ?",
                    style: TextStyle(fontSize: 17),
                  ),
                  GestureDetector(
                    onTap: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (context) => SignInPage()),
                      );
                    },
                    child: Text(
                      "Sign in Here",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        decoration: TextDecoration.underline,
                        fontSize: 18,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
