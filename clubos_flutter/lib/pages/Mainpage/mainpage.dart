import 'package:clubos_flutter/models/user-model.dart';
import 'package:clubos_flutter/pages/Mainpage/clubbody/clubbody.dart';
import 'package:clubos_flutter/pages/Mainpage/homebody/homebody.dart';
import 'package:clubos_flutter/pages/Mainpage/alleventsbody/alleventsbody.dart';
import 'package:clubos_flutter/preferences/user-preference.dart';
import 'package:flutter/material.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  String? username;
  bool? basicDetails;
  @override
  void initState() {
    super.initState();
    loadUser(); // call async method without await
  }

  int currentIndex = 0;

  void loadUser() async {
    User? user = await getUserLocally();
    print("Connecting to socket");

    setState(() {
      username = user?.username ?? 'User';
    });
  }

  List pages = [HomeBody(), AllEventsBody(), ClubBody()];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      body: pages[currentIndex],
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          border: Border(top: BorderSide(width: 0.81)),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(0),
            topRight: Radius.circular(0),
          ),
          child: SizedBox(
            height: 70,
            child: BottomNavigationBar(
              selectedItemColor: const Color.fromARGB(255, 44, 41, 41),
              unselectedItemColor: const Color.fromARGB(255, 105, 103, 103),
              backgroundColor: const Color.fromARGB(255, 214, 210, 239),
              iconSize: 26,
              currentIndex: currentIndex,
              onTap: (index) => {
                setState(() {
                  currentIndex = index;
                })
              },
              items: [
                BottomNavigationBarItem(
                  icon: Icon(
                    Icons.home,
                    size: currentIndex == 0 ? 34 : 25,
                  ),
                  label: 'Home',
                ),
                BottomNavigationBarItem(
                  icon: Icon(
                    Icons.event,
                    size: currentIndex == 1 ? 34 : 25,
                  ),
                  label: 'Events',
                ),
                BottomNavigationBarItem(
                  icon: Icon(
                    Icons.people,
                    size: currentIndex == 2 ? 34 : 25,
                  ),
                  label: 'Your Clubs',
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
