import 'dart:convert';
import 'package:clubos_flutter/models/user-model.dart';
import 'package:clubos_flutter/preferences/user-preference.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class ClubCreateServices {
  Future<User?> getCreateUserDetails() async {
    User? user = await getUserLocally();
    // User? userFound;
    // final uri =
    //     Uri.parse("http://10.174.41.243:5000/club/get-create-user-details");
    // final response = await http.get(
    //   uri,
    //   headers: {
    //     "Content-Type": "application/json",
    //     "Authorization": "Bearer ${user!.token}"
    //   },
    // );
    // final data = jsonDecode(response.body);
    // print(data["user"]);
    // if (data["success"]) {
    //   userFound = User.fromJSON(data["user"]);
    // }
    return user;
  }

  Future<Map<String, dynamic>> createClub(
    String clubname,
    String description,
    String category,
    String creatorId,
  ) async {
    User? user = await getUserLocally();

    final uri = Uri.parse("http://10.174.41.243:5000/club/create-club");
    final response = await http.post(
      uri,
      headers: {
        "Content-Type": "application/json",
        "Authorization": "Bearer ${user!.token}"
      },
      body: jsonEncode(
        {
          "clubname": clubname,
          "description": description,
          "category": category,
          "creator": creatorId
        },
      ),
    );
    final data = jsonDecode(response.body);

    return data;
  }
}
