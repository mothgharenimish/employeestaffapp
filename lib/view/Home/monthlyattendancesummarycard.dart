import 'package:employeestaffapp/core/adapativelayout.dart';
import 'package:employeestaffapp/model/monthly_summary_model.dart';
import 'package:employeestaffapp/viewmodel/MonthlySummaryCubit/monthly_summary_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class MonthlyAttendanceSummaryCard extends StatelessWidget {
  const MonthlyAttendanceSummaryCard({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<MonthlySummaryCubit, MonthlySummaryModel>(
      builder: (context, summary) {
        return AdaptiveLayout(
          mobilePortrait: _mobileCard(summary),
          mobileLandscape: _mobileCard(summary),
          tabletPortrait: _tabletCard(summary),
          tabletLandscape: _tabletCard(summary),
          websiteMobile: _mobileCard(summary),
          websiteDesktop: _desktopCard(summary),
        );
      },
    );
  }

  Widget _mobileCard(MonthlySummaryModel summary) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.symmetric(horizontal: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(.04), blurRadius: 14, offset: const Offset(0, 5)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(width: 6, height: 6, margin: const EdgeInsets.only(right: 6),
                  decoration: const BoxDecoration(shape: BoxShape.circle, color: Color(0xff5B6FE0))),
              const Text("Monthly Summary",
                  style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: Color(0xff2B2D42))),
              const Spacer(),
              Text(_monthYearLabel(), style: TextStyle(fontSize: 10, color: Colors.grey.shade500)),
            ],
          ),
          const SizedBox(height: 12),
          _statGrid(summary, valueFontSize: 18, labelFontSize: 10, padding: 10, gap: 8),
        ],
      ),
    );
  }

  Widget _tabletCard(MonthlySummaryModel summary) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.symmetric(horizontal: 10),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(.04), blurRadius: 16, offset: const Offset(0, 6)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(width: 7, height: 7, margin: const EdgeInsets.only(right: 7),
                  decoration: const BoxDecoration(shape: BoxShape.circle, color: Color(0xff5B6FE0))),
              const Text("Monthly Summary",
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Color(0xff2B2D42))),
              const Spacer(),
              Text(_monthYearLabel(), style: TextStyle(fontSize: 10, color: Colors.grey.shade500)),
            ],
          ),
          const SizedBox(height: 14),
          _statGrid(summary, valueFontSize: 20, labelFontSize: 10, padding: 11, gap: 10),
        ],
      ),
    );
  }

  Widget _desktopCard(MonthlySummaryModel summary) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(.04), blurRadius: 18, offset: const Offset(0, 6)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(width: 8, height: 8, margin: const EdgeInsets.only(right: 8),
                  decoration: const BoxDecoration(shape: BoxShape.circle, color: Color(0xff5B6FE0))),
              const Text("Monthly Summary",
                  style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: Color(0xff2B2D42))),
              const Spacer(),
              Text(_monthYearLabel(), style: TextStyle(fontSize: 11, color: Colors.grey.shade500)),
            ],
          ),
          const SizedBox(height: 16),
          _statGrid(summary, valueFontSize: 22, labelFontSize: 11, padding: 12, gap: 12),
        ],
      ),
    );
  }

  Widget _statGrid(
      MonthlySummaryModel summary, {
        required double valueFontSize,
        required double labelFontSize,
        required double padding,
        required double gap,
      }) {
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: _statTile(
                value: summary.present.toString(),
                label: "Present",
                valueColor: const Color(0xff2A9D8F),
                bgColor: const Color(0xffF0FBF7),
                valueFontSize: valueFontSize,
                labelFontSize: labelFontSize,
                padding: padding,
              ),
            ),
            SizedBox(width: gap),
            Expanded(
              child: _statTile(
                value: summary.absent.toString(),
                label: "Absent",
                valueColor: const Color(0xffE76F51),
                bgColor: const Color(0xffFDF1F1),
                valueFontSize: valueFontSize,
                labelFontSize: labelFontSize,
                padding: padding,
              ),
            ),
          ],
        ),
        SizedBox(height: gap),
        Row(
          children: [
            Expanded(
              child: _statTile(
                value: summary.late.toString(),
                label: "Late",
                valueColor: const Color(0xffE8A23A),
                bgColor: const Color(0xffFFF8EC),
                valueFontSize: valueFontSize,
                labelFontSize: labelFontSize,
                padding: padding,
              ),
            ),
            SizedBox(width: gap),
            Expanded(
              child: _statTile(
                value: summary.leave.toString(),
                label: "Leave",
                valueColor: const Color(0xff5B6FE0),
                bgColor: const Color(0xffEEF1FE),
                valueFontSize: valueFontSize,
                labelFontSize: labelFontSize,
                padding: padding,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _statTile({
    required String value,
    required String label,
    required Color valueColor,
    required Color bgColor,
    required double valueFontSize,
    required double labelFontSize,
    required double padding,
  }) {
    return Container(
      padding: EdgeInsets.all(padding),
      decoration: BoxDecoration(color: bgColor, borderRadius: BorderRadius.circular(14)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(value, style: TextStyle(fontSize: valueFontSize, fontWeight: FontWeight.bold, color: valueColor)),
          const SizedBox(height: 2),
          Text(label, style: TextStyle(fontSize: labelFontSize, color: Colors.grey.shade600)),
        ],
      ),
    );
  }

  String _monthYearLabel() {
    final now = DateTime.now();
    const months = ["Jan","Feb","Mar","Apr","May","Jun","Jul","Aug","Sep","Oct","Nov","Dec"];
    return "${months[now.month - 1]} ${now.year}";
  }
}