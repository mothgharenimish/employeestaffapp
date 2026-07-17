import 'package:cloud_firestore/cloud_firestore.dart';

class LeaveRequestModel {
  final String leaveId;
  final String staffDocId; // ✅ new — the real staff/{docId} reference, used for Monthly Summary updates
  final String employeeId;
  final String employeeName;
  final String email;
  final String department;
  final String designation;

  final String leaveType;
  final String reason;
  final String description;
  final String fromDate;
  final String toDate;
  final String totalDays;

  final Timestamp? appliedAt;

  final String status;
  final String finalStatus;
  final bool cancelledByEmployee;

  final String hrFullName;
  final String hrStatus;
  final String hrRemark;
  final Timestamp? hrActionDate;

  final String adminFullName;
  final String adminStatus;
  final String adminRemark;
  final Timestamp? adminActionDate;

  LeaveRequestModel({
    required this.leaveId,
    required this.staffDocId, // ✅ new
    required this.employeeId,
    required this.employeeName,
    required this.email,
    required this.department,
    required this.designation,
    required this.leaveType,
    required this.reason,
    required this.description,
    required this.fromDate,
    required this.toDate,
    required this.totalDays,
    this.appliedAt,
    required this.status,
    required this.finalStatus,
    required this.cancelledByEmployee,
    required this.hrFullName,
    required this.hrStatus,
    required this.hrRemark,
    this.hrActionDate,
    required this.adminFullName,
    required this.adminStatus,
    required this.adminRemark,
    this.adminActionDate,
  });

  /// 🔥 SAFE FROM FIRESTORE (NO CRASH VERSION)
  factory LeaveRequestModel.fromMap(
      Map<String, dynamic> map,
      String docId,
      ) {
    return LeaveRequestModel(
      leaveId: map['leaveId'] ?? docId,
      staffDocId: map['staffDocId'] ?? '', // ✅ new
      employeeId: map['employeeId'] ?? '',
      employeeName: map['employeeName'] ?? '',
      email: map['email'] ?? '',
      department: map['department'] ?? '',
      designation: map['designation'] ?? '',

      leaveType: map['leaveType'] ?? '',
      reason: map['reason'] ?? '',
      description: map['description'] ?? '',
      fromDate: map['fromDate'] ?? '',
      toDate: map['toDate'] ?? '',
      totalDays: map['totalDays'] ?? '',

      // 🔥 SAFE TIMESTAMP HANDLING
      appliedAt: map['appliedAt'] is Timestamp
          ? map['appliedAt']
          : null,

      status: map['status'] ?? 'Pending',
      finalStatus: map['finalStatus'] ?? 'Pending',

      cancelledByEmployee: map['cancelledByEmployee'] ?? false,

      hrFullName: map['hrFullName'] ?? '',
      hrStatus: map['hrStatus'] ?? 'Pending',
      hrRemark: map['hrRemark'] ?? '',
      hrActionDate: map['hrActionDate'] is Timestamp
          ? map['hrActionDate']
          : null,

      adminFullName: map['adminFullName'] ?? '',
      adminStatus: map['adminStatus'] ?? 'Pending',
      adminRemark: map['adminRemark'] ?? '',
      adminActionDate: map['adminActionDate'] is Timestamp
          ? map['adminActionDate']
          : null,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'leaveId': leaveId,
      'staffDocId': staffDocId, // ✅ new
      'employeeId': employeeId,
      'employeeName': employeeName,
      'email': email,
      'department': department,
      'designation': designation,

      'leaveType': leaveType,
      'reason': reason,
      'description': description,
      'fromDate': fromDate,
      'toDate': toDate,
      'totalDays': totalDays,

      'appliedAt': appliedAt ?? Timestamp.now(),

      'status': status,
      'finalStatus': finalStatus,

      'cancelledByEmployee': cancelledByEmployee,

      'hrFullName': hrFullName,
      'hrStatus': hrStatus,
      'hrRemark': hrRemark,
      'hrActionDate': hrActionDate,

      'adminFullName': adminFullName,
      'adminStatus': adminStatus,
      'adminRemark': adminRemark,
      'adminActionDate': adminActionDate,
    };
  }
}