class AttendanceRecordModel {
  final String id;
  final String fullName;
  final String todayDate;
  final String punchInMorningTime;
  final String teaBreakTime;
  final String teaBreakSpendTime;
  final String lunchBreakTime;
  final String lunchBreakSpendTime;
  final String logoutTime;
  final String workingHourSpendTime;
  final String totalHours;

  AttendanceRecordModel({
    required this.id,
    required this.fullName,
    required this.todayDate,
    required this.punchInMorningTime,
    required this.teaBreakTime,
    required this.teaBreakSpendTime,
    required this.lunchBreakTime,
    required this.lunchBreakSpendTime,
    required this.logoutTime,
    required this.workingHourSpendTime,
    required this.totalHours,
  });

  factory AttendanceRecordModel.fromMap(
      String docId,
      Map<String, dynamic> map,
      ) {
    return AttendanceRecordModel(
      id: docId,
      fullName: map['fullName'] ?? '',
      todayDate: map['todayDate'] ?? '',
      punchInMorningTime: map['punchInMorningTime'] ?? '',
      teaBreakTime: map['teaBreakTime'] ?? '',
      teaBreakSpendTime: map['teaBreakSpendTime'] ?? '',
      lunchBreakTime: map['lunchBreakTime'] ?? '',
      lunchBreakSpendTime: map['lunchBreakSpendTime'] ?? '',
      logoutTime: map['logoutTime'] ?? '',
      workingHourSpendTime: map['workingHourSpendTime'] ?? '',
      totalHours: map['totalHours'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'fullName': fullName,
      'todayDate': todayDate,
      'punchInMorningTime': punchInMorningTime,
      'teaBreakTime': teaBreakTime,
      'teaBreakSpendTime': teaBreakSpendTime,
      'lunchBreakTime': lunchBreakTime,
      'lunchBreakSpendTime': lunchBreakSpendTime,
      'logoutTime': logoutTime,
      'workingHourSpendTime': workingHourSpendTime,
      'totalHours': totalHours,
    };
  }
}