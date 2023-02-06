import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class ArtistModel {
  String? name;
  String? imageUrl;
  List? following;
  List? listeners;
  String? artistID;
  String? email;
  String? occupation;
  String? about;
  String? age;
  String? gender;
  String? country;
  int? streams;

  ArtistModel(
      {this.name,
      this.imageUrl,
      this.following,
      this.artistID,
      this.about,
      this.age,
      this.country,
      this.email,
      this.gender,
      this.listeners,
      this.streams,
      this.occupation});

  // creating a Trip object from a firebase snapshot
  ArtistModel.fromSnapshot(DocumentSnapshot snapshot)
      : name = snapshot['name'],
        imageUrl = snapshot['imageUrl'],
        artistID = snapshot['artistID'],
        email = snapshot['email'],
        occupation = snapshot['occupation'],
        about = snapshot['about'],
        following = snapshot['following'],
        gender = snapshot['gender'],
        country = snapshot['country'],
        listeners = snapshot['listeners'],
        streams = snapshot['streams'],
        age = snapshot['age'];

  // sending data to our server
  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'imageUrl': imageUrl,
      'following': following,
      'artistID': artistID,
      'email': email,
      'occupation': occupation,
      'following': following,
      'about': about,
      'gender': gender,
      'country': country,
      'listeners': listeners,
      'streams': streams,
      'age': age,
    };
  }
}
