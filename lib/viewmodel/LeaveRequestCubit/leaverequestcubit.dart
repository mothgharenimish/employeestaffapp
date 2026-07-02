import 'package:employeestaffapp/model/leave-request-model.dart';
import 'package:employeestaffapp/model/staffmodel.dart';
import 'package:employeestaffapp/repository/LeaveRepository/leaverepository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LeaveCubit extends Cubit<String> {
  final LeaveRepository repository;

  LeaveCubit(this.repository) : super('');

  Future<void> applyLeave({
    required StaffModel staff,
    required String leaveType,
    required String reason,
    required String description,
    required String fromDate,
    required String toDate,
    required String totalDays,
  }) async {
    try {
      emit('loading');

      await repository.applyLeave(
        staff: staff,
        leaveType: leaveType,
        reason: reason,
        description: description,
        fromDate: fromDate,
        toDate: toDate,
        totalDays: totalDays,
      );

      emit('success');
    } catch (e) {
      emit(e.toString());
    }
  }

  Future<void> cancelLeave(String leaveId) async {
    try {
      emit('loading');

      await repository.cancelLeave(leaveId);

      emit('cancelled');
    } catch (e) {
      emit(e.toString());
    }
  }

  Stream<List<LeaveRequestModel>>
  getMyLeaves(String employeeId) {
    return repository.getMyLeaves(
      employeeId,
    );
  }
}