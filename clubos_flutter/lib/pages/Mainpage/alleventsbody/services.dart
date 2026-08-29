import 'dart:convert';
import 'package:clubos_flutter/models/club-model.dart';
import 'package:clubos_flutter/models/event-model.dart';
import 'package:clubos_flutter/models/user-model.dart';
import 'package:clubos_flutter/preferences/user-preference.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class AllEventsServices {
  Future<List<Event>> getAllUpcomingEvents(bool upcoming) async {
    User? user = await getUserLocally();
    final uri =
        Uri.parse("http://10.174.41.243:5000/event/get-all-upcoming-events");
    final response = await http.post(uri,
        headers: {
          "Content-Type": "application/json",
          "Authorization": "Bearer ${user!.token}",
        },
        body: jsonEncode({"upcoming": upcoming}));
    final data = jsonDecode(response.body);
    List<Event> events;
    if (upcoming) {
      events = (data["upcomingevents"] as List).map((event) {
        return Event.fromJSON(event);
      }).toList();
    } else {
      events = (data["pastevents"] as List).map((event) {
        return Event.fromJSON(event);
      }).toList();
    }
    return events;
  }
}
