import 'package:employeestaffapp/core/adapativelayout.dart';
import 'package:employeestaffapp/model/attendance_record_model.dart';
import 'package:employeestaffapp/repository/AttendanceRepository/attendancefirestorerepository.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class WeeklyWorkHoursCard extends StatefulWidget {
  final String staffId;

  const WeeklyWorkHoursCard({super.key, required this.staffId});

  @override
  State<WeeklyWorkHoursCard> createState() => WeeklyWorkHoursCardState();
}

class WeeklyWorkHoursCardState extends State<WeeklyWorkHoursCard> {
  static const List<String> _days = ["Mon", "Tue", "Wed", "Thu", "Fri", "Sat", "Sun"];
  static const double _targetHours = 8.0;
  static const double _maxY = 24.0;

  final AttendanceFirestoreRepository _firestoreRepo =
  AttendanceFirestoreRepository();

  List<double> _hours = List.filled(7, 0.0);
  bool _isLoading = true;

  int _requestId = 0; // ✅ tracks the most recent fetch request

  int get _todayIndex => DateTime.now().weekday - 1; // 0 = Mon .. 6 = Sun

  @override
  void initState() {
    super.initState();
    _loadWeeklyData();
  }

  @override
  void didUpdateWidget(covariant WeeklyWorkHoursCard oldWidget) {
    super.didUpdateWidget(oldWidget);
    // ✅ If the staffId actually changed (different employee), reload fresh data
    if (oldWidget.staffId != widget.staffId) {
      _loadWeeklyData();
    }
  }

  /// Public method — call this from outside (via GlobalKey) to force a
  /// fresh reload, e.g. right after a logout saves a new attendance record.
  Future<void> refresh() => _loadWeeklyData();

  Future<void> _loadWeeklyData() async {
    final int thisRequestId = ++_requestId; // ✅ stamp this specific call
    final String requestedStaffId = widget.staffId; // ✅ capture at call time

    if (mounted) {
      setState(() => _isLoading = true);
    }

    try {
      final records = await _firestoreRepo.getCurrentWeekAttendance(
        staffId: requestedStaffId,
      );

      // ✅ Discard this result if a newer request has started since,
      // or if staffId has changed again while this was in flight.
      if (!mounted ||
          thisRequestId != _requestId ||
          widget.staffId != requestedStaffId) {
        return;
      }

      final mapped = List<double>.filled(7, 0.0);

      for (final record in records) {
        try {
          final recordDate = DateFormat('dd MMM yyyy').parse(record.todayDate);
          final weekdayIndex = recordDate.weekday - 1; // 0 = Mon .. 6 = Sun
          mapped[weekdayIndex] = _parseHoursString(record.totalHours);
        } catch (_) {
          // Skip malformed records rather than crashing the whole card
        }
      }

      setState(() {
        _hours = mapped;
        _isLoading = false;
      });
    } catch (_) {
      if (mounted && thisRequestId == _requestId) {
        setState(() => _isLoading = false);
      }
    }
  }

  /// Parses "HH:MM:SS" (as produced by Attendancerepository.getFormattedTime /
  /// totalHours) into decimal hours, e.g. "08:30:00" -> 8.5
  double _parseHoursString(String hhmmss) {
    final parts = hhmmss.split(':');
    if (parts.length != 3) return 0.0;
    final h = int.tryParse(parts[0]) ?? 0;
    final m = int.tryParse(parts[1]) ?? 0;
    final s = int.tryParse(parts[2]) ?? 0;
    return h + (m / 60) + (s / 3600);
  }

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

  double get _totalHours => _hours.fold<double>(0, (a, b) => a + b);

  /// ===========================================================
  /// MOBILE
  /// ===========================================================
  Widget _mobileCard() {
    return Container(
      width: double.infinity,
      height: 210,
      margin: const EdgeInsets.symmetric(horizontal: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xff592720),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(.18),
            blurRadius: 14,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: _isLoading
          ? const Center(
        child: CircularProgressIndicator(color: Colors.white70),
      )
          : Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 6,
                height: 6,
                margin: const EdgeInsets.only(right: 6),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.greenAccent,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.greenAccent.withOpacity(.7),
                      blurRadius: 4,
                      spreadRadius: 1,
                    ),
                  ],
                ),
              ),
              const Text(
                "Weekly Work Hours",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const Spacer(),
              Text(
                "${_totalHours.toStringAsFixed(1)}h",
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Expanded(
            child: _buildChart(
              barWidth: 12,
              valueFontSize: 9,
              dayFontSize: 9,
              bottomReservedSize: 16,
            ),
          ),
        ],
      ),
    );
  }

  /// ===========================================================
  /// TABLET
  /// ===========================================================
  Widget _tabletCard() {
    return Container(
      width: double.infinity,
      height: 260,
      margin: const EdgeInsets.symmetric(horizontal: 10),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xff592720),
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(.18),
            blurRadius: 16,
            offset: const Offset(0, 7),
          ),
        ],
      ),
      child: _isLoading
          ? const Center(
        child: CircularProgressIndicator(color: Colors.white70),
      )
          : Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          width: 7,
                          height: 7,
                          margin: const EdgeInsets.only(right: 7, top: 2),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.greenAccent,
                            boxShadow: [
                              BoxShadow(
                                color: Colors.greenAccent.withOpacity(.7),
                                blurRadius: 5,
                                spreadRadius: 1,
                              ),
                            ],
                          ),
                        ),
                        const Text(
                          "Weekly Work Hours",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 2),
                    Text(
                      "Live · Updated just now",
                      style: TextStyle(
                        color: Colors.white.withOpacity(.5),
                        fontSize: 10,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(.08),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: Colors.white.withOpacity(.10)),
                ),
                child: Column(
                  children: [
                    Text(
                      "${_totalHours.toStringAsFixed(1)}h",
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      "this week",
                      style: TextStyle(
                        color: Colors.white.withOpacity(.5),
                        fontSize: 8,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Expanded(
            child: _buildChart(
              barWidth: 13,
              valueFontSize: 9,
              dayFontSize: 10,
              bottomReservedSize: 20,
            ),
          ),
          const SizedBox(height: 6),
          Row(
            children: [
              _legendDot(const Color(0xff2A9D8F), "Today"),
              const SizedBox(width: 12),
              _legendDot(const Color(0xffCB6B4A), "Past days"),
              const SizedBox(width: 12),
              Container(width: 10, height: 2, color: Colors.amberAccent.withOpacity(.6)),
              const SizedBox(width: 4),
              Text(
                "Target",
                style: TextStyle(color: Colors.white.withOpacity(.5), fontSize: 10),
              ),
            ],
          ),
        ],
      ),
    );
  }

  /// ===========================================================
  /// DESKTOP
  /// ===========================================================
  Widget _desktopCard() {
    return Container(
      width: double.infinity,
      height: 320,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xff592720),
        borderRadius: BorderRadius.circular(28),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(.18),
            blurRadius: 18,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: _isLoading
          ? const Center(
        child: CircularProgressIndicator(color: Colors.white70),
      )
          : Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          width: 7,
                          height: 7,
                          margin: const EdgeInsets.only(right: 7, top: 2),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.greenAccent,
                            boxShadow: [
                              BoxShadow(
                                color: Colors.greenAccent.withOpacity(.7),
                                blurRadius: 5,
                                spreadRadius: 1,
                              ),
                            ],
                          ),
                        ),
                        const Text(
                          "Weekly Work Hours",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 3),
                    Text(
                      "Live · Updated just now",
                      style: TextStyle(
                        color: Colors.white.withOpacity(.5),
                        fontSize: 11,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(.08),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.white.withOpacity(.10)),
                ),
                child: Column(
                  children: [
                    Text(
                      "${_totalHours.toStringAsFixed(1)}h",
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      "this week",
                      style: TextStyle(
                        color: Colors.white.withOpacity(.5),
                        fontSize: 9,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Expanded(
            child: _buildChart(
              barWidth: 16,
              valueFontSize: 11,
              dayFontSize: 11,
              bottomReservedSize: 24,
            ),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              _legendDot(const Color(0xff2A9D8F), "Today"),
              const SizedBox(width: 14),
              _legendDot(const Color(0xffCB6B4A), "Past days"),
              const SizedBox(width: 14),
              Container(width: 12, height: 2, color: Colors.amberAccent.withOpacity(.6)),
              const SizedBox(width: 5),
              Text(
                "Target",
                style: TextStyle(color: Colors.white.withOpacity(.5), fontSize: 11),
              ),
            ],
          ),
        ],
      ),
    );
  }

  /// ===========================================================
  /// SHARED CHART
  /// ===========================================================
  Widget _buildChart({
    required double barWidth,
    required double valueFontSize,
    required double dayFontSize,
    required double bottomReservedSize,
  }) {
    return Stack(
      children: [
        LayoutBuilder(
          builder: (context, constraints) {
            final plotHeight = constraints.maxHeight - bottomReservedSize;

            return Stack(
              children: [
                BarChart(
                  BarChartData(
                    maxY: _maxY,
                    minY: 0,
                    alignment: BarChartAlignment.spaceAround,
                    gridData: FlGridData(
                      show: true,
                      drawVerticalLine: false,
                      horizontalInterval: 4,
                      getDrawingHorizontalLine: (value) => FlLine(
                        color: Colors.white.withOpacity(.06),
                        strokeWidth: 1,
                      ),
                    ),
                    borderData: FlBorderData(show: false),
                    extraLinesData: ExtraLinesData(
                      horizontalLines: [
                        HorizontalLine(
                          y: _targetHours,
                          color: Colors.amberAccent.withOpacity(.55),
                          strokeWidth: 1.4,
                          dashArray: [6, 4],
                        ),
                      ],
                    ),
                    titlesData: FlTitlesData(
                      topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                      rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                      leftTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                      bottomTitles: AxisTitles(
                        sideTitles: SideTitles(
                          showTitles: true,
                          reservedSize: bottomReservedSize,
                          getTitlesWidget: (value, meta) {
                            final index = value.toInt();
                            if (index < 0 || index >= _days.length) {
                              return const SizedBox.shrink();
                            }
                            final isToday = index == _todayIndex;
                            return Padding(
                              padding: const EdgeInsets.only(top: 6),
                              child: Text(
                                _days[index],
                                style: TextStyle(
                                  color: isToday ? Colors.white : Colors.white.withOpacity(.45),
                                  fontSize: dayFontSize,
                                  fontWeight: isToday ? FontWeight.bold : FontWeight.normal,
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                    ),
                    barTouchData: BarTouchData(
                      enabled: false,
                      touchTooltipData: BarTouchTooltipData(
                        getTooltipColor: (_) => Colors.transparent,
                        tooltipPadding: EdgeInsets.zero,
                        tooltipMargin: 4,
                        getTooltipItem: (group, groupIndex, rod, rodIndex) {
                          return BarTooltipItem(
                            rod.toY.toStringAsFixed(1),
                            TextStyle(
                              color: groupIndex == _todayIndex
                                  ? const Color(0xff6EE7DB)
                                  : Colors.white70,
                              fontSize: valueFontSize,
                              fontWeight: FontWeight.bold,
                            ),
                          );
                        },
                      ),
                    ),
                    barGroups: List.generate(_days.length, (i) {
                      final isToday = i == _todayIndex;
                      final value = _hours[i];
                      return BarChartGroupData(
                        x: i,
                        showingTooltipIndicators: [0],
                        barRods: [
                          BarChartRodData(
                            toY: value,
                            width: barWidth,
                            borderRadius: BorderRadius.circular(5),
                            gradient: LinearGradient(
                              begin: Alignment.bottomCenter,
                              end: Alignment.topCenter,
                              colors: isToday
                                  ? [const Color(0xff2A9D8F), const Color(0xff6EE7DB)]
                                  : [
                                const Color(0xffCB6B4A).withOpacity(.55),
                                const Color(0xffE8A87C).withOpacity(.55),
                              ],
                            ),
                            backDrawRodData: BackgroundBarChartRodData(
                              show: true,
                              toY: _maxY,
                              color: Colors.white.withOpacity(.03),
                            ),
                          ),
                        ],
                      );
                    }),
                  ),
                  duration: const Duration(milliseconds: 500),
                  curve: Curves.easeOutCubic,
                ),
                Positioned(
                  right: 2,
                  top: (1 - (_targetHours / _maxY)) * plotHeight - 14,
                  child: Text(
                    "Target ${_targetHours.toInt()}h",
                    style: TextStyle(
                      color: Colors.amberAccent.withOpacity(.8),
                      fontSize: valueFontSize - 2,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ],
    );
  }

  Widget _legendDot(Color color, String label) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 7,
          height: 7,
          decoration: BoxDecoration(shape: BoxShape.circle, color: color),
        ),
        const SizedBox(width: 5),
        Text(label, style: TextStyle(color: Colors.white.withOpacity(.5), fontSize: 11)),
      ],
    );
  }
}