import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class SongModel {
  List Favorites;
  String sound;
  String band;
  String soundImage;
  String title;
  String album;
  String albumID;
  String artistID;
  String songID;
  int Played;

  SongModel(this.songID, this.album, this.albumID, this.artistID, this.Played,
      this.Favorites, this.sound, this.soundImage, this.band, this.title);

  // formatting for upload to Firbase when creating the trip
  Map<String, dynamic> toJson() => {
        'Favorites': Favorites,
        'sound': sound,
        'album': album,
        'albumID': albumID,
        'artistID': artistID,
        'band': band,
        'title': title,
        'soundImage': soundImage,
        'Played': Played,
        'songID': songID,
      };

  // creating a Trip object from a firebase snapshot
  SongModel.fromSnapshot(DocumentSnapshot snapshot)
      : Favorites = snapshot['Favorites'],
        Played = snapshot['Played'],
        artistID = snapshot['artistID'],
        albumID = snapshot['albumID'],
        album = snapshot['album'],
        sound = snapshot['sound'],
        band = snapshot['band'],
        songID = snapshot['songID'],
        soundImage = snapshot['soundImage'],
        title = snapshot['title'];
}
