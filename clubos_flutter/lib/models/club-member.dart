import 'package:clubos_flutter/models/user-model.dart';

class ClubMember {
  User user;
  String role;

  ClubMember({required this.user, required this.role});

  factory ClubMember.fromJSON(Map<String, dynamic> jsonData) {
    return ClubMember(
      user: jsonData["user"] != null
          ? User.fromJSON(jsonData["user"])
          : User(), // ← Provide a default User() or handle null
      role: jsonData["role"] ?? "",
    );
  }

  Map<String, dynamic> toMap(ClubMember clubmember) {
    return {
      "user": clubmember.user.toMap(),
      "role": clubmember.role,
    };
  }
}
