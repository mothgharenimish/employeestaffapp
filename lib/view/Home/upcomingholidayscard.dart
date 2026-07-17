import 'package:employeestaffapp/core/adapativelayout.dart';
import 'package:flutter/material.dart';

class UpcomingHolidaysCard extends StatelessWidget {
  const UpcomingHolidaysCard({super.key});

  static const List<_Holiday> _holidays = [
    _Holiday(date: "15", month: "Aug", day: "Sat", name: "Independence Day"),
    _Holiday(date: "02", month: "Oct", day: "Fri", name: "Gandhi Jayanti"),
    _Holiday(date: "12", month: "Nov", day: "Thu", name: "Diwali"),
  ];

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
  /// MOBILE — holidays stacked vertically, full width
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
                  color: Color(0xffE8A23A),
                ),
              ),
              const Text(
                "Upcoming Holidays",
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                  color: Color(0xff2B2D42),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Column(
            children: List.generate(_holidays.length * 2 - 1, (index) {
              if (index.isOdd) return const SizedBox(height: 8);
              return _holidayTile(
                _holidays[index ~/ 2],
                dateFontSize: 16,
                monthFontSize: 9,
                nameFontSize: 11,
                dayFontSize: 9,
                padding: 10,
              );
            }),
          ),
        ],
      ),
    );
  }

  /// ===========================================================
  /// TABLET — horizontal row, all 3 holidays shown
  /// ===========================================================
  /// ===========================================================
  /// TABLET — holidays stacked vertically in a column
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
                  color: Color(0xffE8A23A),
                ),
              ),
              const Text(
                "Upcoming Holidays",
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: Color(0xff2B2D42),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Column(
            children: List.generate(_holidays.length * 2 - 1, (index) {
              if (index.isOdd) return const SizedBox(height: 10);
              return _holidayTile(
                _holidays[index ~/ 2],
                dateFontSize: 18,
                monthFontSize: 10,
                nameFontSize: 12,
                dayFontSize: 10,
                padding: 12,
              );
            }),
          ),
        ],
      ),
    );
  }

  /// ===========================================================
  /// DESKTOP — horizontal row, slightly larger, matches other desktop cards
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
                  color: Color(0xffE8A23A),
                ),
              ),
              const Text(
                "Upcoming Holidays",
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                  color: Color(0xff2B2D42),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: List.generate(_holidays.length * 2 - 1, (index) {
              if (index.isOdd) return const SizedBox(width: 16);
              final holiday = _holidays[index ~/ 2];
              return Expanded(
                child: _holidayTile(
                  holiday,
                  dateFontSize: 20,
                  monthFontSize: 11,
                  nameFontSize: 12,
                  dayFontSize: 11,
                  padding: 14,
                ),
              );
            }),
          ),
        ],
      ),
    );
  }

  /// ===========================================================
  /// SHARED HOLIDAY TILE — reused by all 3 layouts with different sizing
  /// ===========================================================
  Widget _holidayTile(
      _Holiday holiday, {
        required double dateFontSize,
        required double monthFontSize,
        required double nameFontSize,
        required double dayFontSize,
        required double padding,
      }) {
    return Container(
      padding: EdgeInsets.all(padding),
      decoration: BoxDecoration(
        color: const Color(0xffFFF8EC),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Column(
            children: [
              Text(
                holiday.date,
                style: TextStyle(
                  fontSize: dateFontSize,
                  fontWeight: FontWeight.bold,
                  color: const Color(0xffE8A23A),
                ),
              ),
              Text(
                holiday.month,
                style: TextStyle(fontSize: monthFontSize, color: Colors.grey.shade600),
              ),
            ],
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  holiday.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: nameFontSize,
                    fontWeight: FontWeight.w600,
                    color: const Color(0xff2B2D42),
                  ),
                ),
                Text(
                  holiday.day,
                  style: TextStyle(fontSize: dayFontSize, color: Colors.grey.shade500),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Holiday {
  final String date;
  final String month;
  final String day;
  final String name;

  const _Holiday({
    required this.date,
    required this.month,
    required this.day,
    required this.name,
  });
}