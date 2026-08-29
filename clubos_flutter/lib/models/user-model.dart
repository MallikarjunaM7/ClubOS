import 'package:clubos_flutter/models/club-model.dart';
import 'package:clubos_flutter/models/event-model.dart';

class User {
  // map = {"username": "Malli", }
  String? id;
  String? username;
  String? email;
  String? token;
  String? department;
  String? year;
  String? usn;
  String? phone;
  String? gender;
  String? imageUrl;
  List<Club>? clubs;
  List<Club>? memberOfClubs;
  List<Event>? registeredEvents;

  User(
      {this.id,
      this.username,
      this.email,
      this.token,
      this.department,
      this.year,
      this.usn,
      this.phone,
      this.gender,
      this.imageUrl,
      this.clubs,
      this.memberOfClubs,
      this.registeredEvents});

  factory User.fromJSON(Map<String, dynamic> jsonData) {
    return User(
      id: jsonData["_id"],
      username: jsonData["username"],
      email: jsonData["email"],
      token: jsonData["token"],
      department: jsonData["department"],
      year: jsonData["year"],
      usn: jsonData["usn"],
      phone: jsonData["phone"],
      gender: jsonData["gender"],
      imageUrl: jsonData["imageUrl"],
      clubs: jsonData["clubs"] != null
          ? List<Club>.from((jsonData["clubs"] as List).map((club) =>
              club is Map<String, dynamic>
                  ? Club.fromJSON(club)
                  : Club(id: club.toString())))
          : [],
      memberOfClubs: jsonData["memberOfClubs"] != null
          ? List<Club>.from((jsonData["memberOfClubs"] as List).map((club) =>
              club is Map<String, dynamic>
                  ? Club.fromJSON(club)
                  : Club(id: club.toString())))
          : [],
      registeredEvents: jsonData["registeredEvents"] != null
          ? List<Event>.from((jsonData["registeredEvents"] as List).map(
              (event) => event is Map<String, dynamic>
                  ? Event.fromJSON(event)
                  : Event(id: event.toString())))
          : [],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      "_id": id,
      "username": username,
      "email": email,
      "token": token,
      "department": department,
      "year": year,
      "usn": usn,
      "phone": phone,
      "gender": gender,
      "imageUrl": imageUrl,
      'clubs': clubs?.map((c) => c.toMap()).toList(),
      'memberOfClubs': memberOfClubs?.map((c) => c.toMap()).toList(),
      "registeredEvents": registeredEvents?.map((c) => c.toMap()).toList(),
    };
  }
}
