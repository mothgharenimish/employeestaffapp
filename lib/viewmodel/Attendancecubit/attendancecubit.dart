import 'dart:async';
import 'package:employeestaffapp/model/attendance_record_model.dart';
import 'package:employeestaffapp/repository/AttendanceRepository/attendancefirestorerepository.dart';
import 'package:employeestaffapp/repository/AttendanceRepository/attendancerepository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AttendanceCubit extends Cubit<String> {
  final Attendancerepository repository;
  final AttendanceFirestoreRepository firestoreRepository;

  Timer? _uiTimer;

  AttendanceCubit(
      this.repository,
      this.firestoreRepository,
      ) : super("00:00:00");

  // =========================
  // Punch In
  // =========================

  void punchIn() {
    if (repository.isLoggedOutToday) {
      return;
    }

    repository.startTimer();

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
  // Logout + Save Firestore
  // =========================

  Future<void> logout({
    required String staffId,
    required String fullName,
  }) async {
    if (repository.isLoggedOutToday) {
      return;
    }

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
      workingHourSpendTime: repository.totalHours,
      totalHours: repository.totalHours,
    );

    await firestoreRepository.saveAttendanceRecord(
      staffId: staffId,
      record: record,
    );

    emit(repository.getFormattedTime());
  }

  // =========================
  // Getters
  // =========================

  bool get isTeaBreak => repository.isTeaBreak;

  bool get isLunchBreak => repository.isLunchBreak;

  bool get isRunning => repository.isRunning;

  bool get isLoggedOutToday =>
      repository.isLoggedOutToday;

  int get attendanceSeconds =>
      repository.attendanceSeconds;

  // =========================
  // Close Cubit
  // =========================

  @override
  Future<void> close() {
    _uiTimer?.cancel();
    return super.close();
  }
}