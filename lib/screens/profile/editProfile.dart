import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class editprofile extends StatefulWidget {
  const editprofile({super.key});

  @override
  State<editprofile> createState() => _editprofileState();
}

class _editprofileState extends State<editprofile> {
  // final FirstNameController = TextEditingController();
  // final LastNameController = TextEditingController();
  final EmailController = TextEditingController();
  final UsernameController = TextEditingController();
  final FullnameController = TextEditingController();
  final AgeController = TextEditingController();
  bool isLoading = false;
  String uid = FirebaseAuth.instance.currentUser!.uid;
  @override
  List<String> GenderList = [
    'Male',
    'Female',
  ];
  List<String> countryList = [
    'United State',
    'United Arab Emirates',
    'United Kingdom',
    'Pakistan',
    'Belgium',
    'Sudia',
    'Qatar'
  ];

  void _fetchUserData() async {
    try {
      FirebaseFirestore.instance
          .collection('artists')
          .doc('$uid')
          .get()
          .then((ds) {
        if (ds.exists) {
          setState(() {
            UsernameController.text = ds.data()?['name'];
            EmailController.text = ds.data()?['email'];
            //FullnameController.text = ds.data()?['fullname'];
            AgeController.text = ds.data()?['age'];
            isLoading = true;
          });
        }
      });
    } catch (e) {
      print(e);
    }
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _fetchUserData();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        debugShowCheckedModeBanner: false,
        home: Scaffold(
          body: Container(
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: AssetImage('Assets/images/feteBackground.jpg'),
                  fit: BoxFit.cover,
                ),
              ),
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    Container(
                      height: 70,
                      child: Align(
                          alignment: Alignment.bottomLeft,
                          child: IconButton(
                            iconSize: 32,
                            icon: Icon(
                              Icons.arrow_back,
                              color: Colors.white,
                            ),
                            onPressed: () {
                              Navigator.pop(context);
                            },
                          )),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(10.0),
                      child: Container(
                        height: 50,
                        child: Align(
                          alignment: Alignment.bottomLeft,
                          child: Text(
                            'Manage Profile',
                            style: TextStyle(color: Colors.white, fontSize: 20),
                          ),
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(
                          right: 20.0, left: 20.0, top: 20.0),
                      child: Column(
                        children: [
                          Align(
                              alignment: Alignment.centerLeft,
                              child: Text(
                                'Email Address',
                                style: TextStyle(
                                    fontSize: 15, color: Colors.white),
                              )),
                          SizedBox(height: 10),
                          Container(
                            height: 44,
                            child: TextField(
                              controller: EmailController,
                              textAlign: TextAlign.center,
                              decoration: InputDecoration(
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(30.0),
                                  ),
                                  filled: true,
                                  hintStyle: TextStyle(color: Colors.grey[300]),
                                  fillColor: Colors.white70),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(
                          right: 20.0, left: 20.0, top: 20.0),
                      child: Column(
                        children: [
                          Align(
                              alignment: Alignment.centerLeft,
                              child: Text(
                                'Username',
                                style: TextStyle(
                                    fontSize: 15, color: Colors.white),
                              )),
                          SizedBox(height: 10),
                          Container(
                            height: 44,
                            child: TextField(
                              controller: UsernameController,
                              textAlign: TextAlign.center,
                              decoration: InputDecoration(
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(30.0),
                                  ),
                                  filled: true,
                                  hintStyle: TextStyle(color: Colors.grey[300]),
                                  fillColor: Colors.white70),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(
                          right: 20.0, left: 20.0, top: 20.0),
                      child: Column(
                        children: [
                          Align(
                              alignment: Alignment.centerLeft,
                              child: Text(
                                'Password',
                                style: TextStyle(
                                    fontSize: 15, color: Colors.white),
                              )),
                          SizedBox(height: 10),
                          Container(
                            height: 44,
                            child: TextField(
                              decoration: InputDecoration(
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(30.0),
                                  ),
                                  filled: true,
                                  hintStyle: TextStyle(color: Colors.grey[300]),
                                  fillColor: Colors.white70),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(
                          right: 20.0, left: 20.0, top: 20.0),
                      child: Column(
                        children: [
                          Align(
                              alignment: Alignment.centerLeft,
                              child: Text(
                                'Full Name',
                                style: TextStyle(
                                    fontSize: 15, color: Colors.white),
                              )),
                          SizedBox(height: 10),
                          Container(
                            height: 44,
                            child: TextField(
                              decoration: InputDecoration(
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(30.0),
                                  ),
                                  filled: true,
                                  hintStyle: TextStyle(color: Colors.grey[300]),
                                  fillColor: Colors.white70),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(
                          right: 20.0, left: 20.0, top: 20.0),
                      child: Column(
                        children: [
                          Align(
                              alignment: Alignment.centerLeft,
                              child: Text(
                                'Age',
                                style: TextStyle(
                                    fontSize: 15, color: Colors.white),
                              )),
                          SizedBox(height: 10),
                          Container(
                            height: 44,
                            child: TextField(
                              decoration: InputDecoration(
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(30.0),
                                  ),
                                  filled: true,
                                  hintStyle: TextStyle(color: Colors.grey[300]),
                                  fillColor: Colors.white70),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(
                          right: 20.0, left: 20.0, top: 20.0),
                      child: Column(
                        children: [
                          Align(
                              alignment: Alignment.centerLeft,
                              child: Text(
                                'Gender',
                                style: TextStyle(
                                    fontSize: 15, color: Colors.white),
                              )),
                          SizedBox(height: 10),
                          Container(
                              height: 44,
                              child: DropdownButtonFormField(
                                decoration: InputDecoration(
                                    border: OutlineInputBorder(
                                      borderRadius: const BorderRadius.all(
                                        const Radius.circular(30.0),
                                      ),
                                    ),
                                    filled: true,
                                    hintStyle:
                                        TextStyle(color: Colors.grey[100]),
                                    hintText: "Select Gender",
                                    fillColor: Colors.grey),
                                items: GenderList.map((cityTitle) =>
                                    DropdownMenuItem(
                                        value: cityTitle,
                                        child: Text("$cityTitle"))).toList(),
                                onChanged: (String? value) {},
                                // value: dropDownValue,
                              )),
                        ],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(
                          right: 20.0, left: 20.0, top: 20.0),
                      child: Column(
                        children: [
                          Align(
                              alignment: Alignment.centerLeft,
                              child: Text(
                                'Country',
                                style: TextStyle(
                                    fontSize: 15, color: Colors.white),
                              )),
                          SizedBox(height: 10),
                          Container(
                              height: 44,
                              child: DropdownButtonFormField(
                                decoration: InputDecoration(
                                    border: OutlineInputBorder(
                                      borderRadius: const BorderRadius.all(
                                        const Radius.circular(30.0),
                                      ),
                                    ),
                                    filled: true,
                                    hintStyle:
                                        TextStyle(color: Colors.grey[100]),
                                    hintText: "Select Country",
                                    fillColor: Colors.grey),
                                items: countryList
                                    .map((cityTitle) => DropdownMenuItem(
                                        value: cityTitle,
                                        child: Text("$cityTitle")))
                                    .toList(),
                                onChanged: (String? value) {},
                                // value: dropDownValue,
                              )),
                        ],
                      ),
                    ),
                    SizedBox(
                      height: 50,
                    ),
                    Align(
                      alignment: Alignment.bottomCenter,
                      child: FractionallySizedBox(
                        widthFactor: 0.9,
                        child: Container(
                            height: 50.0,
                            child: OutlinedButton(
                              onPressed: () {},
                              child: Text(
                                'Save Changes',
                                style: TextStyle(color: Colors.white),
                              ),
                              style: OutlinedButton.styleFrom(
                                backgroundColor: Colors.amber,
                                shape: StadiumBorder(),
                              ),
                            )),
                      ),
                    ),
                    SizedBox(
                      height: 100,
                    )
                  ],
                ),
              )),
        ));
  }
}
