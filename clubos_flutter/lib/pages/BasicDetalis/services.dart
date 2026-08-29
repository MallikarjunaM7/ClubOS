import 'package:cloudinary_public/cloudinary_public.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class BasicDetailsServices {
  Future<Map<String, dynamic>> updateDetails(
    Map<String, dynamic> details,
  ) async {
    String imageUrl;
    final cloudinary = CloudinaryPublic("dgx4fytpc", "club-os");

    print(details["image"]);

    CloudinaryResponse responseCloud = await cloudinary.uploadFile(
      CloudinaryFile.fromFile(details["image"].path, folder: details["usn"]),
    );

    details["imageUrl"] = responseCloud.secureUrl;
    details.remove("image");

    final uri = Uri.parse(
        "http://10.174.41.243:5000/basic-details/update-basic-details");

    final response = await http.post(
      uri,
      headers: {"Content-type": "application/json"},
      body: jsonEncode(details),
    );

    final data = jsonDecode(response.body);
    return data;
  }
}
