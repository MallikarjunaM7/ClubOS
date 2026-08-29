import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class SignUpServices {
  Future<Map<String, dynamic>> register(
    String username,
    String email,
    String password,
  ) async {
    final uri = Uri.parse("http://10.174.41.243:5000/auth/register");
    final response = await http.post(
      uri,
      headers: {"Content-Type": "application/json"},
      body: jsonEncode(
        {
          "username": username,
          "email": email,
          "password": password,
          "resend": false
        },
      ),
    );
    final data = jsonDecode(response.body);

    return data;
  }

  Future<Map<String, dynamic>> sendotp(
    String username,
    String email,
    String password,
  ) async {
    final uri = Uri.parse("http://10.174.41.243:5000/auth/generate-otp");
    final response = await http.post(
      uri,
      headers: {"Content-Type": "application/json"},
      body: jsonEncode(
        {
          "username": username,
          "email": email,
          "password": password,
        },
      ),
    );
    final data = jsonDecode(response.body);

    return data;
  }
}
