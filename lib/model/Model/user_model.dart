import 'package:cloud_firestore/cloud_firestore.dart';

class UserModel {
  String? email;
  String? username;
  String? password;
  String? fullname;
  String? age;
  String? Gender;
  String? Country;
  String? Uid;
  String? PhotoUrl;

  UserModel(
      {this.Country,
      this.email,
      this.Gender,
      this.PhotoUrl,
      this.username,
      this.age,
      this.fullname,
      this.password,
      this.Uid});

  // receiving data from server
  factory UserModel.fromMap(map) {
    return UserModel(
        password: map['password'],
        fullname: map['fullname'],
        email: map['email'],
        PhotoUrl: map['PhotoUrl'],
        username: map['userName'],
        age: map['age'],
        Gender: map['gender'],
        Country: map['country'],
        Uid: map['uid']);
  }

  // sending data to our server
  Map<String, dynamic> toMap() {
    return {
      'password': password,
      'fullname': fullname,
      'email': email,
      'userName': username,
      'age': age,
      'PhotoUrl': PhotoUrl,
      'gender': Gender,
      'country': Country,
      'uid': Uid,
    };
  }
}
