import 'package:clubos_flutter/components/button.dart';
import 'package:clubos_flutter/components/customflushbar.dart';
import 'package:clubos_flutter/models/user-model.dart';
import 'package:clubos_flutter/pages/BasicDetalis/basicdetail.dart';
import 'package:clubos_flutter/pages/Mainpage/mainpage.dart';
import 'package:clubos_flutter/pages/otp/otpinputbox.dart';
import 'package:clubos_flutter/pages/otp/services.dart';
import 'package:clubos_flutter/preferences/user-preference.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class OTPPage extends StatefulWidget {
  String email;
  OTPPage(this.email, {super.key});

  @override
  State<OTPPage> createState() => _OTPPageState();
}

class _OTPPageState extends State<OTPPage> {
  OTPServices otpServices = OTPServices();

  int remainingTime = 30;
  bool timeOver = false;

  void timer() {
    if (remainingTime > 0) {
      Future.delayed(Duration(seconds: 1), () {
        setState(() {
          remainingTime--;
        });
        timer();
      });
    } else {
      setState(() {
        timeOver = true;
      });
    }
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    timer();
  }

  void resendotp() async {
    print("HII");
    Map<String, dynamic> res =
        await otpServices.resendotp("username", widget.email, "password");
    print("OFF");
    if (res["success"]) {
      showCustomFlushbar(
          "OTP resended Successfully!", Colors.green, Icons.check_rounded);
    }
  }

  void verifyotp() async {
    String otp = "${otp1.text}${otp2.text}${otp3.text}${otp4.text}";

    if (otp.length != 4) {
      showCustomFlushbar(
        "Please Enter all Digits!",
        Colors.red,
        Icons.cancel,
      );
    } else {
      Map<String, dynamic> res = await otpServices.verifyotp(widget.email, otp);
      print("HIIIIIII");
      if (res["success"]) {
        showCustomFlushbar(
          res["message"],
          Colors.green,
          Icons.check_rounded,
        );
        Navigator.pushReplacement(
            context,
            MaterialPageRoute(
                builder: (context) => BasicDetailsPage(widget.email)));
      } else {
        showCustomFlushbar(res["message"], Colors.red, Icons.cancel);
      }
    }
  }

  TextEditingController otp1 = TextEditingController();
  TextEditingController otp2 = TextEditingController();
  TextEditingController otp3 = TextEditingController();
  TextEditingController otp4 = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF5EEDC),
      appBar: AppBar(
        backgroundColor: Color(0xff27548af),
        toolbarHeight: 90,
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(300),
              bottomRight: Radius.circular(300),
            ),
            side: BorderSide(width: 2.5)),
        title: Text(
          "Enter OTP",
          style: TextStyle(
            color: Color(0xFFF5EEDC),
            fontWeight: FontWeight.bold,
            fontSize: 28,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            SvgPicture.asset(
              "assets/Enter OTP-cuate.svg",
              height: 300,
            ),
            SizedBox(
              height: 25,
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.0),
              child: Text(
                "We have sent an email for ${widget.email} Please enter the sent OTP",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            SizedBox(
              height: 20,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                OTPInput(otp1),
                OTPInput(otp2),
                OTPInput(otp3),
                OTPInput(otp4)
              ],
            ),
            SizedBox(
              height: 15,
            ),
            timeOver
                ? GestureDetector(
                    onTap: () {
                      resendotp();
                    },
                    child: Text(
                      "Resend the OTP",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 17,
                        decoration: TextDecoration.underline,
                      ),
                    ),
                  )
                : Column(
                    children: [
                      Text(
                        "Didn't Recieve Code ? ",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      Text(
                        "Resend after: 00:${remainingTime < 10 ? "0$remainingTime" : '$remainingTime'}",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                    ],
                  ),
            CustomButton(
              color: Color(0xff27548af),
              buttontext: "Verify",
              onTap: verifyotp,
            ),
            SizedBox(
              height: 12,
            ),
            Text(
              "🔐 Securely verifying your identity...",
              style: TextStyle(
                fontSize: 17,
                color: Colors.green[800],
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(
              height: 30,
            )
          ],
        ),
      ),
    );
  }
}
