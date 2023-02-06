import 'package:carousel_slider/carousel_slider.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:fete_artist/model/Model/user_model.dart';
import 'package:fete_artist/screens/auth/Login.dart';
import 'package:fete_artist/screens/auth/SignUp.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_facebook_auth/flutter_facebook_auth.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class Welcome extends StatefulWidget {
  const Welcome({Key? key}) : super(key: key);

  @override
  State<Welcome> createState() => _WelcomeState();
}

class _WelcomeState extends State<Welcome> {
  String? userEmail;
  String? UserID;
  Map _userObj = {};
  int activeIndex = 0;
  List<String> imagelist = [
    "Assets/icons/Discover.png",
    "Assets/icons/Curated.png",
    "Assets/icons/Capture.png",
  ];

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      body: Container(
          decoration: const BoxDecoration(
            image: DecorationImage(
              image: ExactAssetImage('Assets/images/feteBackground.jpg'),
              fit: BoxFit.cover,
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(
                height: height * 0.2,
              ),
              Text(
                "Fete For Artist",
                style: TextStyle(
                    color: Colors.amber,
                    fontSize: 25,
                    fontWeight: FontWeight.bold),
              ),
              SizedBox(
                height: 10,
              ),
              CarouselSlider(
                items: imagelist
                    .map(
                      (e) => Stack(
                        fit: StackFit.expand,
                        children: [
                          Image.asset(
                            e,
                            fit: BoxFit.cover,
                          ),
                        ],
                      ),
                    )
                    .toList(),
                options: CarouselOptions(
                    autoPlay: true,
                    enableInfiniteScroll: false,
                    enlargeCenterPage: true,
                    height: 180,
                    onPageChanged: ((index, reason) => setState(
                          (() => activeIndex = index),
                        ))),
              ),
              buildIndicator(),
              const SizedBox(
                height: 20,
              ),
              GestureDetector(
                onTap: (() => Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => SignUp()),
                    )),
                child: Container(
                  width: width * 0.8,
                  height: height * 0.05,
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(30),
                      /*image: DecorationImage(
                        image: AssetImage(
                            'img/loginbtn.png'
                        ),
                        fit: BoxFit.cover,
                      )*/
                      color: Colors.amber),
                  child: Center(
                    child: Text(
                      'Create Artist Account',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.normal,
                        color: Colors.black,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(
                height: 20,
              ),
              GestureDetector(
                onTap: (() => Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => Login()),
                    )),
                child: Container(
                  width: width * 0.8,
                  height: height * 0.05,
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(30),
                      border: Border.all(color: Colors.white)

                      /*image: DecorationImage(
                        image: AssetImage(
                            'img/loginbtn.png'
                        ),
                        fit: BoxFit.cover,
                      )*/
                      //color: Colors.amber
                      ),
                  child: Center(
                    child: Text(
                      'I already have an account',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.normal,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(
                height: 20,
              ),
            ],
          )),
    );
  }

  Future signInWithFacebook() async {
    // Trigger the sign-in flow
    final LoginResult loginResult = await FacebookAuth.instance
        .login(permissions: ['email', 'public_profile']);

    // Create a credential from the access token
    final OAuthCredential facebookAuthCredential =
        FacebookAuthProvider.credential(loginResult.accessToken!.token);

    final userData = await FacebookAuth.instance.getUserData();

    userEmail = userData['email'];

    // Once signed in, return the UserCredential
    FirebaseAuth.instance.signInWithCredential(facebookAuthCredential);

    //notifyListeners();

    print("Email${userData}");
    final FirebaseAuth _auth = FirebaseAuth.instance;
    // calling our firestore
    // calling our user model
    // sedning these values

    FirebaseFirestore firebaseFirestore = FirebaseFirestore.instance;
    User? user = _auth.currentUser;

    //UserID = user!.uid;

    UserModel userModel = UserModel();

    print("objectuser${user}");

    userModel.email = userData['email'];
    userModel.Uid = userData['id'];
    userModel.username = userData['name'];

    userModel.Country = userData['email'];

    userModel.PhotoUrl = userData['url'];

    await firebaseFirestore
        .collection("users")
        .doc(userData['id'])
        .set(userModel.toMap());

    Fluttertoast.showToast(msg: "Logged In Successfully :) ");
  }

  Widget buildIndicator() => AnimatedSmoothIndicator(
        activeIndex: activeIndex,
        count: imagelist.length,
      );
}
