class LeaveBalanceModel {
  final int casualUsed;
  final int sickUsed;
  final int emergencyUsed;
  final int maternityUsed;

  static const int casualTotal = 12;
  static const int sickTotal = 8;
  static const int emergencyTotal = 5;
  static const int maternityTotal = 90;

  const LeaveBalanceModel({
    this.casualUsed = 0,
    this.sickUsed = 0,
    this.emergencyUsed = 0,
    this.maternityUsed = 0,
  });

  factory LeaveBalanceModel.fromMap(Map<String, dynamic> map) {
    return LeaveBalanceModel(
      casualUsed: map['casualUsed'] ?? 0,
      sickUsed: map['sickUsed'] ?? 0,
      emergencyUsed: map['emergencyUsed'] ?? 0,
      maternityUsed: map['maternityUsed'] ?? 0,
    );
  }
}