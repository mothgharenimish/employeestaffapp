import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:employeestaffapp/model/attendance_record_model.dart';
import 'package:intl/intl.dart';

class AttendanceFirestoreRepository {
  final FirebaseFirestore _firestore =
      FirebaseFirestore.instance;

  Future<void> saveAttendanceRecord({
    required String staffId,
    required AttendanceRecordModel record,
  }) async {
    try {
      final docRef = _firestore
          .collection('staff')
          .doc(staffId)
          .collection('attendancerecord')
          .doc();

      await docRef.set({
        ...record.toJson(),
        'id': docRef.id,
        'createdAt': FieldValue.serverTimestamp(),
      });
    } catch (e) {
      throw Exception(
        'Failed to save attendance record: $e',
      );
    }
  }

  Future<List<AttendanceRecordModel>>
  getAttendanceRecords({
    required String staffId,
  }) async {
    try {
      final snapshot = await _firestore
          .collection('staff')
          .doc(staffId)
          .collection('attendancerecord')
          .orderBy('createdAt', descending: true)
          .get();

      return snapshot.docs.map((doc) {
        return AttendanceRecordModel.fromMap(
          doc.id,
          doc.data(),
        );
      }).toList();
    } catch (e) {
      throw Exception(
        'Failed to fetch attendance records: $e',
      );
    }
  }

  Future<void> deleteAttendanceRecord({
    required String staffId,
    required String attendanceId,
  }) async {
    try {
      await _firestore
          .collection('staff')
          .doc(staffId)
          .collection('attendancerecord')
          .doc(attendanceId)
          .delete();
    } catch (e) {
      throw Exception(
        'Failed to delete attendance record: $e',
      );
    }
  }

  Future<bool> hasAttendanceForToday({
    required String staffId,
  }) async {
    try {
      final today =
      DateFormat('dd MMM yyyy').format(DateTime.now());

      final snapshot = await _firestore
          .collection('staff')
          .doc(staffId)
          .collection('attendancerecord')
          .where('todayDate', isEqualTo: today)
          .limit(1)
          .get();

      return snapshot.docs.isNotEmpty;
    } catch (e) {
      throw Exception(
        'Failed to check today attendance: $e',
      );
    }
  }
  Future<List<AttendanceRecordModel>> getCurrentWeekAttendance({
    required String staffId,
  }) async {
    try {
      final snapshot = await _firestore
          .collection('staff')
          .doc(staffId)
          .collection('attendancerecord')
          .orderBy('createdAt', descending: true)
          .limit(14)
          .get();

      final now = DateTime.now();
      final startOfWeek = DateTime(now.year, now.month, now.day)
          .subtract(Duration(days: now.weekday - 1));

      return snapshot.docs
          .map((doc) => AttendanceRecordModel.fromMap(doc.id, doc.data()))
          .where((record) {
        try {
          final recordDate = DateFormat('dd MMM yyyy').parse(record.todayDate);
          return !recordDate.isBefore(startOfWeek);
        } catch (_) {
          return false;
        }
      }).toList();
    } catch (e) {
      throw Exception('Failed to fetch weekly attendance: $e');
    }
  }
}