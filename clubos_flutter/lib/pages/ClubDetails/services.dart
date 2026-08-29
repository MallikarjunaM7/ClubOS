import 'dart:convert';
import 'package:clubos_flutter/models/club-model.dart';
import 'package:clubos_flutter/models/event-model.dart';
import 'package:clubos_flutter/models/user-model.dart';
import 'package:clubos_flutter/preferences/user-preference.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class ClubDetailsServices {
  Future<List<List<Event>>> getAllEventsOfClub(Club club) async {
    User? user = await getUserLocally();
    late List<List<Event>> events = [];
    final uri =
        Uri.parse("http://10.174.41.243:5000/event/get-all-events-by-club");
    final response = await http.post(uri,
        headers: {
          "Content-Type": "application/json",
          "Authorization": "Bearer ${user!.token}",
        },
        body: jsonEncode({"clubid": club.id}));
    final data = jsonDecode(response.body);
    List<Event> upcomingevents;
    List<Event> pastevents;

    upcomingevents = (data["upcomingevents"] as List).map((event) {
      return Event.fromJSON(event);
    }).toList();

    pastevents = (data["pastevents"] as List).map((event) {
      return Event.fromJSON(event);
    }).toList();

    events.add(upcomingevents);
    events.add(pastevents);

    return events;
  }
}
