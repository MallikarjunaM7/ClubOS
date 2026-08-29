import 'package:clubos_flutter/models/club-model.dart';
import 'package:clubos_flutter/preferences/user-preference.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:clubos_flutter/models/user-model.dart';

class AddMemberServices {
  Future<User?> searchUser(String searchKey) async {
    User? userFound;
    User? user = await getUserLocally();

    final uri = Uri.parse("http://10.174.41.243:5000/club/search-member");
    final response = await http.post(
      uri,
      headers: {
        "Content-Type": "application/json",
        "Authorization": "Bearer ${user!.token}"
      },
      body: jsonEncode(
        {"searchKey": searchKey},
      ),
    );
    final data = jsonDecode(response.body);
    if (data["success"]) {
      userFound = User.fromJSON(data["user"]);
    }

    return userFound;
  }

  Future<Map<String, dynamic>> addMember(
      User member, Club club, String role) async {
    User? user = await getUserLocally();
    final uri = Uri.parse("http://10.174.41.243:5000/club/add-member");
    final response = await http.post(
      uri,
      headers: {
        "Content-Type": "application/json",
        "Authorization": "Bearer ${user!.token}"
      },
      body: jsonEncode(
        {
          "clubId": club.id,
          "memberId": member.id,
          "role": role,
        },
      ),
    );
    final data = jsonDecode(response.body);
    if (data["success"]) {
      void printLongString(String text) {
        final pattern = RegExp('.{1,800}'); // Print in 800-character chunks
        pattern.allMatches(text).forEach((match) => print(match.group(0)));
      }

      printLongString(jsonEncode(data["user"]));
    }

    return data;
  }
}
