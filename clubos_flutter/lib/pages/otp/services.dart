import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class OTPServices {
  Future<Map<String, dynamic>> verifyotp(String email, String otp) async {
    final uri = Uri.parse("http://10.174.41.243:5000/auth/verify-otp");

    final response = await http.post(
      uri,
      headers: {
        "Content-Type": "application/json",
      },
      body: jsonEncode(
        {
          "email": email,
          "otp": otp,
        },
      ),
    );

    final data = jsonDecode(response.body);
    // debugPrint(data);

    return data;
  }

  Future<Map<String, dynamic>> resendotp(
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
          "resend": true,
        },
      ),
    );
    final data = jsonDecode(response.body);
    ;

    return data;
  }
}
