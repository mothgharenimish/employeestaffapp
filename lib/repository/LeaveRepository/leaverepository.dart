import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:employeestaffapp/model/leave-request-model.dart';
import 'package:employeestaffapp/model/staffmodel.dart';


class LeaveRepository {
  final FirebaseFirestore _firestore =
      FirebaseFirestore.instance;

  Future<void> applyLeave({
    required StaffModel staff,
    required String leaveType,
    required String reason,
    required String description,
    required String fromDate,
    required String toDate,
    required String totalDays,
  }) async {
    final doc =
    _firestore.collection('leave-request').doc();

    final leave = LeaveRequestModel(
      leaveId: doc.id,
      staffDocId: staff.docId, // ✅ add this line
      employeeId: staff.employeeId,
      employeeName: staff.fullName,
      email: staff.email,
      department: staff.department,
      designation: staff.role,
      leaveType: leaveType,
      reason: reason,
      description: description,
      fromDate: fromDate,
      toDate: toDate,
      totalDays: totalDays,
      appliedAt: Timestamp.now(),
      status: 'Pending HR Approval',
      finalStatus: 'Pending',
      cancelledByEmployee: false,
      hrFullName: '',
      hrStatus: 'Pending',
      hrRemark: 'Pending',
      hrActionDate: null,
      adminFullName: '',
      adminStatus: 'Pending',
      adminRemark: 'Pending',
      adminActionDate: null,
    );

    await doc.set(leave.toMap());
  }

  Stream<List<LeaveRequestModel>> getMyLeaves(
      String employeeId) {
    return _firestore
        .collection('leave-request')
        .where('employeeId',
        isEqualTo: employeeId)
        .snapshots()
        .map((snapshot) {
      print(
          "Documents = ${snapshot.docs.length}");

      for (var doc in snapshot.docs) {
        print(doc.data());
      }

      return snapshot.docs
          .map((doc) =>
          LeaveRequestModel.fromMap(
              doc.data(), doc.id))
          .toList();
    });
  }

  Future<void> cancelLeave(String leaveId) async {
    await _firestore
        .collection('leave-request')
        .doc(leaveId)
        .update({
      'cancelledByEmployee': true,
      'status': 'Cancelled',
      'finalStatus': 'Cancelled',
    });
  }
}
