import 'dart:async';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:employeestaffapp/model/attendance_record_model.dart';
import 'package:employeestaffapp/repository/AttendanceRepository/attendancefirestorerepository.dart';
import 'package:employeestaffapp/repository/AttendanceRepository/attendancerepository.dart';
import 'package:employeestaffapp/repository/MonthlySummaryRepository/monthly_summary_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AttendanceCubit extends Cubit<String> {
  final Attendancerepository repository;
  final AttendanceFirestoreRepository firestoreRepository;
  final MonthlySummaryRepository monthlySummaryRepository; // ✅ added

  Timer? _uiTimer;

  AttendanceCubit(
      this.repository,
      this.firestoreRepository, {
        MonthlySummaryRepository? monthlySummaryRepository, // ✅ optional, defaults below
      })  : monthlySummaryRepository =
      monthlySummaryRepository ?? MonthlySummaryRepository(),
        super("00:00:00");

  // =========================
  // Punch In
  // =========================

  Future<void> punchIn({
    required String staffId,
  }) async {
    final canPunch = await canPunchIn(staffId);

    if (!canPunch) {
      return;
    }

    repository.startTimer();

    await FirebaseFirestore.instance
        .collection("staff")
        .doc(staffId)
        .update({
      "isPunchedIn": true,
      "punchInTimestamp": FieldValue.serverTimestamp(),
    });

    _uiTimer ??= Timer.periodic(
      const Duration(seconds: 1),
          (_) {
        emit(repository.getFormattedTime());
      },
    );
  }

  // =========================
  // Tea Break
  // =========================

  void startTeaBreak() {
    repository.startTeaBreak();
    emit(repository.getFormattedTime());
  }

  void endTeaBreak() {
    repository.endTeaBreak();
    emit(repository.getFormattedTime());
  }

  // =========================
  // Lunch Break
  // =========================

  void startLunchBreak() {
    repository.startLunchBreak();
    emit(repository.getFormattedTime());
  }

  void endLunchBreak() {
    repository.endLunchBreak();
    emit(repository.getFormattedTime());
  }

  // =========================
  // Logout + Save Firestore + Update Monthly Summary
  // =========================

  Future<void> logout({
    required String staffId,
    required String fullName,
  }) async {
    if (repository.isLoggedOutToday) {
      return;
    }

    // ✅ Capture punch-in time BEFORE repository.logout() runs,
    // since logout() doesn't clear punchInDateTime but it's safer
    // to read it first regardless.
    final punchInTime = repository.punchInDateTime;

    repository.logout();

    _uiTimer?.cancel();
    _uiTimer = null;

    final record = AttendanceRecordModel(
      id: '',
      fullName: fullName,
      todayDate: repository.todayDate,
      punchInMorningTime: repository.punchInTime,
      teaBreakTime: repository.teaBreakTime,
      teaBreakSpendTime: repository.teaBreakSpendTime,
      lunchBreakTime: repository.lunchBreakTime,
      lunchBreakSpendTime: repository.lunchBreakSpendTime,
      logoutTime: repository.logoutTime,
      workingHourSpendTime: repository.workingHours,
      totalHours: repository.totalHours,
    );

    await firestoreRepository.saveAttendanceRecord(
      staffId: staffId,
      record: record,
    );

    // Mark employee as no longer punched in
    await FirebaseFirestore.instance
        .collection("staff")
        .doc(staffId)
        .update({
      "isPunchedIn": false,
      "punchInTimestamp": null,
    });

    // ✅ Update Monthly Summary — Present or Late based on punch-in time.
    // Late = punched in after 9:15 AM. Adjust the cutoff as needed.
    try {
      final isLate = punchInTime != null &&
          (punchInTime.hour > 9 ||
              (punchInTime.hour == 9 && punchInTime.minute > 15));

      if (isLate) {
        await monthlySummaryRepository.incrementLate(staffId);
      } else {
        await monthlySummaryRepository.incrementPresent(staffId);
      }
    } catch (_) {
      // Don't let a summary-tracking failure block the logout flow itself
    }

    emit(repository.getFormattedTime());
  }

  // =========================
  // Getters
  // =========================

  bool get isTeaBreak => repository.isTeaBreak;

  bool get isLunchBreak => repository.isLunchBreak;

  bool get isRunning => repository.isRunning;

  bool get isLoggedOutToday => repository.isLoggedOutToday;

  int get attendanceSeconds => repository.attendanceSeconds;

  // =========================
  // Close Cubit
  // =========================

  @override
  Future<void> close() {
    _uiTimer?.cancel();
    return super.close();
  }

  Future<bool> canPunchIn(String staffId) async {
    return !(await firestoreRepository.hasAttendanceForToday(
      staffId: staffId,
    ));
  }

  Future<void> restorePunchIn(DateTime punchInTime) async {
    repository.restoreFromPunchIn(punchInTime);

    _uiTimer?.cancel();

    _uiTimer = Timer.periodic(
      const Duration(seconds: 1),
          (_) {
        emit(repository.getFormattedTime());
      },
    );

    emit(repository.getFormattedTime());
  }
}