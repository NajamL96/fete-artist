import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AlbumModel {
  Timestamp date;
  String title;
  String albumImage;
  String AlbumType;

  AlbumModel(
    this.albumImage,
    this.AlbumType,
    this.title,
    this.date,
  );

  // formatting for upload to Firbase when creating the trip
  Map<String, dynamic> toJson() => {
        'date': date,
        'title': title,
        'albumImage': albumImage,
        'AlbumType': AlbumType
      };

  // creating a Trip object from a firebase snapshot
  AlbumModel.fromSnapshot(DocumentSnapshot snapshot)
      : date = snapshot['date'],
        AlbumType = snapshot['AlbumType'],
        albumImage = snapshot['albumImage'],
        title = snapshot['title'];
}
