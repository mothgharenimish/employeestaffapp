import 'package:employeestaffapp/model/staffmodel.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../repository/staff_repository.dart';

class StaffCubit extends Cubit<StaffModel?> {
  StaffCubit() : super(null);

  final StaffRepository repository = StaffRepository();

  Future<void> getStaffData() async {
    StaffModel? staff = await repository.getStaffData();
    emit(staff);
  }

  /// ✅ Call this immediately on logout/sign-out, BEFORE FirebaseAuth.signOut()
  /// completes, so no screen can briefly render with the previous user's data.
  void reset() {
    emit(null);
  }
}