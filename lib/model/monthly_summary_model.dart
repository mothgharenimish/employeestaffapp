class MonthlySummaryModel {
  final int present;
  final int absent;
  final int late;
  final int leave;

  const MonthlySummaryModel({
    this.present = 0,
    this.absent = 0,
    this.late = 0,
    this.leave = 0,
  });

  factory MonthlySummaryModel.fromMap(Map<String, dynamic> map) {
    return MonthlySummaryModel(
      present: map['present'] ?? 0,
      absent: map['absent'] ?? 0,
      late: map['late'] ?? 0,
      leave: map['leave'] ?? 0,
    );
  }
}