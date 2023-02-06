import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:fluttertoast/fluttertoast.dart';

import 'DecideScreen.dart';
import 'ForgotPassword.dart';

class Login extends StatefulWidget {
  const Login({Key? key}) : super(key: key);
  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  // form key
  final _formKey = GlobalKey<FormState>();
  // firebase
  final _auth = FirebaseAuth.instance;
  late QuerySnapshot result;
  // string for displaying the error Message
  String? errorMessage;
  // editing controller
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  Future<bool> doesNameAlreadyExist(String email) async {
    result = await FirebaseFirestore.instance
        .collection('artists')
        .where('email', isEqualTo: email)
        .limit(1)
        .get();
    final List<DocumentSnapshot> documents = result.docs;
    if (kDebugMode) {
      print('Check${result.size}');
    }
    if (result.size == 1) {
      signIn(emailController.text, passwordController.text);
    } else {
      Fluttertoast.showToast(msg: "User does not exists, Create Account");
    }

    return documents.length == 1;
  }

  @override
  Widget build(BuildContext context) {
    final loginButton = Material(
      elevation: 5,
      borderRadius: BorderRadius.circular(30),
      color: Colors.blue,
      child: MaterialButton(
          padding: EdgeInsets.fromLTRB(10, 5, 10, 5),
          minWidth: MediaQuery.of(context).size.width * 0.4,
          height: MediaQuery.of(context).size.height * 0.01,
          onPressed: () {
            signIn(emailController.text, passwordController.text);
          },
          child: const Text(
            "Google Sign In",
            textAlign: TextAlign.center,
            style: TextStyle(
                fontSize: 20,
                color: Colors.white,
                fontWeight: FontWeight.normal),
          )),
    );
    return MaterialApp(
      builder: EasyLoading.init(),
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        resizeToAvoidBottomInset: false,
        body: Container(
          decoration: const BoxDecoration(
            image: DecorationImage(
              image: AssetImage("Assets/images/AccountBackgroundImage.png"),
              fit: BoxFit.fill,
            ),
          ),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                GestureDetector(
                  onTap: (() => Navigator.pop(context)),
                  child: SizedBox(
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
                ),
                const Padding(
                  padding: EdgeInsets.all(10.0),
                  child: SizedBox(
                    height: 50,
                    child: Align(
                      alignment: Alignment.bottomLeft,
                      child: Text(
                        'Sign In',
                        style: TextStyle(color: Colors.white, fontSize: 20),
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    children: [
                      const Align(
                          alignment: Alignment.centerLeft,
                          child: Text(
                            'Email',
                            style: TextStyle(fontSize: 15, color: Colors.white),
                          )),
                      const SizedBox(height: 10),
                      SizedBox(
                        height: 44,
                        child: TextField(
                          style: const TextStyle(color: Colors.white),
                          controller: emailController,
                          decoration: InputDecoration(
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(30.0),
                            ),
                            filled: true,
                            fillColor: const Color(0xff362C22),
                          ),
                        ),
                      )
                    ],
                  ),
                ),
                Padding(
                  padding:
                      const EdgeInsets.only(left: 20.0, right: 20.0, top: 10.0),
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
                        child: TextField(
                          style: const TextStyle(color: Colors.white),
                          obscureText: true,
                          controller: passwordController,
                          decoration: InputDecoration(
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(30.0),
                            ),
                            filled: true,
                            // hintText: 'Enter Password',
                            // hintStyle: TextStyle(color: Colors.grey[300]),
                            fillColor: const Color(0xff362C22),
                          ),
                        ),
                      ),
                      SizedBox(
                        height: 50,
                        child: Align(
                          alignment: Alignment.bottomRight,
                          child: TextButton(
                              child: const Text(
                                'Forget Password?',
                                style: TextStyle(
                                    fontSize: 15, color: Colors.amber),
                              ),
                              onPressed: () {
                                Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                        builder: (_) =>
                                            const ForgotPassword()));
                              }),
                        ),
                      ),
                    ],
                  ),
                ),
                const Spacer(),
                const SizedBox(height: 20),
                Align(
                  alignment: Alignment.bottomCenter,
                  child: SizedBox(
                      height: 50.0,
                      width: double.infinity,
                      child: OutlinedButton(
                        onPressed: () async {
                          await doesNameAlreadyExist(emailController.text);
                        },
                        style: OutlinedButton.styleFrom(
                          backgroundColor: Colors.amber,
                          shape: const StadiumBorder(),
                        ),
                        child: const Text(
                          'Sign In',
                          style: TextStyle(color: Colors.white),
                        ),
                      )),
                ),
                const SizedBox(
                  height: 30,
                )
              ],
            ),
          ),
        ),
      ),
    );
  }

  // login function
  void signIn(String email, String password) async {
    if (mounted) {
      if (_formKey.currentState!.validate()) {
        try {
          await _auth
              .signInWithEmailAndPassword(email: email, password: password)
              .then((uid) => {
                    Fluttertoast.showToast(msg: "Login Successful"),
                    Navigator.of(context).pushReplacement(MaterialPageRoute(
                        builder: (context) => const DecideScreen())),
                  });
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
              errorMessage =
                  "Signing in with Email and Password is not enabled.";
              break;
            default:
              errorMessage = "An undefined Error happened.";
          }
          Fluttertoast.showToast(msg: errorMessage!);
        }
      }
    }
  }
}
