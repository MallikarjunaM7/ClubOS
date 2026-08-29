import 'package:clubos_flutter/models/club-model.dart';
import 'package:clubos_flutter/models/event-model.dart';
import 'package:clubos_flutter/preferences/user-preference.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:clubos_flutter/models/user-model.dart';

class ClubAdminServices {
  Future<Club?> getClubById(Club club) async {
    Club? clubFound;
    print("0");
    print(club.clubname);
    User? user = await getUserLocally();
    final uri =
        Uri.parse("http://10.174.41.243:5000/club/get-club-by-id/${club.id}");
    final response = await http.get(
      uri,
      headers: {
        "Content-Type": "application/json",
        "Authorization": "Bearer ${user!.token}"
      },
    );
    final data = jsonDecode(response.body);
    print(data);
    print("object");
    if (data["success"]) {
      clubFound = Club.fromJSON(data["club"]);
    }
    return clubFound;
  }

  Future<Map<String, dynamic>> removeMember(User member, Club club) async {
    User? user = await getUserLocally();
    final uri = Uri.parse("http://10.174.41.243:5000/club/remove-member");
    final response = await http.post(
      uri,
      headers: {
        "Content-Type": "application/json",
        "Authorization": "Bearer ${user!.token}"
      },
      body: jsonEncode(
        {
          "memberId": member.id,
          "clubId": club.id,
        },
      ),
    );
    final data = jsonDecode(response.body);
    return data;
  }

  Future<Map<String, dynamic>> editClubDetails(
    Club club,
    String newclubname,
    String newclubdescription,
    User? newCreator,
    String? currentcreatorrole,
    String newclubcategory,
  ) async {
    User? user = await getUserLocally();
    Uri uri = Uri.parse("http://10.174.41.243:5000/club/edit-club-details");

    final response = await http.post(
      uri,
      headers: {
        "Content-Type": "application/json",
        "Authorization": "Bearer ${user!.token}"
      },
      body: jsonEncode(
        {
          "clubid": club.id,
          "newclubname": newclubname,
          "newclubdescription": newclubdescription,
          "newcreator": newCreator != null ? newCreator.id : "",
          "currentcreatorrole": currentcreatorrole ?? "",
          "newclubcategory": newclubcategory,
        },
      ),
    );

    final data = jsonDecode(response.body);

    return data;
  }

  Future<Map<String, dynamic>> addEvent(
    Club club,
    String eventname,
    String eventdescription,
    String eventcategory,
    DateTime datetime,
    String eventvenue,
    User contactmember,
  ) async {
    User? user = await getUserLocally();

    print("Adding Event");

    final uri = Uri.parse("http://10.174.41.243:5000/event/add-event");
    final response = await http.post(
      uri,
      headers: {
        "Content-Type": "application/json",
        "Authorization": "Bearer ${user!.token}"
      },
      body: jsonEncode(
        {
          "clubid": club.id,
          "eventname": eventname,
          "eventdescription": eventdescription,
          "eventcategory": eventcategory,
          "datetime": datetime.toIso8601String(),
          "eventvenue": eventvenue,
          "contactmemberId": contactmember.id
        },
      ),
    );
    final data = jsonDecode(response.body);
    Event event = Event.fromJSON(data["event"]);
    print("New Event is ${event.eventname} at ${event.eventvenue}");

    return data;
  }
}
