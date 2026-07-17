import 'package:employeestaffapp/core/adapativelayout.dart';
import 'package:flutter/material.dart';

class LeaveBalanceCard extends StatelessWidget {
  const LeaveBalanceCard({super.key});

  // 🔸 Dummy data for design purposes only — replace with real values later
  static const int _casualUsed = 6;
  static const int _casualTotal = 12;
  static const int _sickUsed = 4;
  static const int _sickTotal = 8;
  static const int _paidUsed = 10;
  static const int _paidTotal = 15;

  @override
  Widget build(BuildContext context) {
    return AdaptiveLayout(
      mobilePortrait: _mobileCard(),
      mobileLandscape: _mobileCard(),

      tabletPortrait: _tabletCard(),
      tabletLandscape: _tabletCard(),

      websiteMobile: _mobileCard(),
      websiteDesktop: _desktopCard(),
    );
  }

  /// ===========================================================
  /// MOBILE — compact, only Casual + Sick rows shown, smaller button
  /// ===========================================================
  Widget _mobileCard() {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.symmetric(horizontal: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(.04),
            blurRadius: 14,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 6,
                height: 6,
                margin: const EdgeInsets.only(right: 6),
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: Color(0xff9B5DE5),
                ),
              ),
              const Text(
                "Leave Balance",
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                  color: Color(0xff2B2D42),
                ),
              ),
            ],
          ),

          const SizedBox(height: 12),

          _leaveRow(
            label: "Casual Leave",
            used: _casualUsed,
            total: _casualTotal,
            color: const Color(0xff9B5DE5),
            labelFontSize: 11,
            valueFontSize: 11,
            barHeight: 5,
          ),

          const SizedBox(height: 8),

          _leaveRow(
            label: "Sick Leave",
            used: _sickUsed,
            total: _sickTotal,
            color: const Color(0xff2A9D8F),
            labelFontSize: 11,
            valueFontSize: 11,
            barHeight: 5,
          ),

          const SizedBox(height: 12),

          SizedBox(
            width: double.infinity,
            height: 34,
            child: ElevatedButton(
              onPressed: () {
                // Hook up leave request navigation later
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xff5B6FE0),
                foregroundColor: Colors.white,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: const Text(
                "Apply for Leave",
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// ===========================================================
  /// TABLET — same 2-row layout as mobile, slightly larger
  /// ===========================================================
  Widget _tabletCard() {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.symmetric(horizontal: 10),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(.04),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 7,
                height: 7,
                margin: const EdgeInsets.only(right: 7),
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: Color(0xff9B5DE5),
                ),
              ),
              const Text(
                "Leave Balance",
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: Color(0xff2B2D42),
                ),
              ),
            ],
          ),

          const SizedBox(height: 14),

          _leaveRow(
            label: "Casual",
            used: _casualUsed,
            total: _casualTotal,
            color: const Color(0xff9B5DE5),
            labelFontSize: 11,
            valueFontSize: 11,
            barHeight: 5,
          ),

          const SizedBox(height: 9),

          _leaveRow(
            label: "Sick",
            used: _sickUsed,
            total: _sickTotal,
            color: const Color(0xff2A9D8F),
            labelFontSize: 11,
            valueFontSize: 11,
            barHeight: 5,
          ),

          const SizedBox(height: 12),

          SizedBox(
            width: double.infinity,
            height: 34,
            child: ElevatedButton(
              onPressed: () {
                // Hook up leave request navigation later
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xff5B6FE0),
                foregroundColor: Colors.white,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(9),
                ),
              ),
              child: const Text(
                "Apply for Leave",
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// ===========================================================
  /// DESKTOP — original design, unchanged, all 3 leave types shown
  /// ===========================================================
  Widget _desktopCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(.04),
            blurRadius: 18,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 8,
                height: 8,
                margin: const EdgeInsets.only(right: 8),
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: Color(0xff9B5DE5),
                ),
              ),
              const Text(
                "Leave Balance",
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                  color: Color(0xff2B2D42),
                ),
              ),
            ],
          ),

          const SizedBox(height: 16),

          _leaveRow(
            label: "Casual Leave",
            used: _casualUsed,
            total: _casualTotal,
            color: const Color(0xff9B5DE5),
            labelFontSize: 12,
            valueFontSize: 12,
            barHeight: 6,
          ),

          const SizedBox(height: 12),

          _leaveRow(
            label: "Sick Leave",
            used: _sickUsed,
            total: _sickTotal,
            color: const Color(0xff2A9D8F),
            labelFontSize: 12,
            valueFontSize: 12,
            barHeight: 6,
          ),

          const SizedBox(height: 12),

          _leaveRow(
            label: "Paid Leave",
            used: _paidUsed,
            total: _paidTotal,
            color: const Color(0xffE8A23A),
            labelFontSize: 12,
            valueFontSize: 12,
            barHeight: 6,
          ),

          const SizedBox(height: 16),

          SizedBox(
            width: double.infinity,
            height: 40,
            child: ElevatedButton(
              onPressed: () {
                // Hook up leave request navigation later
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xff5B6FE0),
                foregroundColor: Colors.white,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              child: const Text(
                "+  Apply for Leave",
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// ===========================================================
  /// SHARED LEAVE ROW — reused by all 3 layouts with different sizing
  /// ===========================================================
  Widget _leaveRow({
    required String label,
    required int used,
    required int total,
    required Color color,
    required double labelFontSize,
    required double valueFontSize,
    required double barHeight,
  }) {
    final progress = total > 0 ? used / total : 0.0;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              label,
              style: TextStyle(
                fontSize: labelFontSize,
                color: Colors.grey.shade600,
              ),
            ),
            Text(
              "$used / $total",
              style: TextStyle(
                fontSize: valueFontSize,
                fontWeight: FontWeight.bold,
                color: const Color(0xff2B2D42),
              ),
            ),
          ],
        ),
        const SizedBox(height: 4),
        ClipRRect(
          borderRadius: BorderRadius.circular(4),
          child: LinearProgressIndicator(
            value: progress.clamp(0.0, 1.0),
            minHeight: barHeight,
            backgroundColor: const Color(0xffEEF0F8),
            valueColor: AlwaysStoppedAnimation<Color>(color),
          ),
        ),
      ],
    );
  }
}