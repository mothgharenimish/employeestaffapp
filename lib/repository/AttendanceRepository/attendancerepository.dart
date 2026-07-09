import 'dart:async';
import 'package:intl/intl.dart';

class Attendancerepository {
  Timer? _timer;

  int _attendanceSeconds = 0;

  static const int maxSeconds = 24 * 60 * 60;

  bool _isRunning = false;
  bool _isTeaBreak = false;
  bool _isLunchBreak = false;
  bool _isLoggedOutToday = false;

  DateTime? _punchInDate;
  DateTime? _logoutDate;

  DateTime? _teaBreakStart;
  DateTime? _lunchBreakStart;

  String? _teaBreakTime;
  String? _lunchBreakTime;

  Duration _totalTeaBreakDuration = Duration.zero;
  Duration _totalLunchBreakDuration = Duration.zero;

  // =========================
  // Punch In
  // =========================

  void startTimer() {
    final now = DateTime.now();

    // Reset on next day
    if (_punchInDate != null &&
        (_punchInDate!.year != now.year ||
            _punchInDate!.month != now.month ||
            _punchInDate!.day != now.day)) {
      _attendanceSeconds = 0;

      _totalTeaBreakDuration = Duration.zero;
      _totalLunchBreakDuration = Duration.zero;

      _isLoggedOutToday = false;

      _logoutDate = null;
    }

    if (_isLoggedOutToday) return;

    if (_isRunning) return;

    _punchInDate = now;

    _isRunning = true;

    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (!_isTeaBreak && !_isLunchBreak) {
        _attendanceSeconds++;
      }
    });
  }

  // =========================
  // Tea Break
  // =========================

  void startTeaBreak() {
    if (_isTeaBreak) return;

    _isTeaBreak = true;
    _teaBreakStart = DateTime.now();

    _teaBreakTime = DateFormat('hh:mm a').format(_teaBreakStart!);
  }

  void endTeaBreak() {
    if (!_isTeaBreak || _teaBreakStart == null) return;

    final spent = DateTime.now().difference(_teaBreakStart!);

    _totalTeaBreakDuration += spent;

    _attendanceSeconds += spent.inSeconds;

    _teaBreakStart = null;
    _isTeaBreak = false;
  }

  // =========================
  // Lunch Break
  // =========================

  void startLunchBreak() {
    if (_isLunchBreak) return;

    _isLunchBreak = true;
    _lunchBreakStart = DateTime.now();

    _lunchBreakTime = DateFormat('hh:mm a').format(_lunchBreakStart!);
  }

  void endLunchBreak() {
    if (!_isLunchBreak || _lunchBreakStart == null) return;

    final spent = DateTime.now().difference(_lunchBreakStart!);

    _totalLunchBreakDuration += spent;

    // Add lunch break time into total attendance
    _attendanceSeconds += spent.inSeconds;

    _lunchBreakStart = null;
    _isLunchBreak = false;
  }

  // =========================
  // Logout
  // =========================

  void logout() {
    if (_isTeaBreak && _teaBreakStart != null) {
      final spent = DateTime.now().difference(_teaBreakStart!);

      _totalTeaBreakDuration += spent;

      _teaBreakStart = null;
      _isTeaBreak = false;
    }

    if (_isLunchBreak && _lunchBreakStart != null) {
      final spent = DateTime.now().difference(_lunchBreakStart!);

      _totalLunchBreakDuration += spent;

      _lunchBreakStart = null;
      _isLunchBreak = false;
    }

    _timer?.cancel();
    _timer = null;

    _isRunning = false;
    _isLoggedOutToday = true;

    _logoutDate = DateTime.now();
  }

  String get workingHours {
    final breakSeconds =
        _totalTeaBreakDuration.inSeconds + _totalLunchBreakDuration.inSeconds;

    final workingSeconds = _attendanceSeconds - breakSeconds;

    final hours = (workingSeconds ~/ 3600).toString().padLeft(2, '0');

    final minutes = ((workingSeconds % 3600) ~/ 60).toString().padLeft(2, '0');

    final seconds = (workingSeconds % 60).toString().padLeft(2, '0');

    return '$hours:$minutes:$seconds';
  }

  // =========================
  // Timer Formatting
  // =========================

  String getFormattedTime() {
    final hours = (_attendanceSeconds ~/ 3600).toString().padLeft(2, '0');

    final minutes = ((_attendanceSeconds % 3600) ~/ 60).toString().padLeft(
      2,
      '0',
    );

    final seconds = (_attendanceSeconds % 60).toString().padLeft(2, '0');

    return '$hours:$minutes:$seconds';
  }

  String formatDuration(Duration duration) {
    final hours = duration.inHours.toString().padLeft(2, '0');

    final minutes = (duration.inMinutes % 60).toString().padLeft(2, '0');

    final seconds = (duration.inSeconds % 60).toString().padLeft(2, '0');

    return '$hours hrs:$minutes min:$seconds';
  }

  // =========================
  // Firebase Fields
  // =========================

  String get todayDate => DateFormat('dd MMM yyyy').format(DateTime.now());

  String get punchInTime =>
      _punchInDate == null ? '' : DateFormat('hh:mm a').format(_punchInDate!);

  String get logoutTime =>
      _logoutDate == null ? '' : DateFormat('hh:mm a').format(_logoutDate!);

  String get teaBreakSpendTime => formatDuration(_totalTeaBreakDuration);

  String get lunchBreakSpendTime => formatDuration(_totalLunchBreakDuration);

  String get totalHours => getFormattedTime();

  // =========================
  // Firebase Timestamp Getters
  // =========================

  DateTime? get punchInDateTime => _punchInDate;

  DateTime? get logoutDateTime => _logoutDate;

  Duration get totalTeaBreakDuration => _totalTeaBreakDuration;

  Duration get totalLunchBreakDuration => _totalLunchBreakDuration;

  // =========================
  // Getters
  // =========================

  int get attendanceSeconds => _attendanceSeconds;

  bool get isRunning => _isRunning;

  bool get isTeaBreak => _isTeaBreak;

  bool get isLunchBreak => _isLunchBreak;

  bool get isLoggedOutToday => _isLoggedOutToday;

  String get teaBreakTime => _teaBreakTime ?? '';

  String get lunchBreakTime => _lunchBreakTime ?? '';

  // =========================
  // Reset
  // =========================

  void stopTimer() {
    _timer?.cancel();

    _timer = null;

    _attendanceSeconds = 0;

    _isRunning = false;
    _isTeaBreak = false;
    _isLunchBreak = false;
    _isLoggedOutToday = false;

    _teaBreakStart = null;
    _lunchBreakStart = null;

    _punchInDate = null;
    _logoutDate = null;

    _totalTeaBreakDuration = Duration.zero;
    _totalLunchBreakDuration = Duration.zero;
  }

  void restoreFromPunchIn(DateTime punchInTime) {
    if (_isRunning) return;

    _punchInDate = punchInTime;

    _attendanceSeconds = DateTime.now()
        .difference(punchInTime)
        .inSeconds;

    _isRunning = true;

    _timer?.cancel();

    _timer = Timer.periodic(
      const Duration(seconds: 1),
          (_) {
        if (!_isTeaBreak && !_isLunchBreak) {
          _attendanceSeconds++;
        }
      },
    );
  }
}
