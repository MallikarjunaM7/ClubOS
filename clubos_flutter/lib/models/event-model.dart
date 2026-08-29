import 'package:clubos_flutter/models/club-model.dart';
import 'package:clubos_flutter/models/user-model.dart';
import 'package:flutter/foundation.dart';

class Event {
  String? id;
  Club? club;
  String? eventname;
  String? eventdescription;
  String? eventcategory;
  DateTime? datetime;
  String? eventvenue;
  User? contactmember;
  List<User>? registeredmembers;

  Event({
    this.id,
    this.club,
    this.eventname,
    this.eventdescription,
    this.eventcategory,
    this.datetime,
    this.contactmember,
    this.eventvenue,
    this.registeredmembers,
  });
  factory Event.fromJSON(Map<String, dynamic> map) {
    return Event(
      id: map["_id"],
      club: map['club'] == null ? Club() : Club.fromJSON(map['club']),
      eventname: map["eventname"],
      eventdescription: map["eventdescription"],
      eventcategory: map["eventcategory"],
      datetime: map['datetime'] == null
          ? null
          : DateTime.parse(map['datetime']).toLocal(),
      eventvenue: map["eventvenue"],
      contactmember: map["contactmember"] is Map<String, dynamic>
          ? User.fromJSON(map["contactmember"])
          : User(id: map["contactmember"]),
      registeredmembers: map["registeredmembers"] != null
          ? List<User>.from((map["registeredmembers"] as List).map((user) =>
              user is Map<String, dynamic>
                  ? User.fromJSON(user)
                  : User(id: user.toString())))
          : [],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      "_id": id,
      "club": club!.toMap(),
      "eventname": eventname,
      "eventdescription": eventdescription,
      "eventcategory": eventcategory,
      "datetime": datetime?.toIso8601String(),
      "eventvenue": eventvenue,
      "contactmember": contactmember!.toMap(),
      "registeredmembers": registeredmembers?.map((c) => c.toMap()).toList(),
    };
  }
}
