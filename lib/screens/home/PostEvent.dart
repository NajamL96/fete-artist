import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:fete_artist/model/Model/EventModel.dart';
import 'package:fete_artist/screens/auth/DecideScreen.dart';
import 'package:fete_artist/screens/details/CreateEvent.dart';
import 'package:fete_artist/screens/details/EventView.dart';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:hexcolor/hexcolor.dart';

class PostEvent extends StatefulWidget {
  const PostEvent({Key? key}) : super(key: key);

  @override
  State<PostEvent> createState() => _PostEventState();
}

class _PostEventState extends State<PostEvent> {
  late String uid = FirebaseAuth.instance.currentUser!.uid;
  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: SingleChildScrollView(
        child: Container(
          height: height,
          width: width,
          color: Color(0xff362C22).withOpacity(0.95),
          child: Column(
            children: [
              SizedBox(
                height: height * 0.05,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Padding(
                    padding: EdgeInsets.all(8.0),
                    child: Text(
                      "My Events",
                      style: TextStyle(color: Colors.white, fontSize: 25),
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      FirebaseAuth.instance.signOut();
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => DecideScreen(),
                          ));
                    },
                    child: Padding(
                        padding: EdgeInsets.all(8.0),
                        child: Icon(
                          Icons.logout,
                          color: Colors.white,
                        )),
                  ),
                ],
              ),
              Container(
                //color: HexColor("#1E1812"),
                height: height * 0.75,
                child: StreamBuilder<QuerySnapshot>(
                  stream: FirebaseFirestore.instance
                      .collection("Events")
                      .where("adminID", isEqualTo: uid)
                      .snapshots(),
                  builder: (context, snapshot) {
                    if (snapshot.hasError) {
                      return Text('Something went wrong');
                    } else if (snapshot.hasData || snapshot.data != null) {
                      return ListView.builder(
                          shrinkWrap: true,
                          //scrollDirection: Axis.horizontal,
                          itemCount: snapshot.data?.docs.length,
                          itemBuilder: (BuildContext context, int index) {
                            QueryDocumentSnapshot<Object?>? documentSnapshot =
                                snapshot.data?.docs[index];
                            return _buildPageItem(height, width, index, context,
                                documentSnapshot!);
                          });
                    }
                    return const Center(
                      child: CircularProgressIndicator(
                        valueColor: AlwaysStoppedAnimation<Color>(
                          Colors.black,
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: Padding(
        padding: const EdgeInsets.all(12.0),
        child: FloatingActionButton(
          backgroundColor: Color(0xff362C22),
          child: new Icon(Icons.add),
          tooltip: 'Create Event',
          elevation: 5,
          splashColor: Colors.grey,
          onPressed: () {
            Navigator.push(context,
                MaterialPageRoute(builder: (context) => CreateEvent()));
          },
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }

  Widget _buildPageItem(
    double height,
    double width,
    int index,
    BuildContext context,
    DocumentSnapshot document,
  ) {
    final event = EventModel.fromSnapshot(document);
    var docID = document.id;

    return GestureDetector(
      onTap: () {
        Navigator.push(
            context,
            MaterialPageRoute(
                builder: (context) => EventView(
                      Name: event.name,
                      Location: event.location,
                      image: event.ImageUrl,
                      about: event.about,
                      duration: event.duration,
                      time: event.time,
                      videoUrl: event.videoUrl,
                      docID: docID,
                      LineUp: event.LineUp,
                      GoingUsers: event.GoingUsers,
                    )));
      },
      child: Card(
          elevation: 5,
          color: HexColor("#2F251B"),
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.all(Radius.circular(20))
              //side: BorderSide(width: 5, color: Colors.green)
              ),
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Container(
                  height: height * 0.25,
                  width: width,
                  decoration: BoxDecoration(
                      // border: Border.all(
                      //   color: Colors.transparent,
                      // ),
                      image: DecorationImage(
                        image: new NetworkImage(event.ImageUrl),
                        fit: BoxFit.cover,
                      ),
                      borderRadius: BorderRadius.all(Radius.circular(10))),
                  //child: Image.network(event.ImageUrl),
                ),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.fromLTRB(10, 10, 10, 10),
                      child: Container(
                        height: height * 0.1,
                        width: width * 0.17,
                        decoration: new BoxDecoration(
                            color: HexColor('#F7933C'),
                            borderRadius:
                                new BorderRadius.all(Radius.circular(20))),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              event.month,
                              style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white),
                            ),
                            Text(
                              event.date,
                              style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white),
                            ),
                          ],
                        ),
                      ),
                    ),
                    Column(
                      children: [
                        Padding(
                          padding: const EdgeInsets.fromLTRB(10, 15, 10, 10),
                          child: Container(
                            width: width * 0.6,
                            child: Text(
                              event.name,
                              style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white),
                            ),
                          ),
                        ),
                        Row(
                          children: [
                            Icon(
                              Icons.pin_drop,
                              color: Colors.white,
                            ),
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Container(
                                width: width * 0.5,
                                child: Text(
                                  event.location,
                                  style: TextStyle(
                                      fontSize: 12, color: Colors.white),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Container(
                      padding: EdgeInsets.only(left: 30),
                      height: height * 0.1,
                      width: width * 0.45,
                      child: Stack(
                        children: const <Widget>[
                          SizedBox(
                            height: 50,
                            width: 50,
                            child: CircleAvatar(
                              radius: 100,
                              backgroundImage: AssetImage(
                                'Assets/images/Ellipse1.png',
                              ),
                            ),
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
                    const Padding(
                      padding: EdgeInsets.only(bottom: 20),
                      child: Text(
                        '+18.5k going',
                        style: TextStyle(fontSize: 15, color: Colors.white),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          )),
    );
  }
}
