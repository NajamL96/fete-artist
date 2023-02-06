import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:fete_artist/screens/analytic/analytics.dart';
import 'package:fete_artist/screens/home/Music.dart';
import 'package:fete_artist/screens/home/PostEvent.dart';
import 'package:fete_artist/screens/profile/profile.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_facebook_auth/flutter_facebook_auth.dart';
import 'package:provider/provider.dart';

import '../../provider/googleSignIn.dart';

class BottomNav extends StatefulWidget {
  const BottomNav({Key? key}) : super(key: key);

  @override
  State<BottomNav> createState() => _BottomNavState();
}

class _BottomNavState extends State<BottomNav> {
  int _selectedIndex = 0;
  late String uid = FirebaseAuth.instance.currentUser!.uid;
  late List? Followers;
  String? Streams;
  String? Listeners;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
  }

  static const List<StatefulWidget> _widgetOptions = <StatefulWidget>[
    Music(),
    Analytics(),
    Profile(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      body: Container(
        height: MediaQuery.of(context).size.height * 0.95,
        child: _widgetOptions.elementAt(
          _selectedIndex,
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
          type: BottomNavigationBarType.fixed,
          items: const <BottomNavigationBarItem>[
            BottomNavigationBarItem(
                icon: ImageIcon(AssetImage('Assets/images/Music.png')),
                label: 'Music',
                backgroundColor: Colors.white),
            BottomNavigationBarItem(
              icon: ImageIcon(AssetImage('Assets/images/Event.png')),
              label: 'Analytics',
            ),
            BottomNavigationBarItem(
              icon: ImageIcon(AssetImage('Assets/images/user.png')),
              label: 'Profile',
            ),
          ],
          currentIndex: _selectedIndex,
          selectedItemColor: Color(0xffFFA443),
          unselectedItemColor: Colors.white,
          backgroundColor: Color(0xff1E1812),
          iconSize: 30,
          onTap: _onItemTapped,
          elevation: 5),
    );
  }
}
