import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:employeestaffapp/model/staffmodel.dart';
import 'package:firebase_auth/firebase_auth.dart';


class StaffRepository {

  final FirebaseFirestore firestore =
      FirebaseFirestore.instance;

  final FirebaseAuth auth =
      FirebaseAuth.instance;

  Future<StaffModel?> getStaffData() async {

    try {

      final currentUser =
          auth.currentUser;

      if (currentUser == null) {
        return null;
      }

      final doc =
      await firestore
          .collection("staff")
          .doc(currentUser.uid)
          .get();

      if (!doc.exists) {
        return null;
      }

      return StaffModel.fromMap(
        doc.id,
        doc.data()!,
      );

    } catch (e) {

      print(e);

      return null;
    }
  }
}