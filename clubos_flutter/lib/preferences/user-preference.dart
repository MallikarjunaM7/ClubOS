import 'dart:convert';

import 'package:clubos_flutter/models/user-model.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<void> saveUserLocally(User user) async {
  final preference = await SharedPreferences.getInstance();
  String userData = jsonEncode(user.toMap());
  await preference.setString('user', userData);
}

Future<User?> getUserLocally() async {
  final preference = await SharedPreferences.getInstance();
  String? user = preference.getString('user');
  if (user == null) return null;

  return User.fromJSON(jsonDecode(user));
}

Future<void> removeUserLocally() async {
  final preference = await SharedPreferences.getInstance();
  await preference.remove('user');
}
