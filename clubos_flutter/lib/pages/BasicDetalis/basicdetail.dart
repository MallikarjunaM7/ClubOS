import 'package:clubos_flutter/components/button.dart';
import 'package:clubos_flutter/components/customflushbar.dart';
import 'package:clubos_flutter/components/dropdown.dart';
import 'package:clubos_flutter/components/input.dart';
import 'package:clubos_flutter/models/user-model.dart';
import 'package:clubos_flutter/pages/BasicDetalis/services.dart';
import 'package:clubos_flutter/pages/Mainpage/mainpage.dart';
import 'package:clubos_flutter/preferences/user-preference.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'dart:io';
import 'package:image_picker/image_picker.dart';

class BasicDetailsPage extends StatefulWidget {
  String? email;
  BasicDetailsPage(String this.email, {super.key});

  @override
  State<BasicDetailsPage> createState() => _BasicDetailsPageState();
}

class _BasicDetailsPageState extends State<BasicDetailsPage> {
  File? pickedImage;
  Future<void> pickImageFile() async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.image,
    );

    if (result != null && result.files.single.path != null) {
      setState(() {
        pickedImage = File(result.files.single.path!);
      });
    }
  }

  String? selectedDepartment;

  List<String> departments = [
    'Computer Science and Engineering',
    'Electronic and Communication',
    'Mechanical Engineering',
    'Civil Engineering',
  ];

  String? selectedYear;

  List<String> years = [
    'First year',
    'Second year',
    'Third year',
    'Fourth year',
  ];

  String? selectedGender;

  List<String> genders = [
    'Male',
    'Female',
    'Preffer not to say',
  ];

  TextEditingController usnController = TextEditingController();
  TextEditingController phoneController = TextEditingController();

  BasicDetailsServices basicDetailsServices = BasicDetailsServices();

  void onTap() async {
    final details = {
      "department": selectedDepartment,
      "year": selectedYear,
      "usn": usnController.text,
      "phone": phoneController.text,
      "gender": selectedGender,
      "email": widget.email,
      "image": pickedImage
    };

    Map<String, dynamic> res =
        await basicDetailsServices.updateDetails(details);
    if (res["success"]) {
      // showCustomFlushbar(
      //   context,
      //   res["message"],
      //   Colors.green,
      //   Icons.check_rounded,
      // );

      User? user = User.fromJSON(res["user"]);

      saveUserLocally(user);

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => MainPage(),
        ),
      );
    } else {
      showCustomFlushbar(res["message"], Colors.red, Icons.cancel);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFEEEEEE),
      appBar: AppBar(
        backgroundColor: Color(0xFF780C28), // <-- Make AppBar transparent
        elevation: 0,

        toolbarHeight: 65,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
            bottomLeft: Radius.circular(90),
            bottomRight: Radius.circular(90),
          ),
          side: BorderSide(width: 2.5),
        ),

        title: Padding(
          padding: const EdgeInsets.only(bottom: 8.0),
          child: Text(
            "WELCOME",
            style: GoogleFonts.amaranth(
              fontWeight: FontWeight.w500,
              fontSize: 30,
              color: const Color.fromARGB(255, 255, 255, 255),
            ),
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Column(
          // mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(
              height: 10,
            ),
            GestureDetector(
              onTap: () {},
              child: Image.asset(
                "assets/Consent-pana.png",
                height: 350,
              ),
            ),
            SizedBox(
              height: 4,
            ),
            Divider(
              color: const Color.fromARGB(255, 34, 33, 33),
              thickness: 0.8,
            ),
            SizedBox(
              height: 4,
            ),
            Text(
              "Fill Your Details",
              style: GoogleFonts.newsCycle(
                fontWeight: FontWeight.w700,
                fontSize: 30,
              ),
            ),
            SizedBox(
              height: 18,
            ),
            if (pickedImage != null)
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: CircleAvatar(
                  radius: 60,
                  backgroundImage: FileImage(pickedImage!),
                ),
              ),
            DropdownComponent(
              type: "Department",
              selected: selectedDepartment,
              options: departments,
              onSelect: (String? dept) {
                setState(() {
                  selectedDepartment = dept;
                });
              },
            ),
            SizedBox(
              height: 10,
            ),
            DropdownComponent(
              type: "Year",
              options: years,
              selected: selectedYear,
              onSelect: (String? year) {
                setState(() {
                  selectedYear = year;
                });
              },
            ),
            SizedBox(height: 6),
            Input(
              hintText: "Enter Your USN",
              borderRadius: 6,
              controller: usnController,
            ),
            SizedBox(height: 0),
            Input(
              hintText: "Enter Your Contact Number",
              borderRadius: 6,
              controller: phoneController,
              areNumbers: true,
            ),
            SizedBox(
              height: 4,
            ),
            DropdownComponent(
              type: "Gender",
              selected: selectedGender,
              options: genders,
              onSelect: (String? gender) {
                setState(() {
                  selectedGender = gender;
                });
              },
            ),
            SizedBox(
              height: 0,
            ),
            CustomButton(
              buttontext: "Pick Image",
              onTap: pickImageFile,
              color: Colors.red,
            ),
            CustomButton(
              color: Color(0xFF780C28),
              buttontext: "Add Details",
              onTap: onTap,
            ),
            SizedBox(
              height: 20,
            ),
          ],
        ),
      ),
    );
  }
}
