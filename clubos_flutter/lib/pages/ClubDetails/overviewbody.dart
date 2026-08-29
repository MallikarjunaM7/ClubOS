import 'package:clubos_flutter/models/club-model.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class OverviewBody extends StatelessWidget {
  Club? club;
  OverviewBody({super.key, this.club});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SizedBox(
        width: double.infinity,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(
                height: 20,
              ),
              CircleAvatar(
                radius: 80,
                backgroundImage: AssetImage(
                  "assets/beautiful-watercolor-nature-landscape.jpg",
                ),
              ),
              SizedBox(
                height: 15,
              ),
              Text(
                "${club!.clubname}",
                style: GoogleFonts.bebasNeue(
                  fontSize: 40,
                ),
              ),
              SizedBox(
                height: 5,
              ),
              Divider(),
              SizedBox(
                height: 10,
              ),
              Row(
                children: [
                  Padding(
                    padding: const EdgeInsets.only(left: 30.0),
                    child: Text("About Us",
                        style: GoogleFonts.bebasNeue(
                          fontSize: 34,
                        )),
                  )
                ],
              ),
              Padding(
                padding:
                    const EdgeInsets.all(15.0).copyWith(left: 30, right: 20),
                child: Text(
                  "${club!.description}",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              Divider(),
              SizedBox(
                height: 10,
              ),
              Row(
                children: [
                  Padding(
                    padding: const EdgeInsets.only(left: 30.0),
                    child: Text(
                      "Category : ${club!.category}",
                      style: GoogleFonts.bebasNeue(
                        fontSize: 34,
                      ),
                    ),
                  )
                ],
              ),
              SizedBox(
                height: 10,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
