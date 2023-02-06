import 'dart:ffi';
import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:audioplayers/audioplayers.dart' as audio;
import 'package:fete_artist/model/Model/SongModel.dart';
import 'package:fete_artist/model/Model/featuredVideoModel.dart';
import 'package:fete_artist/screens/details/FeatureVideoView.dart';
import 'package:fete_artist/screens/details/PostSong.dart';
import 'package:fete_artist/screens/details/PostVideo.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:image_picker/image_picker.dart';

class AlbumSongs extends StatefulWidget {
  const AlbumSongs({Key? key, this.albumID, required this.albumName})
      : super(key: key);
  final albumID;
  final albumName;

  @override
  State<AlbumSongs> createState() => _AlbumSongsState();
}

class _AlbumSongsState extends State<AlbumSongs> with TickerProviderStateMixin {
  CollectionReference Playlist =
      FirebaseFirestore.instance.collection("PlayLists");
  CollectionReference FavSongs =
      FirebaseFirestore.instance.collection("FavSongs");
  CollectionReference songs = FirebaseFirestore.instance.collection("Songs");
  CollectionReference videos =
      FirebaseFirestore.instance.collection("FeaturedVideos");
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final audioplayer = audio.AudioPlayer();
  bool isplaying = false;
  int? Coll_Length;

  int selectedSong = 0;
  late int playPause;
  Duration position = Duration.zero;
  Duration duration = Duration.zero;
  final TextEditingController PlayListController = new TextEditingController();
  late Source audioUrl;
  var PlayListImage;
  late String Url;
  bool Loading = false;
  String? uid;
  void _fetchUserData() async {
    try {
      FirebaseFirestore.instance
          .collection("PlayLists")
          .doc(uid)
          .collection("List")
          .get()
          .then((myDocuments) {
        print("CHeck ${myDocuments.docs.length}");
        setState(() {
          Coll_Length = myDocuments.docs.length;
        });
      });
    } catch (e) {
      print(e);
    }
  }

  @override
  void initState() {
    // TODO: implement initState
    uid = FirebaseAuth.instance.currentUser!.uid;
    _fetchUserData();

    audioplayer.onPlayerStateChanged.listen((state) {
      setState(() {
        isplaying = state == audio.PlayerState.PLAYING;
      });
    });

    audioplayer.onDurationChanged.listen((newDuration) {
      setState(() {
        duration = new Duration();
      });
    });

    audioplayer.onAudioPositionChanged.listen((newPosition) {
      setState(() {
        position = newPosition;
      });
    });

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    TabController _tabController = TabController(length: 2, vsync: this);
    print("AIDPRO ${widget.albumID}");
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
        appBar: AppBar(
          backgroundColor: HexColor("#1E1812"),
          leading: IconButton(
            icon: Icon(Icons.arrow_back, color: Colors.white),
            onPressed: () => Navigator.of(context).pop(),
          ),
          //title: Text("Songs"),
          //centerTitle: true,
        ), //animatedBuilder),
        body: SingleChildScrollView(
            child: Container(
                color: HexColor("#1E1812"),
                width: width,
                height: height,
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Container(
                        child: Align(
                          alignment: Alignment.centerLeft,
                          child: TabBar(
                              labelColor: Colors.black,
                              unselectedLabelColor: Colors.grey,
                              isScrollable: true,
                              labelPadding:
                                  EdgeInsets.only(left: 20, right: 20),
                              controller: _tabController,
                              indicator: BoxDecoration(
                                  borderRadius: BorderRadius.circular(50),
                                  color: HexColor("#FFA443")),
                              tabs: [
                                Tab(
                                  text: 'Songs',
                                ),
                                Tab(
                                  text: 'Videos',
                                )
                              ]),
                        ),
                      ),
                    ),
                    Container(
                      width: double.infinity,
                      height: 300,
                      child: TabBarView(controller: _tabController, children: [
                        Container(
                          height: height,
                          color: HexColor("#1E1812"),
                          child: Column(
                            children: [
                              StreamBuilder<QuerySnapshot>(
                                stream: FirebaseFirestore.instance
                                    .collection("Songs")
                                    .where("albumID", isEqualTo: widget.albumID)
                                    .snapshots(),
                                builder: (context, snapshot) {
                                  if (snapshot.hasError) {
                                    return Text('Something went wrong');
                                  } else if (snapshot.hasData ||
                                      snapshot.data != null) {
                                    return ListView.builder(
                                        shrinkWrap: true,
                                        //scrollDirection: Axis.horizontal,
                                        itemCount: snapshot.data?.docs.length,
                                        itemBuilder:
                                            (BuildContext context, int index) {
                                          QueryDocumentSnapshot<Object?>?
                                              documentSnapshot =
                                              snapshot.data?.docs[index];
                                          return _buildPageItem(
                                            height,
                                            width,
                                            index,
                                            context,
                                            documentSnapshot!,
                                          );
                                        });
                                  }
                                  return const Center(
                                    child: CircularProgressIndicator(
                                      valueColor: AlwaysStoppedAnimation<Color>(
                                        Colors.black,
                                      ),
                                    ),
                                  );
                                },
                              ),
                              SizedBox(
                                height: 30,
                              ),
                              Align(
                                alignment: Alignment.bottomCenter,
                                child: FractionallySizedBox(
                                  widthFactor: 0.9,
                                  child: SizedBox(
                                      height: 50.0,
                                      child: OutlinedButton(
                                        onPressed: () {
                                          Navigator.push(
                                              context,
                                              MaterialPageRoute(
                                                  builder: ((context) =>
                                                      PostSong(
                                                        albumId: widget.albumID,
                                                        albumName:
                                                            widget.albumName,
                                                      ))));
                                        },
                                        child: Text(
                                          'Post Song',
                                          style: TextStyle(color: Colors.black),
                                        ),
                                        style: OutlinedButton.styleFrom(
                                          backgroundColor: HexColor("#FFA443"),
                                          shape: StadiumBorder(),
                                        ),
                                      )),
                                ),
                              )
                            ],
                          ),
                        ),
                        Container(
                          height: height,
                          color: HexColor("#1E1812"),
                          child: Column(
                            children: [
                              StreamBuilder<QuerySnapshot>(
                                stream: FirebaseFirestore.instance
                                    .collection("FeaturedVideos")
                                    .where('albumID', isEqualTo: widget.albumID)
                                    .snapshots(),
                                builder: (context, snapshot) {
                                  if (snapshot.hasError) {
                                    return Text('Something went wrong');
                                  } else if (snapshot.hasData ||
                                      snapshot.data != null) {
                                    return ListView.builder(
                                        shrinkWrap: true,
                                        scrollDirection: Axis.vertical,
                                        itemCount: snapshot.data?.docs.length,
                                        itemBuilder:
                                            (BuildContext context, int index) {
                                          QueryDocumentSnapshot<Object?>?
                                              documentSnapshot =
                                              snapshot.data?.docs[index];
                                          return _buildvideoPageItem(
                                            height,
                                            width,
                                            index,
                                            context,
                                            documentSnapshot!,
                                          );
                                        });
                                  }
                                  return const Center(
                                    child: CircularProgressIndicator(
                                      valueColor: AlwaysStoppedAnimation<Color>(
                                        Colors.black,
                                      ),
                                    ),
                                  );
                                },
                              ),
                              SizedBox(
                                height: 30,
                              ),
                              Align(
                                alignment: Alignment.bottomCenter,
                                child: FractionallySizedBox(
                                  widthFactor: 0.9,
                                  child: SizedBox(
                                      height: 50.0,
                                      child: OutlinedButton(
                                        onPressed: () {
                                          Navigator.push(
                                              context,
                                              MaterialPageRoute(
                                                  builder: ((context) =>
                                                      PostVideo(
                                                        albumId: widget.albumID,
                                                        albumName:
                                                            widget.albumName,
                                                      ))));
                                        },
                                        child: Text(
                                          'Post Video',
                                          style: TextStyle(color: Colors.black),
                                        ),
                                        style: OutlinedButton.styleFrom(
                                          backgroundColor: HexColor("#FFA443"),
                                          shape: StadiumBorder(),
                                        ),
                                      )),
                                ),
                              )
                            ],
                          ),
                        )
                      ]),
                    )
                  ],
                ))));
  }

  Widget _buildPageItem(
    double height,
    double width,
    int index,
    BuildContext context,
    DocumentSnapshot document,
  ) {
    final song = SongModel.fromSnapshot(document);
    var docID = document.id;

    return GestureDetector(
        onTap: () {},
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Row(
            children: [
              Container(
                height: height * 0.1,
                width: width * 0.2,
                decoration: BoxDecoration(
                    image: DecorationImage(
                      image: new NetworkImage(song.soundImage),
                      fit: BoxFit.cover,
                    ),
                    color: Colors.blue,
                    borderRadius: BorderRadius.all(Radius.circular(20))),
              ),
              Padding(
                padding: const EdgeInsets.only(left: 20),
                child: Container(
                  height: height * 0.1,
                  width: width * 0.7,
                  child: Row(
                    children: [
                      Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            song.title,
                            style: TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                                fontWeight: FontWeight.bold),
                          ),
                          Text(
                            song.band,
                            style: TextStyle(
                                color: Colors.amber,
                                fontSize: 12,
                                fontWeight: FontWeight.normal),
                          ),
                          Row(
                            children: [
                              Padding(
                                padding: const EdgeInsets.all(4.0),
                                child: Container(
                                  decoration: BoxDecoration(
                                      color: Colors.white30,
                                      borderRadius: BorderRadius.all(
                                          Radius.circular(20))),
                                  child: GestureDetector(
                                    onTap: () async {
                                      setState(() {
                                        playPause = index;
                                      });
                                      if (isplaying) {
                                        await audioplayer.pause();
                                      } else {
                                        songs.doc(docID).update(
                                            {'Played': song.Played + 1});
                                        await audioplayer.play(song.sound);
                                      }
                                    },
                                    child: Padding(
                                      padding: const EdgeInsets.all(4.0),
                                      child: Row(
                                        children: [
                                          isplaying
                                              ? index == playPause
                                                  ? const Icon(
                                                      Icons.pause,
                                                      color: Colors.white,
                                                      size: 18.0,
                                                    )
                                                  : const Icon(
                                                      Icons.play_arrow,
                                                      color: Colors.white,
                                                      size: 18.0,
                                                    )
                                              : const Icon(
                                                  Icons.play_arrow,
                                                  color: Colors.white,
                                                  size: 18.0,
                                                ),
                                          SizedBox(
                                            width: 10,
                                          ),
                                          Text("${song.Played}",
                                              style: TextStyle(
                                                  fontSize: 12,
                                                  color: Colors.white))
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              )
            ],
          ),
        ));
  }

  Widget _buildvideoPageItem(
    double height,
    double width,
    int index,
    BuildContext context,
    DocumentSnapshot document,
  ) {
    final event = featuredVideoModel.fromSnapshot(document);

    var docID = document.id;

    return GestureDetector(
        onTap: () {
          Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => FeaturedVideoView(
                  videoUrl: event.Vurl,
                ),
              ));
          videos.doc(docID).update({'Played': event.Played + 1});
        },
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Row(
            children: [
              Container(
                height: height * 0.1,
                width: width * 0.2,
                decoration: BoxDecoration(
                    image: DecorationImage(
                      image: new NetworkImage('${event.Thumbnail}'),
                      fit: BoxFit.cover,
                    ),
                    color: Colors.blue,
                    borderRadius: BorderRadius.all(Radius.circular(20))),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Container(
                  height: height * 0.1,
                  width: width * 0.7,
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '${event.title}',
                            style: TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                                fontWeight: FontWeight.bold),
                          ),
                          Text(
                            '${event.band}',
                            style: TextStyle(
                                color: Colors.white,
                                fontSize: 12,
                                fontWeight: FontWeight.normal),
                          ),
                          Row(
                            children: [
                              Padding(
                                padding: const EdgeInsets.all(4.0),
                                child: Container(
                                  decoration: BoxDecoration(
                                      color: Colors.white30,
                                      borderRadius: BorderRadius.all(
                                          Radius.circular(20))),
                                  child: Padding(
                                    padding: const EdgeInsets.all(4.0),
                                    child: Row(
                                      children: [
                                        Icon(
                                          Icons.remove_red_eye,
                                          color: Colors.white,
                                          size: 18.0,
                                        ),
                                        Padding(
                                          padding:
                                              const EdgeInsets.only(left: 20),
                                          child: Text('${event.Played}',
                                              style: TextStyle(
                                                  fontSize: 12,
                                                  color: Colors.white)),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                      GestureDetector(
                        onTap: () async {},
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: SizedBox(
                              height: 40,
                              width: 40,
                              child: Container(
                                  decoration: new BoxDecoration(
                                      color: Colors.white70,
                                      borderRadius: new BorderRadius.all(
                                          const Radius.circular(25))),
                                  child: const Icon(Icons.play_arrow))),
                        ),
                      ),
                    ],
                  ),
                ),
              )
            ],
          ),
        ));
  }
}
