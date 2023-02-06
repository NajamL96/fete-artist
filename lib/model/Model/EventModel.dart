import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class EventModel {
  String month;
  String date;
  String about;
  String duration;
  String location;
  String name;
  String time;
  var ImageUrl;
  String videoUrl;
  List LineUp;
  List GoingUsers;

  EventModel(
      this.ImageUrl,
      this.about,
      this.date,
      this.duration,
      this.location,
      this.month,
      this.name,
      this.time,
      this.videoUrl,
      this.LineUp,
      this.GoingUsers);

  // formatting for upload to Firbase when creating the trip
  Map<String, dynamic> toJson() => {
        'Month': month,
        'imageUrl': ImageUrl,
        'about': about,
        'date': date,
        'duration': duration,
        'location': location,
        'name': name,
        'time': time,
        'videoUrl': videoUrl,
        'LineUp': LineUp,
        'GoingUser': GoingUsers,
      };

  // creating a Trip object from a firebase snapshot
  EventModel.fromSnapshot(DocumentSnapshot snapshot)
      : ImageUrl = snapshot['imageUrl'],
        about = snapshot['about'],
        date = snapshot['date'],
        month = snapshot['Month'],
        duration = snapshot['duration'],
        location = snapshot['location'],
        time = snapshot['time'],
        videoUrl = snapshot['videoUrl'],
        LineUp = snapshot['LineUp'],
        GoingUsers = snapshot['GoingUser'],
        name = snapshot['name'];
}
