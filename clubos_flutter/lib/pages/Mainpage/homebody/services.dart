import 'dart:convert';
import 'package:clubos_flutter/models/club-model.dart';
import 'package:clubos_flutter/models/user-model.dart';
import 'package:clubos_flutter/preferences/user-preference.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class HomebodyServices {
  Future<List<Club>> getAllClubs() async {
    User? user = await getUserLocally();

    final uri = Uri.parse("http://10.174.41.243:5000/club/get-all-clubs");
    final response = await http.get(
      uri,
      headers: {
        "Content-Type": "application/json",
        "Authorization": "Bearer ${user!.token}",
      },
    );

    final data = jsonDecode(response.body);

    if (data["clubs"] == null || data["clubs"] is! List) {
      return [];
    }
    List<Club> clubs = (data["clubs"] as List).map((clubJson) {
      return Club.fromJSON(clubJson);
    }).toList();

    return clubs;
  }
}
