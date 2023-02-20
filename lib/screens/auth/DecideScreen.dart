import 'package:fete_artist/Welcome.dart';
import 'package:fete_artist/screens/home/BottomNav.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_facebook_auth/flutter_facebook_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:provider/provider.dart';

class DecideScreen extends StatefulWidget {
  const DecideScreen({Key? key}) : super(key: key);

  @override
  State<DecideScreen> createState() => _DecideScreenState();
}

class _DecideScreenState extends State<DecideScreen> {
  @override
  Widget build(BuildContext context) {
    print("Decide is Working");
    return Scaffold(
      body: StreamBuilder(
          stream: FirebaseAuth.instance.authStateChanges(),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(
                  child: CircularProgressIndicator(
                color: Colors.black,
              ));
            } else if (snapshot.hasError) {
              return const Center(
                child: Text(
                  "Something went wrong!",
                  style: TextStyle(color: Colors.white),
                ),
              );
            } else if (snapshot.hasData) {
              return const BottomNav();
            } else {
              return const Welcome();
            }
          }),
    );
  }
}
