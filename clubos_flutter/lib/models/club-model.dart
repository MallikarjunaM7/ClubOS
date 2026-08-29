import 'package:clubos_flutter/models/club-member.dart';
import 'package:clubos_flutter/models/event-model.dart';

import 'user-model.dart';

class Club {
  String? id;
  String? clubname;
  String? description;
  String? category;
  User? creator;
  List<ClubMember>? members;
  List<Event>? events;

  Club({
    this.id,
    this.clubname,
    this.description,
    this.category,
    this.creator,
    this.members,
    this.events,
  });

  factory Club.fromJSON(Map<String, dynamic> json) {
    return Club(
      id: json["_id"],
      clubname: json["clubname"],
      description: json["description"],
      category: json["category"],
      creator: json["creatorId"] is Map<String, dynamic>
          ? User.fromJSON(json["creatorId"])
          : null,
      members: json["members"] != null
          ? (json["members"] as List)
              .map((member) => ClubMember.fromJSON(member))
              .toList()
          : [],
      events: json["events"] != null
          ? (json["events"] as List)
              .map((toElement) => Event.fromJSON(toElement))
              .toList()
          : [],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      '_id': id,
      'clubname': clubname,
      'description': description,
      'category': category,
      'creatorId': creator?.toMap(),
      'members': members?.map((x) => x.toMap(x)).toList(),
      'events': events?.map((event) => event.toMap()).toList(),
    };
  }
}
