import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class UserProvider extends ChangeNotifier {
  String userName = "ABI";
  String userEmail = "ABY Email";
  String userId = "Aby userID";

  var db = FirebaseFirestore.instance;

  void getUserDetails() {
    var authUser = FirebaseAuth.instance.currentUser;
    db.collection("users").doc(authUser!.uid).get().then((dataSnapshot) {
      userName = dataSnapshot.data()?['name'] ?? "";
      userEmail = dataSnapshot.data()?['email'] ?? "";
      userId = dataSnapshot.data()?['id'] ?? "";
      notifyListeners();
    });
  }
}
