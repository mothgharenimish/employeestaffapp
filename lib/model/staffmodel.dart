import 'package:cloud_firestore/cloud_firestore.dart';

class StaffModel {

  final String docId;

  final String adminId;

  final String employeeId;

  final String fullName;

  final String email;

  final String password;

  final String department;

  final String role;

  final String status;

  final bool isFirstLogin;

  final DateTime? createdAt;

  final DateTime? updatedAt;

  final bool isPunchedIn;

  final DateTime? punchInTimestamp;


  StaffModel({
    required this.docId,
    required this.adminId,
    required this.employeeId,
    required this.fullName,
    required this.email,
    required this.password,
    required this.department,
    required this.role,
    required this.status,
    required this.isFirstLogin,
    required this.isPunchedIn,
    this.punchInTimestamp,
    this.createdAt,
    this.updatedAt,

  });

  factory StaffModel.fromMap(
      String docId,
      Map<String, dynamic> map,
      ) {
    return StaffModel(
      docId: docId,

      adminId: map["adminId"] ?? "",

      employeeId: map["employeeId"] ?? "",

      fullName: map["fullName"] ?? "",

      email: map["email"] ?? "",

      password: map["password"] ?? "",

      department: map["department"] ?? "",

      role: map["role"] ?? "",

      status: map["status"] ?? "",

      isFirstLogin:
      map["isFirstLogin"] ?? true,

      isPunchedIn: map["isPunchedIn"] ?? false,

      punchInTimestamp:
      map["punchInTimestamp"] != null
          ? (map["punchInTimestamp"] as Timestamp).toDate()
          : null,

      createdAt:
      map["createdAt"] != null
          ? (map["createdAt"] as Timestamp)
          .toDate()
          : null,

      updatedAt:
      map["updatedAt"] != null
          ? (map["updatedAt"] as Timestamp)
          .toDate()
          : null,
    );


  }

  Map<String, dynamic> toMap() {
    return {

      "adminId": adminId,

      "employeeId": employeeId,

      "fullName": fullName,

      "email": email,

      "password": password,

      "department": department,

      "role": role,

      "status": status,

      "isFirstLogin": isFirstLogin,

      "isPunchedIn": isPunchedIn,

      "punchInTimestamp": punchInTimestamp,

      "createdAt": createdAt,

      "updatedAt": updatedAt,
    };
  }
}