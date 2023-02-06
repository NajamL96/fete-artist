import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:country_list_pick/country_list_pick.dart';
import 'package:file_picker/file_picker.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:flutter/cupertino.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path/path.dart';

class CreateEvent extends StatefulWidget {
  const CreateEvent({Key? key, this.albumId, this.albumName}) : super(key: key);
  final albumId;
  final albumName;

  @override
  State<CreateEvent> createState() => _CreateEvent();
}

class _CreateEvent extends State<CreateEvent> {
  CollectionReference Albums = FirebaseFirestore.instance.collection("admins");
  final FirebaseAuth _auth = FirebaseAuth.instance;
  String dropdownvalue = 'Jan';
  String? Url;
  String? VideoUrl;
  var AlbumImage;
  bool loading = false;
  bool load = false;
  bool fileload = false;
  String? name;
  late String uid = FirebaseAuth.instance.currentUser!.uid;
  bool _isDataLoad = false;
  String? errorMessage;
  final items = [
    'Jan',
    'Feb',
    'Mar',
    'Apr',
    'May',
    'Jun',
    'Jul',
    'Aug',
    'Sep',
    'Oct',
    'Nov',
    'Dec'
  ];
  String? DropValue = 'Jan';
  final Dateitems = [
    '01',
    '02',
    '03',
    '04',
    '05',
    '06',
    '07',
    '08',
    '09',
    '10',
    '11',
    '12',
    '13',
    '14',
    '15',
    '16',
    '17',
    '18',
    '19',
    '20',
    '21',
    '22',
    '23',
    '24',
    '25',
    '26',
    '27',
    '28',
    '29',
    '30',
    '31',
  ];
  String? DateDropValue = '01';
  // List of items in our dropdown menu

  String countryName = "United Estates";
  final NameController = TextEditingController();
  final ArtistNameController = TextEditingController();
  final DurationController = TextEditingController();
  final AboutEventController = TextEditingController();
  final fullNameController = TextEditingController();
  final ageController = TextEditingController();
  final phoneNumberController = TextEditingController();
  final artistName = TextEditingController();
  TimeOfDay _timeOfDay = TimeOfDay(hour: 8, minute: 30);

  //MyCode
  final _formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    //first Email field
    final NameField = Padding(
      padding: const EdgeInsets.only(right: 20.0, left: 20.0, top: 20.0),
      child: Column(
        children: [
          const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Event Name',
                style: TextStyle(fontSize: 15, color: Colors.white),
              )),
          const SizedBox(height: 10),
          SizedBox(
            height: 44,
            child: TextFormField(
              style: TextStyle(color: Colors.white),
              controller: NameController,
              validator: (value) {
                if (value!.isEmpty) {
                  return ("Please Enter Name of Event");
                }
                // reg expression for email validation
                // if (!RegExp("^[a-zA-Z0-9+_.-]+@[a-zA-Z0-9.-]+.[a-z]")
                //     .hasMatch(value)) {
                //   return ("Please Enter a valid email");
                // }
                return null;
              },
              decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30.0),
                  ),
                  filled: true,
                  hintStyle: TextStyle(color: Colors.grey[300]),
                  fillColor: Color(0xff362C22)),
            ),
          ),
        ],
      ),
    );

    //Artistname
    final ArtistName = Padding(
      padding: const EdgeInsets.only(right: 20.0, left: 20.0, top: 20.0),
      child: Column(
        children: [
          const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Location of Event',
                style: TextStyle(fontSize: 15, color: Colors.white),
              )),
          const SizedBox(height: 10),
          SizedBox(
            height: 44,
            child: TextFormField(
              style: TextStyle(color: Colors.white),
              validator: (text) {
                if (text!.isEmpty) {
                  return "Location of Event is required";
                }
                return null;
              },
              controller: ArtistNameController,
              decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30.0),
                  ),
                  filled: true,
                  hintStyle: TextStyle(color: Colors.grey[300]),
                  fillColor: Color(0xff362C22)),
            ),
          ),
        ],
      ),
    );

    //Duration
    final EventDuration = Padding(
      padding: const EdgeInsets.only(right: 20.0, left: 20.0, top: 20.0),
      child: Column(
        children: [
          const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Duration of Event',
                style: TextStyle(fontSize: 15, color: Colors.white),
              )),
          const SizedBox(height: 10),
          SizedBox(
            height: 44,
            child: TextFormField(
              style: TextStyle(color: Colors.white),
              validator: (text) {
                if (text!.isEmpty) {
                  return "Duration of Event is required";
                }
                return null;
              },
              controller: DurationController,
              decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30.0),
                  ),
                  filled: true,
                  hintStyle: TextStyle(color: Colors.grey[300]),
                  fillColor: Color(0xff362C22)),
            ),
          ),
        ],
      ),
    );
    //AboutEvent
    final AboutEvent = Padding(
      padding: const EdgeInsets.only(right: 20.0, left: 20.0, top: 20.0),
      child: Column(
        children: [
          const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'About Event',
                style: TextStyle(fontSize: 15, color: Colors.white),
              )),
          const SizedBox(height: 10),
          SizedBox(
            height: 100,
            child: TextFormField(
              style: TextStyle(color: Colors.white),
              maxLines: 5,
              validator: (text) {
                if (text!.isEmpty) {
                  return "About Event is required";
                }
                return null;
              },
              controller: AboutEventController,
              decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30.0),
                  ),
                  filled: true,
                  hintStyle: TextStyle(color: Colors.grey[300]),
                  fillColor: Color(0xff362C22)),
            ),
          ),
        ],
      ),
    );

    void _showTimePicker() {
      showTimePicker(context: context, initialTime: TimeOfDay.now())
          .then((value) {
        setState(() {
          _timeOfDay = value!;
        });
      });
    }

    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return MaterialApp(
        builder: EasyLoading.init(),
        debugShowCheckedModeBanner: false,
        color: Colors.black,
        home: Scaffold(
            backgroundColor: Colors.black,
            body: Container(
              height: height,
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: AssetImage("Assets/images/AccountBackgroundImage.png"),
                  fit: BoxFit.cover,
                ),
              ),
              child: SingleChildScrollView(
                child: Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      SizedBox(
                        height: 70,
                        child: Align(
                            alignment: Alignment.bottomLeft,
                            child: IconButton(
                              iconSize: 32,
                              icon: const Icon(
                                Icons.arrow_back,
                                color: Colors.white,
                              ),
                              onPressed: () {
                                Navigator.pop(context);
                              },
                            )),
                      ),
                      const Padding(
                        padding: EdgeInsets.all(10.0),
                        child: SizedBox(
                          height: 50,
                          child: Align(
                            alignment: Alignment.bottomLeft,
                            child: Text(
                              'Create An Event',
                              style:
                                  TextStyle(color: Colors.white, fontSize: 20),
                            ),
                          ),
                        ),
                      ),
                      NameField,
                      ArtistName,
                      EventDuration,
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Column(
                              children: [
                                Text(
                                  "Select Month",
                                  style: TextStyle(
                                      fontSize: 12,
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold),
                                ),
                                Container(
                                  width:
                                      MediaQuery.of(context).size.width * 0.2,
                                  height:
                                      MediaQuery.of(context).size.height * 0.05,
                                  margin: EdgeInsets.all(6),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(8),
                                    border: Border.all(
                                        color: Colors.white, width: 0.8),
                                  ),
                                  child: Padding(
                                    padding: const EdgeInsets.only(
                                        left: 6, bottom: 6),
                                    child: DropdownButtonHideUnderline(
                                      child: DropdownButton<String>(
                                          hint: Text('Please choose a Month'),
                                          value: DropValue,
                                          iconSize: 23,
                                          icon: Icon(
                                            Icons.arrow_drop_down,
                                            color: Colors.amber,
                                          ),
                                          isExpanded: true,
                                          items:
                                              items.map(buildMenuItem).toList(),
                                          onChanged: (value) {
                                            validator:
                                            (value) => value == null
                                                ? 'field required'
                                                : null;
                                            setState(
                                                () => this.DropValue = value);
                                          }),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            Column(
                              children: [
                                Text(
                                  "Select Date",
                                  style: TextStyle(
                                      fontSize: 12,
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold),
                                ),
                                Container(
                                  width:
                                      MediaQuery.of(context).size.width * 0.2,
                                  height:
                                      MediaQuery.of(context).size.height * 0.05,
                                  margin: EdgeInsets.all(6),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(8),
                                    border: Border.all(
                                        color: Colors.white, width: 0.8),
                                  ),
                                  child: Padding(
                                    padding: const EdgeInsets.only(
                                        left: 6, bottom: 6),
                                    child: DropdownButtonHideUnderline(
                                      child: DropdownButton<String>(
                                          hint: Text('Please choose a Date'),
                                          value: DateDropValue,
                                          iconSize: 23,
                                          icon: Icon(
                                            Icons.arrow_drop_down,
                                            color: Colors.amber,
                                          ),
                                          isExpanded: true,
                                          items: Dateitems.map(buildMenuItem)
                                              .toList(),
                                          onChanged: (value) {
                                            validator:
                                            (value) => value == null
                                                ? 'field required'
                                                : null;
                                            setState(() =>
                                                this.DateDropValue = value);
                                          }),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      Align(
                        alignment: Alignment.bottomCenter,
                        child: FractionallySizedBox(
                          widthFactor: 0.4,
                          child: SizedBox(
                              height: 50.0,
                              child: OutlinedButton(
                                onPressed: _showTimePicker,
                                child: Text(
                                  'Pick Event Time',
                                  style: TextStyle(color: Colors.black),
                                ),
                                style: OutlinedButton.styleFrom(
                                  backgroundColor: Colors.amber,
                                  shape: StadiumBorder(),
                                ),
                              )),
                        ),
                      ),
                      Text(_timeOfDay.format(context).toString()),
                      AboutEvent,
                      const SizedBox(
                        height: 50,
                      ),
                      AlbumImage != null
                          ? Container(
                              height: height * 0.25,
                              width: width * 0.8,
                              decoration: BoxDecoration(
                                  borderRadius:
                                      BorderRadius.all(Radius.circular(10))),
                              child: Image.file(AlbumImage!, fit: BoxFit.cover),
                            )
                          : GestureDetector(
                              onTap: () {
                                pickImage();
                                setState(() {
                                  load = true;
                                });
                              },
                              child: Container(
                                  height: height * 0.25,
                                  width: width * 0.8,
                                  decoration: BoxDecoration(
                                      color: Colors.black,
                                      borderRadius: BorderRadius.all(
                                          Radius.circular(10))),
                                  child: Center(
                                    child: Text(
                                      "Tap to Add Video Thumbnail",
                                      style: TextStyle(color: Colors.white),
                                    ),
                                  )),
                            ),
                      const SizedBox(
                        height: 50,
                      ),
                      fileload == false
                          ? GestureDetector(
                              onTap: () {
                                pickVideo();
                                print("clicked");
                                setState(() {
                                  load = true;
                                });
                              },
                              child: Container(
                                  height: height * 0.1,
                                  width: width * 0.8,
                                  decoration: BoxDecoration(
                                      // border: Border.all(
                                      //   color: Colors.transparent,
                                      // ),
                                      // image: DecorationImage(
                                      //   image: new NetworkImage(Url!),
                                      //   fit: BoxFit.cover,
                                      // ),
                                      color: Colors.black,
                                      borderRadius: BorderRadius.all(
                                          Radius.circular(10))),
                                  child: Center(
                                      child: name == null
                                          ? Text(
                                              "Tap to Add Video",
                                              style: TextStyle(
                                                  color: Colors.white),
                                            )
                                          : Text(
                                              name!,
                                              style: TextStyle(
                                                  color: Colors.white),
                                            ))),
                            )
                          : CircularProgressIndicator(),
                      const SizedBox(
                        height: 50,
                      ),
                      load != true
                          ? Align(
                              alignment: Alignment.bottomCenter,
                              child: FractionallySizedBox(
                                widthFactor: 0.9,
                                child: SizedBox(
                                    height: 50.0,
                                    child: OutlinedButton(
                                      onPressed: () {
                                        if (_formKey.currentState!.validate()) {
                                          if (Url != null && VideoUrl != null) {
                                            postDetailsToFirestore(context);
                                          } else {
                                            Fluttertoast.showToast(
                                                msg:
                                                    "Complete the requirements");
                                          }
                                        }
                                      },
                                      child: Text(
                                        'Post Song',
                                        style: TextStyle(color: Colors.white),
                                      ),
                                      style: OutlinedButton.styleFrom(
                                        backgroundColor: Colors.amber,
                                        shape: StadiumBorder(),
                                      ),
                                    )),
                              ),
                            )
                          : CircularProgressIndicator(),
                      SizedBox(
                        height: 30,
                      )
                    ],
                  ),
                ),
              ),
            )));
  }

  Future pickImage() async {
    // try {
    final image = await ImagePicker().pickImage(source: ImageSource.gallery);
    final fileName = File(image!.path);

    var ImageId = DateTime.now();
    setState(() {
      AlbumImage = fileName;
    });

    final ref = FirebaseStorage.instance
        .ref()
        .child('VideoImages')
        .child('$ImageId' + '.jpg');
    await ref.putFile(fileName);
    Url = await ref.getDownloadURL();
    print("WTF $Url");
    if (mounted) {
      setState(() {
        load = false;
      });
    }

    if (fileName == null) return;
  }

  Future pickVideo() async {
    // try {
    final image = await ImagePicker().pickVideo(source: ImageSource.gallery);

    final fileName = File(image!.path);

    print(image.name);

    var ImageId = DateTime.now();

    final ref = FirebaseStorage.instance
        .ref()
        .child('Videos')
        .child('$ImageId' + '.jpg');
    await ref.putFile(fileName);
    VideoUrl = await ref.getDownloadURL();
    print("WTF $Url");
    if (mounted) {
      setState(() {
        load = false;
        name = image.name;
      });
    }
  }

  postDetailsToFirestore(BuildContext context) async {
    FirebaseFirestore firebaseFirestore = FirebaseFirestore.instance;
    User? user = _auth.currentUser;

    var Date = DateTime.now();
    List emptyList = [];

    await firebaseFirestore
        .collection("Events")
        .doc()
        .set({
          'GoingUser': emptyList,
          'LineUp': emptyList,
          'Month': DropValue,
          'about': AboutEventController.text,
          'date': DateDropValue,
          'duration': DurationController.text,
          'location': ArtistNameController.text,
          'name': NameController.text,
          'time': _timeOfDay.format(context).toString(),
          'adminID': uid,
          'videoUrl': VideoUrl,
          'imageUrl': Url,
        })
        .then((value) => {
              Navigator.pop(context),
            })
        .catchError((error) => print("Failed to add user: $error"));
  }

  DropdownMenuItem<String> buildMenuItem(String item) => DropdownMenuItem(
        value: item,
        child: Text(
          item,
          style: const TextStyle(
              fontWeight: FontWeight.bold, fontSize: 20, color: Colors.amber),
        ),
      );
}
