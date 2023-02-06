// import 'dart:html';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:google_sign_in/google_sign_in.dart';

import '../model/Model/user_model.dart';

class GoogleSignInProvider extends ChangeNotifier {
  final googleSignIn = GoogleSignIn();

  GoogleSignInAccount? _user;
  GoogleSignInAccount get user => _user!;

  Future googleLogin() async {
    try {
      final googleUser = await googleSignIn.signIn();
      if (googleUser == null) return;
      _user = googleUser;

      final googleAuth = await googleUser.authentication;

      final credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      await FirebaseAuth.instance.signInWithCredential(credential);

      postDetailsToFirestore();
    } catch (e) {
      print(e.toString());

      Fluttertoast.showToast(msg: "Error Signing In with Google");
    }

    notifyListeners();
  }

  Future Logout() async {
    await googleSignIn.disconnect();
    FirebaseAuth.instance.signOut();
  }

  postDetailsToFirestore() async {
    final FirebaseAuth _auth = FirebaseAuth.instance;
    // calling our firestore
    // calling our user model
    // sedning these values

    FirebaseFirestore firebaseFirestore = FirebaseFirestore.instance;
    User? user = _auth.currentUser;

    UserModel userModel = UserModel();

    // writing all the values

    userModel.email = _user!.email;
    userModel.Uid = user!.uid;
    userModel.username = _user!.displayName;
    //userModel.age = _user!.age;
    userModel.Country = _user!.photoUrl;
    // userModel.Gender = dropdownvalue;
    // userModel.password = passwordController.text;
    userModel.fullname = _user!.displayName;

    await firebaseFirestore
        .collection("admins")
        .doc(user.uid)
        .set(userModel.toMap());

    Fluttertoast.showToast(msg: "Logged In Successfully :) ");
  }
}
