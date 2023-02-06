import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:country_list_pick/country_list_pick.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:flutter/cupertino.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path/path.dart';

class createAlbum extends StatefulWidget {
  const createAlbum({Key? key}) : super(key: key);

  @override
  State<createAlbum> createState() => _createAlbum();
}

class _createAlbum extends State<createAlbum> {
  CollectionReference Albums = FirebaseFirestore.instance.collection("admins");
  final FirebaseAuth _auth = FirebaseAuth.instance;
  String dropdownvalue = 'Male';
  String? Url;
  var AlbumImage;
  bool loading = false;
  bool load = false;
  late String uid = FirebaseAuth.instance.currentUser!.uid;
  bool _isDataLoad = false;
  String? errorMessage;
  // List of items in our dropdown menu
  var items = [
    'Male',
    'Female',
  ];
  String countryName = "United Estates";
  final emailController = TextEditingController();
  final usernameController = TextEditingController();
  final passwordController = TextEditingController();
  final fullNameController = TextEditingController();
  final ageController = TextEditingController();
  final phoneNumberController = TextEditingController();
  final artistName = TextEditingController();
  int selected = 0;
  late String AlbumType;

  Widget customRadio(String text, int index) {
    return ElevatedButton(
      style: ButtonStyle(
        backgroundColor: MaterialStateProperty.all<Color>(Colors.black),
      ),
      onPressed: () {
        setState(() {
          selected = index;
        });
      },
      child: Text(
        text,
        style: TextStyle(
          color: (selected == index) ? Colors.amber : Colors.white,
        ),
      ),
      // shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      // borderSide: BorderSide(
      //   color: (selectedInsurance == index) ? Colors.green : Colors.blueGrey,
      // ),
    );
  }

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
                'Album Name',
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
                  return ("Please Enter Your Email");
                }
                // reg expression for email validation
                if (!RegExp("^[a-zA-Z0-9+_.-]+@[a-zA-Z0-9.-]+.[a-z]")
                    .hasMatch(value)) {
                  return ("Please Enter a valid email");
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

    //Username
    final Username = Padding(
      padding: const EdgeInsets.only(right: 20.0, left: 20.0, top: 20.0),
      child: Column(
        children: [
          const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Username',
                style: TextStyle(fontSize: 15, color: Colors.white),
              )),
          const SizedBox(height: 10),
          SizedBox(
            height: 44,
            child: TextFormField(
              style: TextStyle(color: Colors.white),
              validator: (text) {
                if (text!.isEmpty) {
                  return "UserName is required";
                }
                return null;
              },
              controller: usernameController,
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

    //Password

    final date = Padding(
      padding: const EdgeInsets.only(right: 20.0, left: 20.0, top: 20.0),
      child: Column(
        children: [
          const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Password',
                style: TextStyle(fontSize: 15, color: Colors.white),
              )),
          const SizedBox(height: 10),
          SizedBox(
            height: 44,
            child: TextFormField(
              style: TextStyle(color: Colors.white),
              obscureText: true,
              controller: passwordController,
              validator: (text) {
                if (text!.isEmpty) {
                  return "Password is required";
                } else if (text.length < 6) {
                  return "Your password length should greater than 6";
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

    //Fullname
    final Fullname = Padding(
      padding: const EdgeInsets.only(right: 20.0, left: 20.0, top: 20.0),
      child: Column(
        children: [
          const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Full Name',
                style: TextStyle(fontSize: 15, color: Colors.white),
              )),
          const SizedBox(height: 10),
          SizedBox(
            height: 44,
            child: TextFormField(
              style: TextStyle(color: Colors.white),
              validator: (text) {
                if (text!.isEmpty) {
                  return "FullName is required";
                }
                return null;
              },
              controller: fullNameController,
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

    //Age
    final Age = Padding(
      padding: const EdgeInsets.only(right: 20.0, left: 20.0, top: 20.0),
      child: Column(
        children: [
          const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Age',
                style: TextStyle(fontSize: 15, color: Colors.white),
              )),
          const SizedBox(height: 10),
          SizedBox(
            height: 44,
            child: TextFormField(
              style: TextStyle(color: Colors.white),
              validator: (text) {
                if (text!.isEmpty) {
                  return "Age is required";
                }
                return null;
              },
              controller: ageController,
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

    //Gender

    final Gender = Padding(
      padding: const EdgeInsets.only(right: 20.0, left: 20.0, top: 20.0),
      child: Column(
        children: [
          const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Gender',
                style: TextStyle(fontSize: 15, color: Colors.white),
              )),
          const SizedBox(height: 10),
          Container(
            decoration: const BoxDecoration(
                color: Color(0xff362C22),
                borderRadius: BorderRadius.all(Radius.circular(20))),
            height: 44,
            child: Padding(
              padding: const EdgeInsets.only(left: 10, right: 10),
              child: Theme(
                data: Theme.of(context).copyWith(canvasColor: Colors.black),
                child: DropdownButtonFormField(
                  style: const TextStyle(color: Colors.white),
                  // Initial Value
                  value: dropdownvalue,

                  // Down Arrow Icon
                  icon: const Icon(Icons.keyboard_arrow_down),

                  // Array list of items
                  items: items.map((String items) {
                    return DropdownMenuItem(
                      value: items,
                      child: Text(items),
                    );
                  }).toList(),
                  // After selecting the desired option,it will
                  // change button value to selected value
                  onChanged: (String? newValue) {
                    setState(() {
                      dropdownvalue = newValue!;
                    });
                  },
                ),
              ),
            ),
          ),
        ],
      ),
    );

    //Country
    final Country = Padding(
      padding: const EdgeInsets.only(right: 20.0, left: 20.0, top: 20.0),
      child: Column(
        children: [
          const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Country',
                style: TextStyle(fontSize: 15, color: Colors.white),
              )),
          const SizedBox(height: 10),
          Container(
            decoration: const BoxDecoration(
                color: Color(0xff362C22),
                borderRadius: BorderRadius.all(Radius.circular(20))),
            height: 44,
            width: 500,
            child: CountryListPick(
                appBar: AppBar(
                  backgroundColor: Colors.deepPurple,
                  title: const Text('Pick your country'),
                ),
                theme: CountryTheme(
                    labelColor: Colors.black,
                    alphabetSelectedTextColor: Colors.white,
                    isShowFlag: true,
                    isShowTitle: true,
                    isShowCode: false,
                    alphabetTextColor: Colors.white,
                    searchHintText: "Pick Country"),
                onChanged: (Code) {
                  countryName = Code?.name ?? "";
                },
                // Whether to allow the widget to set a custom UI overlay
                useUiOverlay: true,
                // Whether the country list should be wrapped in a SafeArea
                useSafeArea: true),
          ),
        ],
      ),
    );
    Widget _buildAlbumType() {
      return Container(
          padding: EdgeInsets.fromLTRB(10, 2, 10, 2),
          // decoration: BoxDecoration(
          //     borderRadius: BorderRadius.circular(5),
          //     border: Border.all(color: Colors.amber)),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              customRadio("Pop", 1),
              SizedBox(
                width: 20,
              ),
              customRadio("Jazz", 2),
              SizedBox(
                width: 20,
              ),
              customRadio("Classic", 3),
            ],
          ));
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
                              'Create Album',
                              style:
                                  TextStyle(color: Colors.white, fontSize: 20),
                            ),
                          ),
                        ),
                      ),
                      NameField,
                      const SizedBox(
                        height: 50,
                      ),
                      AlbumImage != null
                          ? Container(
                              height: height * 0.25,
                              width: width * 0.8,
                              decoration: BoxDecoration(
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
                                    child: Text(
                                      "Tap to Add Album Picture",
                                      style: TextStyle(color: Colors.white),
                                    ),
                                  )),
                            ),
                      const SizedBox(
                        height: 50,
                      ),
                      _buildAlbumType(),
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
                                        postDetailsToFirestore(context);
                                      },
                                      child: Text(
                                        'Create ALbum',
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
        .child('AlbumImages')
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

  postDetailsToFirestore(BuildContext context) async {
    FirebaseFirestore firebaseFirestore = FirebaseFirestore.instance;
    User? user = _auth.currentUser;

    if (selected == 1) {
      AlbumType = "Pop";
    } else if (selected == 2) {
      AlbumType = "Jazz";
    } else if (selected == 3) {
      AlbumType = "Classic";
    }

    var Date = DateTime.now();

    await firebaseFirestore
        .collection("artists")
        .doc(uid)
        .collection("Albums")
        .doc()
        .set({
          'albumImage': Url,
          'date': Date,
          'title': emailController.text,
          'ArtistID': uid,
          'AlbumType': AlbumType,
        })
        .then((value) => {
              Navigator.pop(context),
            })
        .catchError((error) => print("Failed to add user: $error"));
  }
}
