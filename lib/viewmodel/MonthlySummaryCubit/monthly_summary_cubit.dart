import 'dart:async';
import 'package:employeestaffapp/model/monthly_summary_model.dart';
import 'package:employeestaffapp/repository/MonthlySummaryRepository/monthly_summary_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class MonthlySummaryCubit extends Cubit<MonthlySummaryModel> {
  final MonthlySummaryRepository repository;
  StreamSubscription<MonthlySummaryModel>? _subscription;

  MonthlySummaryCubit(this.repository) : super(const MonthlySummaryModel());

  /// Call this once when the Home screen loads, passing the staff's id.
  void loadSummary(String staffId) {
    _subscription?.cancel();
    _subscription = repository.watchSummary(staffId).listen((summary) {
      emit(summary);
    });
  }

  @override
  Future<void> close() {
    _subscription?.cancel();
    return super.close();
  }
}