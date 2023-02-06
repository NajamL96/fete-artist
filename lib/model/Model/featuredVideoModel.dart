import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class featuredVideoModel {
  String Thumbnail;
  String Vurl;
  String band;
  String title;
  String album;
  int Played;

  featuredVideoModel(this.album, this.Played, this.Thumbnail, this.Vurl,
      this.band, this.title);

  // formatting for upload to Firbase when creating the trip
  Map<String, dynamic> toJson() => {
        'Thumbnail': Thumbnail,
        'Vurl': Vurl,
        'band': band,
        'title': title,
        'Played': Played,
        'album': album
      };

  // creating a Trip object from a firebase snapshot
  featuredVideoModel.fromSnapshot(DocumentSnapshot snapshot)
      : Thumbnail = snapshot['Thumbnail'],
        Vurl = snapshot['Vurl'],
        Played = snapshot['Played'],
        band = snapshot['band'],
        album = snapshot['album'],
        title = snapshot['title'];
}
