import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:fete_artist/screens/profile/editProfile.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_facebook_auth/flutter_facebook_auth.dart';
import 'package:hexcolor/hexcolor.dart';

import '../auth/DecideScreen.dart';

class Profile extends StatefulWidget {
  const Profile({super.key});

  @override
  State<Profile> createState() => _ProfileState();
}

class _ProfileState extends State<Profile> {
  var UserImage;
  String? username;
  String? email;
  bool? isLoading = false;
  late String uid = FirebaseAuth.instance.currentUser!.uid;

  @override
  void initState() {
    // ignore: todo
    // TODO: implement initState
    super.initState();
    _fetchUserData();
  }

  void _fetchUserData() async {
    try {
      FirebaseFirestore.instance
          .collection('artists')
          .doc(uid)
          .get()
          .then((ds) {
        if (ds.exists) {
          setState(() {
            UserImage = ds.data()?['imageUrl'];
            username = ds.data()?['name'];
            email = ds.data()?['email'];
            isLoading = true;
          });
        }
      });
    } catch (e) {
      print(e);
    }
  }

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      body: Container(
        color: HexColor("#1E1812"),
        height: height,
        width: width,
        child: Column(
          children: [
            SizedBox(
              height: height * 0.1,
            ),
            isLoading == true
                ? CircleAvatar(
                    radius: 73,
                    backgroundColor: Colors.black,
                    child: ClipOval(
                      child: SizedBox(
                        width: 125,
                        height: 125,
                        child: (UserImage != null)
                            ? Image.network(UserImage, fit: BoxFit.cover)
                            : Image.asset("Assets/images/Avatar.png"),
                      ),
                    ),
                  )
                : const CircularProgressIndicator(
                    color: Colors.amber,
                  ),
            Padding(
                padding: const EdgeInsets.only(top: 10),
                child: SizedBox(
                    height: 70.0,
                    child: Column(children: [
                      username != null
                          ? Text(
                              '$username',
                              style: const TextStyle(
                                  fontSize: 20, color: Colors.white),
                            )
                          : const Text(
                              'Remon Batman',
                              style:
                                  TextStyle(fontSize: 20, color: Colors.white),
                            ),
                      email != null
                          ? Text(
                              '$email',
                              style: const TextStyle(
                                  fontSize: 12, color: Colors.white),
                            )
                          : const Text(
                              'ramon.bateman@gmail.com',
                              style:
                                  TextStyle(fontSize: 12, color: Colors.white),
                            ),
                    ]))),
            Padding(
                padding: const EdgeInsets.only(left: 20, right: 20),
                child: Container(
                    height: 50.0,
                    color: Colors.transparent,
                    child: Container(
                        decoration: BoxDecoration(
                            color: HexColor("#2F251B"),
                            borderRadius:
                                const BorderRadius.all(Radius.circular(20.0))),
                        child: Padding(
                            padding: const EdgeInsets.all(2.0),
                            child: TextButton(
                                onPressed: () {},
                                child: Row(children: [
                                  const ImageIcon(
                                    AssetImage("Assets/images/Profile.png"),
                                    color: Colors.white,
                                    size: 50,
                                  ),
                                  const Text(
                                    'Profile',
                                    style: TextStyle(color: Colors.white),
                                  ),
                                  const Spacer(),
                                  IconButton(
                                    icon: Image.asset(
                                      'Assets/images/Movetonext.png',
                                      color: Colors.white,
                                    ),
                                    color: Colors.white,
                                    iconSize: 50,
                                    onPressed: () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                            builder: (_) =>
                                                const editprofile()),
                                      );
                                    },
                                  ),
                                ])))))),
            Padding(
                padding: const EdgeInsets.only(left: 20, right: 20, top: 20),
                child: Container(
                    height: 50.0,
                    color: Colors.transparent,
                    child: Container(
                        decoration: BoxDecoration(
                            color: HexColor("#2F251B"),
                            borderRadius:
                                const BorderRadius.all(Radius.circular(20.0))),
                        child: Padding(
                            padding: const EdgeInsets.all(2.0),
                            child: TextButton(
                                onPressed: () {},
                                child: Row(children: [
                                  const ImageIcon(
                                    AssetImage("Assets/images/Logout.png"),
                                    color: Colors.red,
                                    size: 50,
                                  ),
                                  const Text(
                                    'Logout',
                                    style: TextStyle(color: Colors.white),
                                  ),
                                  const Spacer(),
                                  IconButton(
                                    icon: Image.asset(
                                      'Assets/images/Movetonext.png',
                                      color: Colors.white,
                                    ),
                                    color: Colors.white,
                                    iconSize: 50,
                                    onPressed: () {
                                      FirebaseAuth.instance.signOut();
                                      setState(() {});
                                    },
                                  ),
                                ])))))),
          ],
        ),
      ),
    );
  }
}
