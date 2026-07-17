import 'package:employeestaffapp/core/adapativelayout.dart';
import 'package:employeestaffapp/model/staffmodel.dart';
import 'package:employeestaffapp/view/Home/ProfileTimerCard.dart';
import 'package:employeestaffapp/view/Home/WeeklyWorkHoursCard.dart';
import 'package:employeestaffapp/view/Home/leavebalancecard.dart';
import 'package:employeestaffapp/view/Home/monthlyattendancesummarycard.dart';
import 'package:employeestaffapp/view/Home/recentactivitycard.dart';
import 'package:employeestaffapp/view/Home/teamstatuscard.dart';
import 'package:employeestaffapp/view/Home/upcomingholidayscard.dart';
import 'package:employeestaffapp/viewmodel/Attendancecubit/attendancecubit.dart';
import 'package:employeestaffapp/viewmodel/MonthlySummaryCubit/monthly_summary_cubit.dart';
import 'package:employeestaffapp/viewmodel/staff_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> with SingleTickerProviderStateMixin {
  late final AnimationController _animController;
  late final Animation<double> _rowOneFade;
  late final Animation<Offset> _rowOneSlide;
  late final Animation<double> _rowTwoFade;
  late final Animation<Offset> _rowTwoSlide;
  late final Animation<double> _rowThreeFade;
  late final Animation<Offset> _rowThreeSlide;

  final ScrollController _scrollController = ScrollController();
  bool _isScrolled = false;

  /// Used to call .refresh() on WeeklyWorkHoursCard right after logout
  final GlobalKey<WeeklyWorkHoursCardState> _weeklyHoursKey = GlobalKey();

  /// ✅ Tracks which staff we last loaded the monthly summary for
  String? _lastLoadedStaffId;

  @override
  void initState() {
    super.initState();

    Future.microtask(() async {
      await context.read<StaffCubit>().getStaffData();

      if (!mounted) return;

      final staff = context.read<StaffCubit>().state;

      // ✅ Removed the old one-time MonthlySummaryCubit.loadSummary() call here —
      // it's now handled reactively inside _ensureMonthlySummaryLoaded(),
      // called from every BlocBuilder<StaffCubit, StaffModel?> below.

      if (staff != null &&
          staff.isPunchedIn &&
          staff.punchInTimestamp != null) {
        context.read<AttendanceCubit>().restorePunchIn(staff.punchInTimestamp!);
      }
    });

    _animController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    );

    _rowOneFade = CurvedAnimation(
      parent: _animController,
      curve: const Interval(0.0, 0.5, curve: Curves.easeOut),
    );
    _rowOneSlide = Tween<Offset>(
      begin: const Offset(0, 0.15),
      end: Offset.zero,
    ).animate(_rowOneFade);

    _rowTwoFade = CurvedAnimation(
      parent: _animController,
      curve: const Interval(0.2, 0.7, curve: Curves.easeOut),
    );
    _rowTwoSlide = Tween<Offset>(
      begin: const Offset(0, 0.15),
      end: Offset.zero,
    ).animate(_rowTwoFade);

    _rowThreeFade = CurvedAnimation(
      parent: _animController,
      curve: const Interval(0.4, 1.0, curve: Curves.easeOut),
    );
    _rowThreeSlide = Tween<Offset>(
      begin: const Offset(0, 0.15),
      end: Offset.zero,
    ).animate(_rowThreeFade);

    _animController.forward();

    _scrollController.addListener(() {
      final scrolled = _scrollController.offset > 4;
      if (scrolled != _isScrolled) {
        setState(() => _isScrolled = scrolled);
      }
    });
  }

  @override
  void dispose() {
    _animController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  /// ✅ Reloads the monthly summary whenever the current staff member changes —
  /// covers both the very first load AND any later account switch, since
  /// _lastLoadedStaffId starts null and won't match any real docId initially.
  void _ensureMonthlySummaryLoaded(StaffModel staff) {
    if (_lastLoadedStaffId != staff.docId) {
      _lastLoadedStaffId = staff.docId;
      context.read<MonthlySummaryCubit>().loadSummary(staff.docId);
    }
  }

  @override
  Widget build(BuildContext context) {
    return AdaptiveLayout(
      mobilePortrait: mobilePortraitHomeUI(),
      mobileLandscape: mobileLandscapeHomeUI(),
      tabletPortrait: tabletPortraitHomeUI(),
      tabletLandscape: tabletLandscapeHomeUI(),
      websiteMobile: websiteMobileUI(),
      websiteDesktop: websiteDesktopUI(),
    );
  }

  Widget mobilePortraitHomeUI() {
    return _mobileBody();
  }

  Widget mobileLandscapeHomeUI() {
    return _mobileBody();
  }

  Widget tabletPortraitHomeUI() {
    return _tabletBody();
  }

  Widget tabletLandscapeHomeUI() {
    return _tabletBody();
  }

  Widget websiteMobileUI() {
    return _mobileBody();
  }

  Widget websiteDesktopUI() {
    return _desktopBody();
  }

  /// ===========================================================
  /// MOBILE BODY
  /// ===========================================================
  Widget _mobileBody() {
    return Scaffold(
      backgroundColor: const Color(0xffF5F7FB),
      appBar: AppBar(
        backgroundColor: Colors.indigo,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          "Employee Staff App",
          style: TextStyle(
            color: Colors.white,
            fontSize: 17,
            fontWeight: FontWeight.w600,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {
              // Hook up notifications later
            },
            icon: const Icon(
              Icons.notifications_none_rounded,
              color: Colors.white,
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: BlocBuilder<StaffCubit, StaffModel?>(
          builder: (context, staff) {
            if (staff == null) {
              return const Center(child: CircularProgressIndicator());
            }

            _ensureMonthlySummaryLoaded(staff); // ✅ added

            return SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(10, 16, 10, 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    child: _greetingHeader(staff, compact: true),
                  ),
                  const SizedBox(height: 16),
                  ProfileTimercard(
                    staff: staff,
                    onLogout: () => _weeklyHoursKey.currentState?.refresh(),
                  ),
                  const SizedBox(height: 16),
                  WeeklyWorkHoursCard(
                    key: _weeklyHoursKey,
                    staffId: staff.docId,
                  ),
                  const SizedBox(height: 16),
                  MonthlyAttendanceSummaryCard(),
                  const SizedBox(height: 16),
                  LeaveBalanceCard(),
                  const SizedBox(height: 16),
                  TeamStatusCard(),
                  const SizedBox(height: 16),
                  RecentActivityCard(),
                  const SizedBox(height: 16),
                  UpcomingHolidaysCard(),
                  const SizedBox(height: 70),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  /// ===========================================================
  /// TABLET BODY
  /// ===========================================================
  Widget _tabletBody() {
    return Scaffold(
      backgroundColor: const Color(0xffF5F7FB),
      appBar: AppBar(
        backgroundColor: Colors.indigo,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          "Employee Staff App",
          style: TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {
              // Hook up notifications later
            },
            icon: const Icon(
              Icons.notifications_none_rounded,
              color: Colors.white,
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: BlocBuilder<StaffCubit, StaffModel?>(
          builder: (context, staff) {
            if (staff == null) {
              return const Center(child: CircularProgressIndicator());
            }

            _ensureMonthlySummaryLoaded(staff); // ✅ added

            return SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(24, 20, 24, 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4),
                    child: _greetingHeader(staff, compact: true),
                  ),

                  const SizedBox(height: 24),

                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: ProfileTimercard(
                          staff: staff,
                          onLogout: () => _weeklyHoursKey.currentState?.refresh(),
                        ),
                      ),
                      const SizedBox(width: 20),
                      Expanded(
                        child: WeeklyWorkHoursCard(
                          key: _weeklyHoursKey,
                          staffId: staff.docId,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 20),

                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(child: MonthlyAttendanceSummaryCard()),
                      const SizedBox(width: 20),
                      Expanded(child: LeaveBalanceCard()),
                    ],
                  ),

                  const SizedBox(height: 20),

                  TeamStatusCard(),

                  const SizedBox(height: 20),

                  RecentActivityCard(),

                  const SizedBox(height: 20),

                  UpcomingHolidaysCard(),

                  const SizedBox(height: 90),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  /// ===========================================================
  /// DESKTOP BODY
  /// ===========================================================
  Widget _desktopBody() {
    return Scaffold(
      backgroundColor: const Color(0xffF5F7FB),
      body: BlocBuilder<StaffCubit, StaffModel?>(
        builder: (context, staff) {
          if (staff == null) {
            return const Center(child: CircularProgressIndicator());
          }

          _ensureMonthlySummaryLoaded(staff); // ✅ added

          return Column(
            children: [
              AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                padding: const EdgeInsets.fromLTRB(25, 20, 25, 16),
                decoration: BoxDecoration(
                  color: const Color(0xffF5F7FB),
                  boxShadow: _isScrolled
                      ? [
                    BoxShadow(
                      color: Colors.black.withOpacity(.06),
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    ),
                  ]
                      : [],
                ),
                child: _greetingHeader(staff),
              ),

              Expanded(
                child: SingleChildScrollView(
                  controller: _scrollController,
                  padding: const EdgeInsets.fromLTRB(25, 0, 25, 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      /// Row 1 — profile + weekly hours
                      FadeTransition(
                        opacity: _rowOneFade,
                        child: SlideTransition(
                          position: _rowOneSlide,
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              ProfileTimercard(
                                staff: staff,
                                onLogout: () =>
                                    _weeklyHoursKey.currentState?.refresh(),
                              ),
                              const SizedBox(width: 24),
                              Expanded(
                                child: WeeklyWorkHoursCard(
                                  key: _weeklyHoursKey,
                                  staffId: staff.docId,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),

                      const SizedBox(height: 20),

                      /// Row 2 — summary + leave balance + team status
                      FadeTransition(
                        opacity: _rowTwoFade,
                        child: SlideTransition(
                          position: _rowTwoSlide,
                          child: SizedBox(
                            height: 250,
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                Expanded(child: MonthlyAttendanceSummaryCard()),
                                const SizedBox(width: 24),
                                Expanded(child: LeaveBalanceCard()),
                                const SizedBox(width: 24),
                                Expanded(child: TeamStatusCard()),
                              ],
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 20),

                      /// Row 3 — recent activity
                      FadeTransition(
                        opacity: _rowThreeFade,
                        child: SlideTransition(
                          position: _rowThreeSlide,
                          child: RecentActivityCard(),
                        ),
                      ),

                      const SizedBox(height: 20),

                      /// Row 4 — upcoming holidays
                      UpcomingHolidaysCard(),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  /// Greeting header — avatar, "Hello, Good Morning <Name>", and date/time
  Widget _greetingHeader(StaffModel staff, {bool compact = false}) {
    final avatarSize = compact ? 40.0 : 52.0;
    final avatarFontSize = compact ? 15.0 : 20.0;
    final greetingFontSize = compact ? 11.0 : 13.0;
    final nameFontSize = compact ? 15.0 : 21.0;
    final dateLabelFontSize = compact ? 10.0 : 13.0;
    final dateValueFontSize = compact ? 11.0 : 15.0;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Container(
          width: avatarSize,
          height: avatarSize,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Color(0xff8B93F0), Color(0xff5B6FE0)],
            ),
            boxShadow: [
              BoxShadow(
                color: const Color(0xff5B6FE0).withOpacity(.3),
                blurRadius: compact ? 8 : 14,
                offset: Offset(0, compact ? 4 : 6),
              ),
            ],
          ),
          alignment: Alignment.center,
          child: Text(
            staff.fullName.isNotEmpty ? staff.fullName[0].toUpperCase() : "?",
            style: TextStyle(
              color: Colors.white,
              fontSize: avatarFontSize,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),

        SizedBox(width: compact ? 10 : 14),

        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "👋 Hello, ${_greetingByTime()}",
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(fontSize: greetingFontSize, color: Colors.grey.shade600),
              ),
              const SizedBox(height: 2),
              Text(
                staff.fullName,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: nameFontSize,
                  fontWeight: FontWeight.bold,
                  color: const Color(0xff2B2D42),
                ),
              ),
            ],
          ),
        ),

        SizedBox(width: compact ? 8 : 0),

        Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              _weekdayName(),
              style: TextStyle(fontSize: dateLabelFontSize, color: Colors.grey.shade600),
            ),
            const SizedBox(height: 2),
            Text(
              _formattedDateTime(),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: dateValueFontSize,
                fontWeight: FontWeight.bold,
                color: const Color(0xff2B2D42),
              ),
            ),
          ],
        ),
      ],
    );
  }

  String _greetingByTime() {
    final hour = DateTime.now().hour;
    if (hour < 12) return "Good Morning";
    if (hour < 17) return "Good Afternoon";
    return "Good Evening";
  }

  String _weekdayName() {
    const weekdays = [
      "Monday",
      "Tuesday",
      "Wednesday",
      "Thursday",
      "Friday",
      "Saturday",
      "Sunday",
    ];
    return weekdays[DateTime.now().weekday - 1];
  }

  String _formattedDateTime() {
    final now = DateTime.now();
    const months = [
      "Jan",
      "Feb",
      "Mar",
      "Apr",
      "May",
      "Jun",
      "Jul",
      "Aug",
      "Sep",
      "Oct",
      "Nov",
      "Dec",
    ];
    final hour12 = now.hour % 12 == 0 ? 12 : now.hour % 12;
    final period = now.hour >= 12 ? "PM" : "AM";
    final minute = now.minute.toString().padLeft(2, '0');
    return "${months[now.month - 1]} ${now.day}, ${now.year} · $hour12:$minute $period";
  }
}