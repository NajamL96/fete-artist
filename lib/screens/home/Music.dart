import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:fete_artist/model/Model/AlbumModel.dart';
import 'package:fete_artist/screens/details/AlbumSongs.dart';
import 'package:fete_artist/screens/details/CreateAlbum.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';

class Music extends StatefulWidget {
  const Music({Key? key}) : super(key: key);

  @override
  State<Music> createState() => _MusicState();
}

class _MusicState extends State<Music> {
  late String uid = FirebaseAuth.instance.currentUser!.uid;
  var timestamp = DateTime.now();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    storeNotificationToken();
  }

  @override
  Widget build(BuildContext context) {
    print('showme${timestamp}');
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: Container(
        height: height,
        width: width,
        color: const Color(0xff362C22).withOpacity(0.95),
        child: Column(
          children: [
            SizedBox(
              height: height * 0.05,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [
                Padding(
                  padding: EdgeInsets.all(8.0),
                  child: Text(
                    "My Album's",
                    style: TextStyle(
                      color: Color(0xffFFA443),
                      fontSize: 25,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(
              height: 10,
            ),
            const Padding(
              padding: EdgeInsets.all(8.0),
              child: Text(
                "Create an album to Upload song and video's",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                ),
              ),
            ),
            StreamBuilder<QuerySnapshot>(
              stream: FirebaseFirestore.instance
                  .collection("artists")
                  .doc(uid)
                  .collection("Albums")
                  .snapshots(),
              builder: (context, snapshot) {
                if (snapshot.hasError) {
                  return const Text('Something went wrong');
                } else if (snapshot.hasData || snapshot.data != null) {
                  return ListView.builder(
                      shrinkWrap: true,
                      //scrollDirection: Axis.horizontal,
                      itemCount: snapshot.data?.docs.length,
                      itemBuilder: (BuildContext context, int index) {
                        QueryDocumentSnapshot<Object?>? documentSnapshot =
                            snapshot.data?.docs[index];
                        return _buildAlbumPageItem(
                            height, width, index, context, documentSnapshot!);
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
          ],
        ),
      ),
      floatingActionButton: Padding(
        padding: const EdgeInsets.only(bottom: 25, right: 10),
        child: FloatingActionButton(
          backgroundColor: const Color(0xffFFA443),
          tooltip: 'Create Album',
          elevation: 5,
          splashColor: Colors.grey,
          onPressed: () {
            Navigator.push(context,
                MaterialPageRoute(builder: (context) => const createAlbum()));
          },
          child: const Icon(Icons.add),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
    );
  }

  Widget _buildAlbumPageItem(
    double height,
    double width,
    int index,
    BuildContext context,
    DocumentSnapshot document,
  ) {
    final album = AlbumModel.fromSnapshot(document);
    var docID = document.id;

    var now = album.date;
    DateTime dateTime = now.toDate();

    return GestureDetector(
        onTap: () {
          Navigator.push(
              context,
              MaterialPageRoute(
                  // ignore: non_constant_identifier_names
                  builder: (Context) => AlbumSongs(
                        albumID: docID,
                        albumName: album.title,
                      )));
        },
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Row(
            children: [
              Container(
                height: height * 0.1,
                width: width * 0.2,
                decoration: BoxDecoration(
                    image: DecorationImage(
                      image: NetworkImage(album.albumImage),
                      fit: BoxFit.cover,
                    ),
                    color: Colors.blue,
                    borderRadius: const BorderRadius.all(Radius.circular(20))),
              ),
              SizedBox(
                height: height * 0.13,
                width: width * 0.7,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            album.title,
                            style: const TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                                fontWeight: FontWeight.bold),
                          ),
                          Text(
                            'Album * $dateTime',
                            style: const TextStyle(
                                color: Colors.amber,
                                fontSize: 12,
                                fontWeight: FontWeight.normal),
                          ),
                          Row(
                            children: [
                              Padding(
                                padding: const EdgeInsets.all(4.0),
                                child: Container(
                                  decoration: const BoxDecoration(
                                      color: Colors.white30,
                                      borderRadius: BorderRadius.all(
                                          Radius.circular(20))),
                                  child: Padding(
                                    padding: const EdgeInsets.all(4.0),
                                    child: Row(
                                      children: [
                                        const Icon(
                                          Icons.music_note,
                                          color: Colors.white,
                                          size: 18.0,
                                        ),
                                        Text(album.AlbumType,
                                            style: const TextStyle(
                                                fontSize: 12,
                                                color: Colors.white))
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    // Padding(
                    //   padding: const EdgeInsets.all(8.0),
                    //   child: Text(
                    //     "3:45",
                    //     style: TextStyle(color: Colors.white),
                    //   ),
                    // ),
                  ],
                ),
              )
            ],
          ),
        ));
  }

  void storeNotificationToken() async {
    String? token = await FirebaseMessaging.instance.getToken();
    FirebaseFirestore.instance
        .collection('artists')
        .doc(FirebaseAuth.instance.currentUser!.uid)
        .set({'token': token}, SetOptions(merge: true));
  }
}
