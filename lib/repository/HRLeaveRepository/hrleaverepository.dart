import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:employeestaffapp/model/leave-request-model.dart';
import 'package:employeestaffapp/model/staffmodel.dart';

class HrLeaveRepository {
  final FirebaseFirestore _firestore =
      FirebaseFirestore.instance;

  Stream<List<LeaveRequestModel>> getAllLeaves() {
    return _firestore
        .collection('leave-request')
        .orderBy('appliedAt', descending: true)
        .snapshots()
        .map((snapshot) {
      return snapshot.docs
          .map(
            (doc) => LeaveRequestModel.fromMap(
          doc.data(),
          doc.id,
        ),
      )
          .toList();
    });
  }

  Future<void> approveLeave({
    required String leaveId,
    required StaffModel hr,
    required String remark,
  }) async {
    await _firestore
        .collection('leave-request')
        .doc(leaveId)
        .update({
      'status': 'Pending Admin Approval',
      'hrStatus': 'Approved',
      'finalStatus' : 'Approved',
      'adminStatus' : 'HR Approved',
      'hrRemark': remark,
      'hrFullName': hr.fullName,
      'hrActionDate': Timestamp.now(),
    });
  }

  Future<void> rejectLeave({
    required String leaveId,
    required StaffModel hr,
    required String remark,
  }) async {
    await _firestore
        .collection('leave-request')
        .doc(leaveId)
        .update({
      'status': 'Rejected',
      'finalStatus': 'Rejected',
      'hrStatus': 'Rejected',
      'adminStatus' : 'HR Rejected',
      'hrRemark': remark,
      'hrFullName': hr.fullName,
      'hrActionDate': Timestamp.now(),
    });
  }
}