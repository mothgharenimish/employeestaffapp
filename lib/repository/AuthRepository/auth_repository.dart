import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class AuthRepository {

  final FirebaseAuth _auth =
      FirebaseAuth.instance;

  final FirebaseFirestore _firestore =
      FirebaseFirestore.instance;

  Future<Map<String, dynamic>> login(
      String email,
      String password,
      ) async {
    try {
      UserCredential userCredential =
      await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      final uid = userCredential.user!.uid;

      final staffDoc = await _firestore
          .collection("staff")
          .doc(uid)
          .get();

      if (!staffDoc.exists) {
        await _auth.signOut();

        return {
          "success": false,
          "message": "You are not Staff",
        };
      }

      final data = staffDoc.data() ?? {};

      print("========== STAFF LOGIN ==========");
      print("UID: ${userCredential.user!.uid}");
      print("Document Exists: ${staffDoc.exists}");
      print("Firestore Data: $data");
      print("isFirstLogin: ${data["isFirstLogin"]}");
      print("=================================");

      if ((data["status"] ?? "").toString().toLowerCase() == "inactive") {
        await _auth.signOut();

        return {
          "success": false,
          "message": "Your account is inactive. Please contact the administrator.",
        };
      }

      return {
        "success": true,
        "message": "Success",

        "employeeId": data["employeeId"] ?? "",
        "fullName": data["fullName"] ?? "",
        "email": data["email"] ?? "",
        "role": data["role"] ?? "",
        "isFirstLogin": data["isFirstLogin"] ?? true,

        "staffData": data,
      };
    } on FirebaseAuthException catch (e) {
      return {
        "success": false,
        "message": e.message ?? "Login Failed",
      };
    }
  }


  Future<String> changePassword(String newPassword) async {
    try {
      final user = _auth.currentUser;

      if (user == null) {
        return "User not found";
      }

      await user.updatePassword(newPassword);

      await _firestore
          .collection("staff")
          .doc(user.uid)
          .update({
        "password": newPassword,
        "isFirstLogin": false,
      });

      return "Success";   // <-- Change this

    } catch (e) {
      return e.toString();
    }
  }


  Future<Map<String, dynamic>?> getStaffData() async {

    try {

      final user =
          _auth.currentUser;

      if (user == null) {
        return null;
      }

      final doc =
      await _firestore
          .collection("staff")
          .doc(user.uid)
          .get();

      return doc.data();

    } catch (e) {

      return null;
    }
  }


  User? getCurrentUser() {

    return _auth.currentUser;
  }


  Future<void> logout() async {

    await _auth.signOut();
  }
}