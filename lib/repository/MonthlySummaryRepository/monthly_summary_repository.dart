import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:employeestaffapp/model/monthly_summary_model.dart';
import 'package:intl/intl.dart';

class MonthlySummaryRepository {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  /// e.g. "2026-07"
  String get _currentMonthId => DateFormat('yyyy-MM').format(DateTime.now());

  DocumentReference<Map<String, dynamic>> _docRef(String staffId) {
    return _firestore
        .collection('staff')
        .doc(staffId)
        .collection('monthlySummary')
        .doc(_currentMonthId);
  }

  /// Real-time stream of this month's summary — used by the Cubit.
  Stream<MonthlySummaryModel> watchSummary(String staffId) {
    return _docRef(staffId).snapshots().map((snap) {
      if (!snap.exists) return const MonthlySummaryModel();
      return MonthlySummaryModel.fromMap(snap.data()!);
    });
  }

  /// Call this once a day is completed (e.g. at logout).
  Future<void> incrementPresent(String staffId) async {
    await _docRef(staffId).set(
      {'present': FieldValue.increment(1)},
      SetOptions(merge: true),
    );
  }

  /// Call this instead of incrementPresent when the punch-in was late.
  Future<void> incrementLate(String staffId) async {
    await _docRef(staffId).set(
      {'late': FieldValue.increment(1)},
      SetOptions(merge: true),
    );
  }

  /// Call this when a leave request becomes finally approved.
  Future<void> incrementLeave(String staffId) async {
    await _docRef(staffId).set(
      {'leave': FieldValue.increment(1)},
      SetOptions(merge: true),
    );
  }

  /// Call this from wherever you mark a missed working day as absent.
  Future<void> incrementAbsent(String staffId) async {
    await _docRef(staffId).set(
      {'absent': FieldValue.increment(1)},
      SetOptions(merge: true),
    );
  }
}