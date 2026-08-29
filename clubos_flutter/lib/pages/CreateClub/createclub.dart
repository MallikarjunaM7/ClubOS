import 'package:action_slider/action_slider.dart';
import 'package:clubos_flutter/components/button.dart';
import 'package:clubos_flutter/components/customflushbar.dart';
import 'package:clubos_flutter/components/dropdown.dart';
import 'package:clubos_flutter/components/input.dart';
import 'package:clubos_flutter/models/user-model.dart';
import 'package:clubos_flutter/pages/CreateClub/services.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:confetti/confetti.dart';

class ClubCreatePage extends StatefulWidget {
  const ClubCreatePage({super.key});

  @override
  State<ClubCreatePage> createState() => _ClubCreatePageState();
}

class _ClubCreatePageState extends State<ClubCreatePage> {
  late ConfettiController _controller;
  String? selectedCategory;

  List<String> categories = [
    'Adventure',
    'Acting',
    'Dance',
    'Technical',
  ];

  ClubCreateServices clubCreateServices = ClubCreateServices();

  TextEditingController clubnameController = TextEditingController();
  TextEditingController descriptionController = TextEditingController();

  Future<User?> getUser() async {
    return await clubCreateServices.getCreateUserDetails();
  }

  void onSubmit(User user) async {
    final res = await clubCreateServices.createClub(
      clubnameController.text,
      descriptionController.text,
      selectedCategory!,
      user.id!,
    );

    showCustomFlushbar(
        "Club Created Successfully", Colors.green, Icons.check_circle_rounded);
    setState(() {
      selectedCategory = null;
      clubnameController.text = '';
      descriptionController.text = "";
    });
  }

  @override
  void initState() {
    // TODO: implement initState

    _controller = ConfettiController(duration: Duration(seconds: 2));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      backgroundColor: Theme.of(context).colorScheme.surface,
      appBar: AppBar(
        leading: Transform.translate(
          offset: Offset(20, -6),
          child: IconButton(
            icon: Icon(Icons.arrow_back, color: Colors.white),
            onPressed: () => Navigator.pop(context),
          ),
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
            bottomLeft: Radius.circular(10),
            bottomRight: Radius.circular(10),
          ),
          side: BorderSide(width: 1.5),
        ),
        iconTheme: IconThemeData(color: Colors.white),
        backgroundColor: Theme.of(context)
            .colorScheme
            .primary, // <-- Make AppBar transparent
        elevation: 0,
        toolbarHeight: 70,

        title: Padding(
          padding: const EdgeInsets.only(bottom: 8.0),
          child: Text(
            "Create Club",
            style: GoogleFonts.signikaNegative(
              fontWeight: FontWeight.w500,
              fontSize: 34,
              color: Theme.of(context).colorScheme.secondary,
            ),
          ),
        ),
        centerTitle: true,
      ),
      body: FutureBuilder(
        future: getUser(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return CircularProgressIndicator();
          } else if (snapshot.hasError) {
            return Center(
              child: Text("${snapshot.error}"),
            );
          } else if (snapshot.hasData) {
            final user = snapshot.data;
            print(user!.usn);
            return SizedBox(
              width: double.infinity,
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    SizedBox(
                      height: 120,
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(left: 27.0),
                          child: Text(
                            "Enter Club Name :",
                            style: GoogleFonts.signikaNegative(
                              fontSize: 28,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ),
                        Input(
                          hintText: "Club Name",
                          controller: clubnameController,
                          borderRadius: 8,
                        ),
                        Padding(
                          padding: const EdgeInsets.only(left: 27.0, top: 10),
                          child: Text(
                            "Enter Description:",
                            style: GoogleFonts.signikaNegative(
                              fontSize: 28,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 25.0)
                              .copyWith(top: 7),
                          child: TextField(
                            controller: descriptionController,
                            maxLines: 5,
                            decoration: InputDecoration(
                              hintText: "This is showed in description section",
                              hintStyle: TextStyle(color: Colors.grey),
                              enabledBorder: OutlineInputBorder(
                                borderRadius:
                                    BorderRadius.all(Radius.circular(15)),
                                borderSide: BorderSide(
                                  color: Colors.black,
                                  width: 1,
                                ),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius:
                                    BorderRadius.all(Radius.circular(15)),
                                borderSide: BorderSide(
                                  color: Colors.black,
                                  width: 1,
                                ),
                              ),
                              filled: true,
                              fillColor: Colors.white,
                              border: OutlineInputBorder(
                                borderSide: BorderSide(width: 0.88),
                              ),
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(left: 27.0, top: 10),
                          child: Text(
                            "Select Category:",
                            style: GoogleFonts.signikaNegative(
                              fontSize: 28,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(
                              left: 27.0, right: 27, top: 5),
                          child: DropdownComponent(
                            type: "Category",
                            selected: selectedCategory,
                            options: categories,
                            onSelect: (String? newCategory) {
                              setState(
                                () {
                                  selectedCategory = newCategory;
                                },
                              );
                            },
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(left: 27.0, top: 15),
                          child: Text(
                            "Creator name :",
                            style: GoogleFonts.signikaNegative(
                              fontSize: 28,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ),
                        Input(
                            prefilled: true,
                            prefillValue: user!.username,
                            borderRadius: 8
                            // hintText: "Club Name",
                            ),
                        Padding(
                          padding: const EdgeInsets.only(left: 27.0, top: 15),
                          child: Text(
                            "Creator USN :",
                            style: GoogleFonts.signikaNegative(
                              fontSize: 28,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ),
                        Input(
                            prefilled: true,
                            prefillValue: user.usn,
                            borderRadius: 8
                            // hintText: "Club Name",
                            ),
                        Padding(
                          padding: const EdgeInsets.only(left: 27.0, top: 15),
                          child: Text(
                            "Creator email :",
                            style: GoogleFonts.signikaNegative(
                              fontSize: 28,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ),
                        Input(
                            prefilled: true,
                            prefillValue: user.email,
                            hintText: "Club Name",
                            borderRadius: 8),
                        // Center(
                        //   child: CustomButton(
                        //     color: Theme.of(context).colorScheme.primary,
                        //     buttontext: "Create",
                        //     onTap: () {
                        //       onSubmit(user);
                        //     },
                        //   ),
                        // ),
                        Padding(
                          padding: const EdgeInsets.all(25.0),
                          child: ActionSlider.standard(
                            reverseSlideAnimationDuration: Duration(seconds: 2),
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
                              onSubmit(user);
                            },
                          ),
                        ),
                        SizedBox(
                          height: 20,
                        )
                      ],
                    )
                  ],
                ),
              ),
            );
          } else {
            return Text("No Data");
          }
        },
      ),
    );
  }
}
