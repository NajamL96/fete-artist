import 'dart:async';
import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart' as map;
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:lottie/lottie.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:video_player/video_player.dart';

class EventView extends StatefulWidget {
  const EventView(
      {Key? key,
      required this.Name,
      required this.Location,
      required this.duration,
      required this.image,
      required this.about,
      required this.time,
      required this.videoUrl,
      required this.docID,
      required this.LineUp,
      required this.GoingUsers})
      : super(key: key);
  final String Name;
  final String Location;
  final String duration;
  final String image;
  final String about;
  final String time;
  final String videoUrl;
  final String docID;
  final List LineUp;
  final List GoingUsers;

  @override
  State<EventView> createState() => _EventViewState();
}

class _EventViewState extends State<EventView> {
  map.GoogleMapController? mapController; //contrller for Google map
  Set<map.Marker> markers = Set(); //markers for google map
  map.LatLng showLocation = map.LatLng(27.7089427, 85.3086209);
  CollectionReference posts = FirebaseFirestore.instance.collection("Events");
  late VideoPlayerController _videoPlayerController;
  late Future _initializeVideoPlayer;
  String uid = FirebaseAuth.instance.currentUser!.uid;
  bool _isVideoPlaying = true;
  String? username;
  String? ImageUrl;

  @override
  void initState() {
    markers.add(map.Marker(
      //add marker on google map
      markerId: MarkerId(showLocation.toString()),
      position: showLocation, //position of marker
      infoWindow: InfoWindow(
        //popup info
        title: 'My Custom Title ',
        snippet: 'My Custom Subtitle',
      ),
      icon: BitmapDescriptor.defaultMarker, //Icon for Marker
    ));
    _fetchUserData();
    _videoPlayerController = VideoPlayerController.network(widget.videoUrl);
    _initializeVideoPlayer = _videoPlayerController.initialize();
    _videoPlayerController.play();
    _videoPlayerController.setLooping(true);
    super.initState();
  }

  void _fetchUserData() async {
    print('fetchWorking');
    try {
      await FirebaseFirestore.instance
          .collection('users')
          .doc('$uid')
          .get()
          .then((ds) {
        if (ds.exists) {
          setState(() {
            username = ds.data()?['userName'];
            ImageUrl = ds.data()?['PhotoUrl'];
          });
        }
      });
      print('fetchWorking1$username');
    } catch (e) {
      print('ErrorTT$e');
    }
  }

  @override
  void dispose() {
    _videoPlayerController.dispose();
    super.dispose();
  }

  void _pausePlayVideo() {
    _isVideoPlaying
        ? _videoPlayerController.pause()
        : _videoPlayerController.play();
    setState(() {
      _isVideoPlaying = !_isVideoPlaying;
    });
  }

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      resizeToAvoidBottomInset: false,
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        elevation: 0,
        backgroundColor: Colors.transparent,
        leading: InkWell(
          onTap: () {
            Navigator.pop(context);
          },
          child: Icon(
            Icons.arrow_back_ios,
            color: Colors.white,
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Container(
          color: Colors.white,
          child: Stack(
            children: [
              // Container(
              //   child: Image.asset('Assets/images/EventBackground.png'),
              // ),
              Container(
                color: Colors.black,
                height: height * 0.38,
                width: width,
                child: FutureBuilder(
                    future: _initializeVideoPlayer,
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.done) {
                        return GestureDetector(
                          onTap: () {
                            _pausePlayVideo();
                          },
                          child: Stack(
                            alignment: Alignment.center,
                            children: [
                              VideoPlayer(_videoPlayerController),
                              IconButton(
                                  onPressed: () {
                                    _pausePlayVideo();
                                  },
                                  icon: Icon(
                                    Icons.play_arrow,
                                    color: Colors.white
                                        .withOpacity(_isVideoPlaying ? 0 : 0.5),
                                    size: 60,
                                  ))
                            ],
                          ),
                        );
                      } else {
                        return Container(
                          alignment: Alignment.center,
                          child: Lottie.asset('Assets/images/Loading.json',
                              width: 100, height: 100, fit: BoxFit.cover),
                        );
                      }
                    }),
              ),
              Padding(
                padding: const EdgeInsets.only(top: 230.0),
                child: Container(
                  decoration: BoxDecoration(
                      color: HexColor('#2F251B'),
                      borderRadius: BorderRadius.only(
                        topRight: Radius.circular(40.0),
                        topLeft: Radius.circular(40.0),
                      )),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: EdgeInsets.only(left: 150),
                        width: width * 0.6,
                        child: Divider(
                          color: Colors.white,
                          thickness: 1,
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Container(
                          width: width,
                          child: Text(
                            widget.Name,
                            style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                                color: Colors.white),
                          ),
                        ),
                      ),
                      Row(children: [
                        Icon(
                          Icons.pin_drop,
                          color: Colors.white,
                        ),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Container(
                            width: width * 0.5,
                            child: Text(
                              widget.Location,
                              style:
                                  TextStyle(fontSize: 12, color: Colors.white),
                            ),
                          ),
                        ),
                      ]),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Row(
                          children: [
                            Container(
                              height: height * 0.1,
                              width: width * 0.17,
                              decoration: new BoxDecoration(
                                  color: HexColor('#483522'),
                                  borderRadius: new BorderRadius.all(
                                      Radius.circular(20))),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  SizedBox(
                                      height: 40,
                                      width: 40,
                                      child: Image.asset(
                                          'Assets/images/calender.png'))
                                ],
                              ),
                            ),
                            Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Container(
                                    child: Text(
                                      widget.duration,
                                      style: TextStyle(
                                          fontSize: 14, color: Colors.white),
                                    ),
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Container(
                                    child: Text(
                                      widget.time,
                                      style: TextStyle(
                                          fontSize: 14, color: Colors.white),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Container(
                            padding: EdgeInsets.only(left: 8),
                            height: height * 0.1,
                            width: width * 0.4,
                            child: Stack(
                              children: <Widget>[
                                widget.LineUp.length != 0
                                    ? SizedBox(
                                        height: 50,
                                        width: 50,
                                        child: widget.LineUp[0]['ImageUrl'] !=
                                                null
                                            ? CircleAvatar(
                                                radius: 100,
                                                backgroundImage: Image.network(
                                                        '${widget.LineUp[0]['ImageUrl']}')
                                                    as ImageProvider)
                                            : CircleAvatar(
                                                radius: 100,
                                                backgroundImage: AssetImage(
                                                  'Assets/images/user.png',
                                                )))
                                    : SizedBox(
                                        height: 50,
                                        width: 50,
                                        child: CircleAvatar(
                                            radius: 100,
                                            backgroundImage: AssetImage(
                                              'Assets/images/user.png',
                                            )),
                                      ),
                                Positioned(
                                  height: 50,
                                  width: 50,
                                  left: 40,
                                  //give the values according to your requirement
                                  child: CircleAvatar(
                                    radius: 100,
                                    backgroundImage: AssetImage(
                                      'Assets/images/Ellipse2.png',
                                    ),
                                  ),
                                ),
                                Positioned(
                                  height: 50,
                                  width: 50,
                                  left: 80,
                                  //give the values according to your requirement
                                  child: CircleAvatar(
                                    radius: 100,
                                    backgroundImage: AssetImage(
                                      'Assets/images/Ellipse3.png',
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.only(bottom: 20),
                            child: Text(
                              '${widget.LineUp.length} going',
                              style:
                                  TextStyle(fontSize: 12, color: Colors.white),
                            ),
                          ),
                        ],
                      ),
                      Padding(
                        padding: const EdgeInsets.only(left: 10),
                        child: SizedBox(
                          width: width * 0.9,
                          child: Divider(
                            color: Colors.white.withOpacity(0.5),
                            thickness: 1,
                          ),
                        ),
                      ),
                      widget.LineUp.length != 0
                          ? Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Padding(
                                  padding: const EdgeInsets.all(8),
                                  child: Text(
                                    'Festival Lineup',
                                    style: TextStyle(
                                        fontSize: 16,
                                        color: Colors.amber,
                                        fontWeight: FontWeight.bold),
                                  ),
                                ),
                                Container(
                                    height: height * 0.2,
                                    //width: width * 0.8,
                                    child: ListView.builder(
                                        shrinkWrap: true,
                                        scrollDirection: Axis.horizontal,
                                        itemCount: widget.LineUp.length,
                                        itemBuilder: (BuildContext context,
                                                int index) =>
                                            Card(
                                              elevation: 5,
                                              color: HexColor("#2F251B"),
                                              shape: RoundedRectangleBorder(
                                                  borderRadius:
                                                      BorderRadius.all(
                                                          Radius.circular(20))
                                                  //side: BorderSide(width: 5, color: Colors.green)
                                                  ),
                                              child: Column(
                                                children: [
                                                  SizedBox(
                                                    height: 70,
                                                    width: 70,
                                                    child: CircleAvatar(
                                                        radius: 100,
                                                        backgroundColor:
                                                            Colors.amber,
                                                        backgroundImage: widget
                                                                            .LineUp[
                                                                        index][
                                                                    'ImageUrl'] ==
                                                                null
                                                            ? AssetImage(
                                                                'Assets/images/user.png',
                                                              )
                                                            : Image.network(
                                                                    '${widget.LineUp[index]['ImageUrl']}')
                                                                as ImageProvider),
                                                  ),
                                                  SizedBox(
                                                    child: Padding(
                                                      padding:
                                                          const EdgeInsets.all(
                                                              8),
                                                      child: Text(
                                                        '${widget.LineUp[index]['username']}',
                                                        textAlign:
                                                            TextAlign.center,
                                                        style: TextStyle(
                                                          fontSize: 14,
                                                          color: Colors.white,
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ))),
                                Padding(
                                  padding: const EdgeInsets.only(left: 10),
                                  child: SizedBox(
                                    width: width * 0.9,
                                    child: Divider(
                                      color: Colors.white.withOpacity(0.5),
                                      thickness: 1,
                                    ),
                                  ),
                                ),
                              ],
                            )
                          : Padding(
                              padding: const EdgeInsets.only(left: 10),
                              child: SizedBox(
                                width: width * 0.9,
                                child: Divider(
                                  color: Colors.white.withOpacity(0.5),
                                  thickness: 1,
                                ),
                              ),
                            ),
                      Padding(
                        padding: const EdgeInsets.all(8),
                        child: Text(
                          'About This Event',
                          style: TextStyle(
                              fontSize: 16,
                              color: Colors.amber,
                              fontWeight: FontWeight.bold),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8),
                        child: Text(
                          widget.about,
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.white,
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(left: 10),
                        child: SizedBox(
                          width: width * 0.9,
                          child: Divider(
                            color: Colors.white.withOpacity(0.5),
                            thickness: 1,
                          ),
                        ),
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Padding(
                            padding: const EdgeInsets.all(8),
                            child: Text(
                              'Location',
                              style: TextStyle(
                                  fontSize: 16,
                                  color: Colors.amber,
                                  fontWeight: FontWeight.bold),
                            ),
                          ),
                          GestureDetector(
                            onTap: () async {
                              String appleUrl =
                                  'https://maps.apple.com/?saddr=&daddr=${showLocation.latitude},${showLocation.longitude}&directionsmode=driving';
                              String googleUrl =
                                  'https://www.google.com/maps/search/?api=1&query=${showLocation.latitude},${showLocation.longitude}';

                              if (Platform.isIOS) {
                                if (await canLaunchUrl(Uri.parse(appleUrl))) {
                                  await launchUrl(Uri.parse(appleUrl));
                                } else {
                                  if (await canLaunchUrl(
                                      Uri.parse(googleUrl))) {
                                    await launchUrl(Uri.parse(googleUrl));
                                  } else {
                                    throw 'Could not open the map.';
                                  }
                                }
                              } else {
                                if (await canLaunchUrl(Uri.parse(googleUrl))) {
                                  await launchUrl(Uri.parse(googleUrl));
                                } else {
                                  throw 'Could not open the map.';
                                }
                              }
                            },
                            child: Padding(
                              padding: const EdgeInsets.all(8),
                              child: Text(
                                'Get Directions',
                                style: TextStyle(
                                    fontSize: 16,
                                    color: Colors.amber,
                                    fontWeight: FontWeight.bold),
                              ),
                            ),
                          ),
                        ],
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Center(
                          child: Container(
                            height: height * 0.3,
                            width: width * 0.9,
                            decoration: new BoxDecoration(
                                color: HexColor('#483522'),
                                borderRadius:
                                    new BorderRadius.all(Radius.circular(30))),
                            child: GoogleMap(
                              //Map widget from google_maps_flutter package
                              zoomGesturesEnabled:
                                  true, //enable Zoom in, out on map
                              initialCameraPosition: CameraPosition(
                                //innital position in map
                                target: showLocation, //initial position
                                zoom: 10.0, //initial zoom level
                              ),
                              markers: markers, //markers to show on map
                              mapType: MapType.normal, //map type
                              onMapCreated: (controller) {
                                //method called when map is created
                                setState(() {
                                  mapController = controller;
                                });
                              },
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
