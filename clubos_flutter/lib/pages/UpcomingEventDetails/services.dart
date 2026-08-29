import 'dart:convert';

import 'package:clubos_flutter/models/club-model.dart';
import 'package:clubos_flutter/models/event-model.dart';
import 'package:clubos_flutter/models/user-model.dart';
import 'package:clubos_flutter/preferences/user-preference.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class UpcomingEventDetailsServices {
  Future<Map<String, dynamic>> registerForEvent(
    Event event,
  ) async {
    User? user = await getUserLocally();

    final uri = Uri.parse("http://10.174.41.243:5000/event/register-for-event");
    final response = await http.post(
      uri,
      headers: {
        "Content-Type": "application/json",
        "Authorization": "Bearer ${user!.token}"
      },
      body: jsonEncode(
        {"eventId": event.id, "userId": user.id},
      ),
    );
    final data = jsonDecode(response.body);

    return data;
  }

  Future<Map<String, dynamic>> checkIfMemberOrCreater(
    Event event,
  ) async {
    User? user = await getUserLocally();

    final uri = Uri.parse(
        "http://10.174.41.243:5000/event/check-if-member-or-creator-and-get-registered-members");
    final response = await http.post(
      uri,
      headers: {
        "Content-Type": "application/json",
        "Authorization": "Bearer ${user!.token}"
      },
      body: jsonEncode(
        {
          "clubId": event.club!.id,
          "eventId": event.id,
        },
      ),
    );
    final data = jsonDecode(response.body);

    return data;
  }

  Future<List<User>> getRegisteredStudentsForEvent(
    Event event,
  ) async {
    User? user = await getUserLocally();

    final uri = Uri.parse(
        "http://10.174.41.243:5000/event/get-registered-students-for-event");
    final response = await http.post(
      uri,
      headers: {
        "Content-Type": "application/json",
        "Authorization": "Bearer ${user!.token}"
      },
      body: jsonEncode(
        {
          "eventId": event.id,
        },
      ),
    );
    final data = jsonDecode(response.body);
    List<User> registedStudents = [];
    for (int i = 0; i < data["registedStudents"].length; i++) {
      registedStudents.add(User.fromJSON(data["registeredStudents"][i]));
    }

    return registedStudents;
  }
}
