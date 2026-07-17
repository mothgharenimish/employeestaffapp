import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:employeestaffapp/model/leave-request-model.dart';
import 'package:employeestaffapp/model/staffmodel.dart';
import 'package:employeestaffapp/repository/MonthlySummaryRepository/monthly_summary_repository.dart';

class HrLeaveRepository {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  final MonthlySummaryRepository _monthlySummaryRepository =
  MonthlySummaryRepository();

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
    final docRef = _firestore.collection('leave-request').doc(leaveId);

    // Fetch the leave doc first so we know WHICH employee this leave
    // belongs to — needed to update their Monthly Summary correctly.
    final doc = await docRef.get();
    final staffDocId = doc.data()?['staffDocId'] as String?; // ✅ changed from 'employeeId'

    await docRef.update({
      'status': 'Pending Admin Approval',
      'hrStatus': 'Approved',
      'finalStatus': 'Approved',
      'adminStatus': 'HR Approved',
      'hrRemark': remark,
      'hrFullName': hr.fullName,
      'hrActionDate': Timestamp.now(),
    });

    // Update Monthly Summary — count this as a "Leave" day for the employee.
    if (staffDocId != null && staffDocId.isNotEmpty) {
      try {
        await _monthlySummaryRepository.incrementLeave(staffDocId);
      } catch (_) {
        // Don't let a summary-tracking failure block the approval itself
      }
    }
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
      'adminStatus': 'HR Rejected',
      'hrRemark': remark,
      'hrFullName': hr.fullName,
      'hrActionDate': Timestamp.now(),
    });
  }
}