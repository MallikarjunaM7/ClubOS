import 'package:clubos_flutter/preferences/user-preference.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:clubos_flutter/models/user-model.dart';

class SignInServices {
  // This class can be used
  // to handle sign-in related services such as API calls, validation, etc.
  Future<Map<String, dynamic>> login(
    String email,
    String password,
  ) async {
    final uri = Uri.parse("http://10.174.41.243:5000/auth/login");
    final response = await http.post(
      uri,
      headers: {"Content-Type": "application/json"},
      body: jsonEncode(
        {"email": email, "password": password},
      ),
    );
    final data = jsonDecode(response.body);
    // debugPrint(data.toString());
    void printLongString(String text) {
      final pattern = RegExp('.{1,800}'); // Print in 800-character chunks
      pattern.allMatches(text).forEach((match) => print(match.group(0)));
    }

    printLongString(jsonEncode(data));

    return data;
  }
}
