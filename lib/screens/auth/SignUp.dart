import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:country_list_pick/country_list_pick.dart';
import 'package:fete_artist/model/Model/ArtistModel.dart';
import 'package:fete_artist/model/Model/user_model.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:image_picker/image_picker.dart';

import 'DecideScreen.dart';

class SignUp extends StatefulWidget {
  const SignUp({Key? key}) : super(key: key);

  @override
  State<SignUp> createState() => _SignUpState();
}

class _SignUpState extends State<SignUp> {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  String dropdownvalue = 'Male';
  bool loading = false;
  bool _isDataLoad = false;
  String? errorMessage;
  late String uid = FirebaseAuth.instance.currentUser!.uid;
  // List of items in our dropdown menu
  var items = [
    'Male',
    'Female',
  ];
  var UserImage;
  String? Url;
  String countryName = "United Estates";
  final emailController = TextEditingController();
  final usernameController = TextEditingController();
  final passwordController = TextEditingController();
  final fullNameController = TextEditingController();
  final AboutController = TextEditingController();
  final OccupationController = TextEditingController();
  final ageController = TextEditingController();
  final phoneNumberController = TextEditingController();
  final artistName = TextEditingController();

  //MyCode
  final _formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    //first Email field
    final EmailField = Padding(
      padding: const EdgeInsets.only(right: 20.0, left: 20.0, top: 20.0),
      child: Column(
        children: [
          const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Email Address',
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

    final Password = Padding(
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
                'Name',
                style: TextStyle(fontSize: 15, color: Colors.white),
              )),
          const SizedBox(height: 10),
          SizedBox(
            height: 44,
            child: TextFormField(
              style: TextStyle(color: Colors.white),
              validator: (text) {
                if (text!.isEmpty) {
                  return "Name is required";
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

    //About
    final About = Padding(
      padding: const EdgeInsets.only(right: 20.0, left: 20.0, top: 20.0),
      child: Column(
        children: [
          const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'About',
                style: TextStyle(fontSize: 15, color: Colors.white),
              )),
          const SizedBox(height: 10),
          SizedBox(
            height: 100,
            child: TextFormField(
              maxLines: 5,
              style: TextStyle(color: Colors.white),
              validator: (text) {
                if (text!.isEmpty) {
                  return "About is required";
                }
                return null;
              },
              controller: AboutController,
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

    //Occupation
    final Occupation = Padding(
      padding: const EdgeInsets.only(right: 20.0, left: 20.0, top: 20.0),
      child: Column(
        children: [
          const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Occupation',
                style: TextStyle(fontSize: 15, color: Colors.white),
              )),
          const SizedBox(height: 10),
          SizedBox(
            height: 60,
            child: TextFormField(
              maxLines: 5,
              style: TextStyle(color: Colors.white),
              validator: (text) {
                if (text!.isEmpty) {
                  return "Occupation is required";
                }
                return null;
              },
              controller: OccupationController,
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
              keyboardType: TextInputType.number,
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
                initialSelection: 'US',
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
                              'Create Account',
                              style:
                                  TextStyle(color: Colors.white, fontSize: 20),
                            ),
                          ),
                        ),
                      ),
                      const Padding(
                        padding: EdgeInsets.all(10.0),
                        child: SizedBox(
                          height: 50,
                          child: Align(
                            alignment: Alignment.bottomLeft,
                            child: Text(
                              'Tap to Add Profile Picture',
                              style:
                                  TextStyle(color: Colors.white, fontSize: 14),
                            ),
                          ),
                        ),
                      ),
                      SizedBox(
                        height: 10,
                      ),
                      GestureDetector(
                        onTap: () {
                          pickImage();
                        },
                        child: CircleAvatar(
                          radius: 73,
                          backgroundColor: Colors.black,
                          child: ClipOval(
                            child: new SizedBox(
                              width: 125,
                              height: 125,
                              child: (UserImage != null)
                                  ? Image.file(UserImage!, fit: BoxFit.cover)
                                  : Image.asset("Assets/images/Avatar.png"),
                            ),
                          ),
                        ),
                      ),
                      EmailField,
                      //Username,
                      Password,
                      Fullname,
                      About,
                      Occupation,

                      Age,
                      Gender,
                      Country,
                      Padding(
                        padding:
                            const EdgeInsets.only(top: 20, left: 20, right: 20),
                        child: Align(
                          alignment: Alignment.bottomCenter,
                          child: RichText(
                            textAlign: TextAlign.center,
                            text: const TextSpan(
                              text:
                                  'By creating an account, you agree to Fete’s ',
                              style: TextStyle(fontSize: 8),
                              children: <TextSpan>[
                                TextSpan(
                                    text: 'Terms & Conditions',
                                    style: TextStyle(
                                        fontSize: 8,
                                        fontWeight: FontWeight.normal)),
                                TextSpan(text: ' and '),
                                TextSpan(
                                    text: 'Privacy Policy',
                                    style:
                                        TextStyle(fontWeight: FontWeight.bold)),
                              ],
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(
                        height: 50,
                      ),
                      Align(
                        alignment: Alignment.bottomCenter,
                        child: FractionallySizedBox(
                          widthFactor: 0.9,
                          child: SizedBox(
                              height: 50.0,
                              child: OutlinedButton(
                                onPressed: () {
                                  if (Url != null) {
                                    signUp(emailController.text,
                                        passwordController.text, context);
                                  } else {
                                    Fluttertoast.showToast(
                                        msg: 'Add Profile Picture');
                                  }
                                },
                                child: const Text(
                                  'Create Account',
                                  style: TextStyle(color: Colors.white),
                                ),
                                style: OutlinedButton.styleFrom(
                                  backgroundColor: Colors.amber,
                                  shape: const StadiumBorder(),
                                ),
                              )),
                        ),
                      ),
                      const SizedBox(
                        height: 30,
                      )
                    ],
                  ),
                ),
              ),
            )));
  }

  Future<void> signUp(
      String email, String password, BuildContext context) async {
    if (_formKey.currentState!.validate()) {
      try {
        await _auth
            .createUserWithEmailAndPassword(email: email, password: password)
            .then((value) => {
                  postDetailsToFirestore(),
                })
            .catchError((e) {
          Fluttertoast.showToast(msg: e!.message);
        });
        //Fluttertoast.showToast(msg: "Account Creation was Successful!");
        // ignore: use_build_context_synchronously
        Navigator.push(context,
            MaterialPageRoute(builder: (context) => const DecideScreen()));
      } on FirebaseAuthException catch (error) {
        switch (error.code) {
          case "invalid-email":
            errorMessage = "Your email address appears to be malformed.";

            break;
          case "wrong-password":
            errorMessage = "Your password is wrong.";

            break;
          case "user-not-found":
            errorMessage = "User with this email doesn't exist.";

            break;
          case "user-disabled":
            errorMessage = "User with this email has been disabled.";

            break;
          case "too-many-requests":
            errorMessage = "Too many requests";

            break;
          case "operation-not-allowed":
            errorMessage = "Signing in with Email and Password is not enabled.";

            break;
          default:
            errorMessage = "An undefined Error happened.";
        }
        Fluttertoast.showToast(msg: errorMessage!);
      }
    }
  }

  postDetailsToFirestore() async {
    FirebaseFirestore firebaseFirestore = FirebaseFirestore.instance;
    User? user = _auth.currentUser;

    ArtistModel artistModel = ArtistModel();
    setState(() {
      loading = false;
    });
    artistModel.artistID = user!.uid;
    artistModel.following = [];
    artistModel.imageUrl = Url;
    artistModel.name = fullNameController.text;
    artistModel.email = emailController.text;
    artistModel.about = AboutController.text;
    artistModel.occupation = OccupationController.text;
    artistModel.age = ageController.text;
    artistModel.country = countryName;
    artistModel.gender = dropdownvalue;
    artistModel.listeners = [];
    artistModel.streams = 0;

    await firebaseFirestore
        .collection("artists")
        .doc(user.uid)
        .set(artistModel.toMap());

    Fluttertoast.showToast(msg: "Artist Account created successfully :) ");
  }

  Future pickImage() async {
    final image = await ImagePicker().pickImage(source: ImageSource.gallery);
    final fileName = File(image!.path);
    var timestamp = DateTime.now();
    setState(() {
      UserImage = fileName;
    });
    final ref = FirebaseStorage.instance
        .ref()
        .child('usersImages')
        .child('${timestamp}' + '.jpg');
    await ref.putFile(UserImage!);
    Url = await ref.getDownloadURL();

    if (UserImage == null) return;
  }
}
