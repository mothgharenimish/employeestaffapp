import 'package:employeestaffapp/model/leave-request-model.dart';
import 'package:employeestaffapp/model/staffmodel.dart';
import 'package:employeestaffapp/repository/HRLeaveRepository/hrleaverepository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HrLeaveCubit extends Cubit<String> {
  final HrLeaveRepository repository;

  HrLeaveCubit(this.repository) : super('');

  Stream<List<LeaveRequestModel>>
  getAllLeaves() {
    return repository.getAllLeaves();
  }

  Future<void> approveLeave({
    required String leaveId,
    required StaffModel hr,
    required String remark,
  }) async {
    try {
      emit('loading');

      await repository.approveLeave(
        leaveId: leaveId,
        hr: hr,
        remark: remark,
      );

      emit('approved');
    } catch (e) {
      emit(e.toString());
    }
  }

  Future<void> rejectLeave({
    required String leaveId,
    required StaffModel hr,
    required String remark,
  }) async {
    try {
      emit('loading');

      await repository.rejectLeave(
        leaveId: leaveId,
        hr: hr,
        remark: remark,
      );

      emit('rejected');
    } catch (e) {
      emit(e.toString());
    }
  }
}