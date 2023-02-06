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

class PostSong extends StatefulWidget {
  const PostSong({Key? key, this.albumId, this.albumName}) : super(key: key);
  final albumId;
  final albumName;

  @override
  State<PostSong> createState() => _PostSong();
}

class _PostSong extends State<PostSong> {
  CollectionReference Albums = FirebaseFirestore.instance.collection("admins");
  final FirebaseAuth _auth = FirebaseAuth.instance;
  String dropdownvalue = 'Male';
  String? Url;
  String? soundUrl;
  var AlbumImage;
  bool loading = false;
  bool load = false;
  bool fileload = false;
  String? name;
  late String uid = FirebaseAuth.instance.currentUser!.uid;
  bool _isDataLoad = false;
  String? errorMessage;
  // List of items in our dropdown menu

  String countryName = "United Estates";
  final emailController = TextEditingController();
  final ArtistNameController = TextEditingController();
  final passwordController = TextEditingController();
  final fullNameController = TextEditingController();
  final ageController = TextEditingController();
  final phoneNumberController = TextEditingController();
  final artistName = TextEditingController();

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
                'Song Name',
                style: TextStyle(fontSize: 15, color: Colors.white),
              )),
          const SizedBox(height: 10),
          SizedBox(
            height: 44,
            child: TextFormField(
              style: TextStyle(color: Colors.white),
              controller: emailController,
              validator: (value) {
                if (value!.isEmpty) {
                  return ("Please Enter Name of Song");
                }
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
                'Artist Name',
                style: TextStyle(fontSize: 15, color: Colors.white),
              )),
          const SizedBox(height: 10),
          SizedBox(
            height: 44,
            child: TextFormField(
              style: TextStyle(color: Colors.white),
              validator: (text) {
                if (text!.isEmpty) {
                  return "Artist Name is required";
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
                              'Post a Song',
                              style:
                                  TextStyle(color: Colors.white, fontSize: 20),
                            ),
                          ),
                        ),
                      ),
                      NameField,
                      ArtistName,
                      const SizedBox(
                        height: 50,
                      ),
                      AlbumImage != null
                          ? Container(
                              height: height * 0.25,
                              width: width * 0.8,
                              decoration: const BoxDecoration(
                                  // border: Border.all(
                                  //   color: Colors.transparent,
                                  // ),
                                  // image: DecorationImage(
                                  //   image: new NetworkImage(Url!),
                                  //   fit: BoxFit.cover,
                                  // ),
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
                                  decoration: const BoxDecoration(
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
                                  child: const Center(
                                    child: Text(
                                      "Tap to Add Song Picture",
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
                                pickSong();
                                print("clicked");
                                setState(() {
                                  load = true;
                                });
                              },
                              child: Container(
                                  height: height * 0.1,
                                  width: width * 0.8,
                                  decoration: const BoxDecoration(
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
                                          ? const Text(
                                              "Tap to Add Song ",
                                              style: TextStyle(
                                                  color: Colors.white),
                                            )
                                          : Text(
                                              name!,
                                              style: const TextStyle(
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
                                          if (Url != null && soundUrl != null) {
                                            postDetailsToFirestore(context);
                                          } else {
                                            Fluttertoast.showToast(
                                                msg:
                                                    "Complete the requirements");
                                          }
                                        }
                                      },
                                      style: OutlinedButton.styleFrom(
                                        backgroundColor: Colors.amber,
                                        shape: StadiumBorder(),
                                      ),
                                      child: const Text(
                                        'Post Song',
                                        style: TextStyle(color: Colors.white),
                                      ),
                                    )),
                              ),
                            )
                          : const CircularProgressIndicator(),
                      const SizedBox(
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
        .child('SongImages')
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

  Future pickSong() async {
    // try {
    FilePickerResult? result = await FilePicker.platform.pickFiles();

    print("something");

    if (result != null) {
      PlatformFile file = result.files.first;
      final fileName = File(file.path!);

      print("somethings${file}");
      print(file.bytes);
      print(file.size);
      print(file.extension);
      print(file.path);
      final ref = FirebaseStorage.instance
          .ref()
          .child('Songs')
          .child('${file.name}' + '${file.extension}');
      await ref.putFile(fileName);
      soundUrl = await ref.getDownloadURL();
      if (mounted) {
        setState(() {
          load = false;
          name = file.name;
        });
      }
    } else {
      // User canceled the picker
    }

    // var SongId = DateTime.now();
    // setState(() {
    //   AlbumImage = fileName;
    // });

    // final ref = FirebaseStorage.instance
    //     .ref()
    //     .child('SongImages')
    //     .child('$SongId' + '.jpg');
    // await ref.putFile(fileName);
    // Url = await ref.getDownloadURL();
    // print("WTF $Url");
    // if (mounted) {
    //   setState(() {
    //     load = false;
    //   });
    // }

    // if (fileName == null) return;
  }

  postDetailsToFirestore(BuildContext context) async {
    FirebaseFirestore firebaseFirestore = FirebaseFirestore.instance;
    User? user = _auth.currentUser;

    var Date = DateTime.now();
    List fav = [];
    String songID = DateTime.now().microsecondsSinceEpoch.toString();
    await firebaseFirestore
        .collection("Songs")
        .doc(songID)
        .set({
          'Favorites': fav,
          'Played': 0,
          'album': widget.albumName,
          'albumID': widget.albumId,
          'artistID': uid,
          'band': ArtistNameController.text,
          'sound': soundUrl,
          'soundImage': Url,
          'songID': songID,
          'title': emailController.text
        })
        .then((value) => {
              Navigator.pop(context),
            })
        .catchError((error) => print("Failed to add user: $error"));
  }
}
