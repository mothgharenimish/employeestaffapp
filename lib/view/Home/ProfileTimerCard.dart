
import 'package:employeestaffapp/core/adapativelayout.dart';
import 'package:employeestaffapp/model/staffmodel.dart';
import 'package:employeestaffapp/repository/AttendanceRepository/attendancerepository.dart';
import 'package:employeestaffapp/viewmodel/Attendancecubit/attendancecubit.dart';
import 'package:employeestaffapp/widgets/custom_action_button.dart';
import 'package:flutter/material.dart';
import 'package:circle_time_progress/circle_time_progress.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProfileTimercard extends StatelessWidget {
  final StaffModel staff;
  final VoidCallback? onLogout;

  const ProfileTimercard({super.key, required this.staff, this.onLogout});

  @override
  Widget build(BuildContext context) {
    return AdaptiveLayout(
      mobilePortrait: _mobileCard(),
      mobileLandscape: _mobileCard(),

      tabletPortrait: _tabletCard(), // ✅ now uses the new tablet design
      tabletLandscape: _tabletCard(), // ✅ now uses the new tablet design

      websiteMobile: _mobileCard(),
      websiteDesktop: _desktopCard(),
    );
  }

  void _showTeaBreakDialog(BuildContext context) {
    final cubit = context.read<AttendanceCubit>();

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("Tea Break"),
          content: const Text("Choose an action"),
          actions: [
            TextButton(
              onPressed: () {
                cubit.startTeaBreak();
                Navigator.pop(context);
              },
              child: const Text("Start Tea Break"),
            ),
            TextButton(
              onPressed: () {
                cubit.endTeaBreak();
                Navigator.pop(context);
              },
              child: const Text("End Tea Break"),
            ),
          ],
        );
      },
    );
  }

  void _showLunchBreakDialog(BuildContext context) {
    final cubit = context.read<AttendanceCubit>();

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("Lunch Break"),
          content: const Text("Choose an action"),
          actions: [
            TextButton(
              onPressed: () {
                cubit.startLunchBreak();
                Navigator.pop(context);
              },
              child: const Text("Start Lunch Break"),
            ),
            TextButton(
              onPressed: () {
                cubit.endLunchBreak();
                Navigator.pop(context);
              },
              child: const Text("End Lunch Break"),
            ),
          ],
        );
      },
    );
  }

  /// ===========================================================
  /// MOBILE — matches the mobile mockup: header (title + date + Live),
  /// centered timer with status pill, then a 2x2 button grid below.
  /// ===========================================================
  Widget _mobileCard() {
    return BlocBuilder<AttendanceCubit, String>(
      builder: (context, state) {
        final cubit = context.read<AttendanceCubit>();
        final repository = cubit.repository;

        final progress =
            repository.attendanceSeconds / Attendancerepository.maxSeconds;

        final bool isRunning = cubit.isRunning;

        return Container(
          width: double.infinity,
          margin: const EdgeInsets.all(10),
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Color(0xff6B2E27), Color(0xff3E1D18)],
            ),
            borderRadius: BorderRadius.circular(24),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(.2),
                blurRadius: 18,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// Header
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          "Today's Attendance",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          _formattedDate(),
                          style: TextStyle(
                            color: Colors.white.withOpacity(.55),
                            fontSize: 11,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Row(
                    children: [
                      _PulseDot(active: isRunning),
                      const SizedBox(width: 5),
                      Text(
                        "Live",
                        style: TextStyle(
                          color: Colors.white.withOpacity(.5),
                          fontSize: 10,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ],
              ),

              const SizedBox(height: 16),

              /// Timer + status pill, centered
              Center(
                child: Column(
                  children: [
                    _timerSection(
                      progresssize: 110,
                      timeText: state,
                      progressValue: progress.clamp(0.0, 1.0),
                    ),
                    const SizedBox(height: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color: isRunning
                            ? const Color(0xff2A9D8F).withOpacity(.18)
                            : Colors.white.withOpacity(.06),
                        borderRadius: BorderRadius.circular(30),
                        border: Border.all(
                          color: isRunning
                              ? const Color(0xff2A9D8F).withOpacity(.4)
                              : Colors.white.withOpacity(.1),
                        ),
                      ),
                      child: Text(
                        isRunning ? "Shift in progress" : "Shift not started",
                        style: TextStyle(
                          color: isRunning
                              ? const Color(0xff6EE7DB)
                              : Colors.white.withOpacity(.6),
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 18),

              /// 2x2 button grid
              Row(
                children: [
                  Expanded(
                    child: CustomActionButton(
                      title: "Punch In",
                      icon: Icons.punch_clock,
                      backgroundColor: const Color(0xff2A9D8F),
                      width: double.infinity,
                      height: 44,
                      onPressed: () async {
                        if (cubit.isRunning) {
                          _showSnack(context, "Already punched in.");
                          return;
                        }
                        final canPunch = await cubit.canPunchIn(staff.docId);
                        if (!canPunch) {
                          _showSnack(context,
                              "Today's attendance is already completed.");
                          return;
                        }
                        await cubit.punchIn(staffId: staff.docId);
                      },
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: CustomActionButton(
                      title: "Tea Break",
                      icon: Icons.emoji_food_beverage,
                      backgroundColor: const Color(0xffE76F51),
                      width: double.infinity,
                      height: 44,
                      onPressed: () => _showTeaBreakDialog(context),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 10),

              Row(
                children: [
                  Expanded(
                    child: CustomActionButton(
                      title: "Lunch Break",
                      icon: Icons.lunch_dining,
                      backgroundColor: const Color(0xff2A6F97),
                      width: double.infinity,
                      height: 44,
                      onPressed: () => _showLunchBreakDialog(context),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: CustomActionButton(
                      title: "Logout",
                      icon: Icons.logout_rounded,
                      backgroundColor: const Color(0xff9B5DE5),
                      width: double.infinity,
                      height: 44,
                      onPressed: () async {
                        if (!cubit.isRunning) {
                          _showSnack(context, "Already logged out.");
                          return;
                        }
                        await cubit.logout(
                          staffId: staff.docId,
                          fullName: staff.fullName,
                        );
                        onLogout?.call();
                      },
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  /// ===========================================================
  /// TABLET — matches the tablet mockup: timer + status pill on the
  /// left, compact 2x2 button grid on the right, side by side.
  /// ===========================================================
  Widget _tabletCard() {
    return BlocBuilder<AttendanceCubit, String>(
      builder: (context, state) {
        final cubit = context.read<AttendanceCubit>();
        final repository = cubit.repository;

        final progress =
            repository.attendanceSeconds / Attendancerepository.maxSeconds;

        final bool isRunning = cubit.isRunning;

        return Container(
          width: double.infinity,
          margin: const EdgeInsets.all(10),
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Color(0xff6B2E27), Color(0xff3E1D18)],
            ),
            borderRadius: BorderRadius.circular(24),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(.2),
                blurRadius: 18,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// Header
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          "Today's Attendance",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 2),
                        // Text(
                        //   _formattedDate(),
                        //   style: TextStyle(
                        //     color: Colors.white.withOpacity(.55),
                        //     fontSize: 11,
                        //   ),
                        // ),
                      ],
                    ),
                  ),
                  Row(
                    children: [
                      _PulseDot(active: isRunning),
                      const SizedBox(width: 5),
                      Text(
                        "Live",
                        style: TextStyle(
                          color: Colors.white.withOpacity(.5),
                          fontSize: 10,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ],
              ),

              const SizedBox(height: 16),

              /// Timer (left) + 2x2 buttons (right), side by side
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  /// Timer + status pill
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      _timerSection(
                        progresssize: 96,
                        timeText: state,
                        progressValue: progress.clamp(0.0, 1.0),
                      ),
                      const SizedBox(height: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: isRunning
                              ? const Color(0xff2A9D8F).withOpacity(.18)
                              : Colors.white.withOpacity(.06),
                          borderRadius: BorderRadius.circular(30),
                          border: Border.all(
                            color: isRunning
                                ? const Color(0xff2A9D8F).withOpacity(.4)
                                : Colors.white.withOpacity(.1),
                          ),
                        ),
                        child: Text(
                          isRunning ? "Shift in progress" : "Shift not started",
                          style: TextStyle(
                            color: isRunning
                                ? const Color(0xff6EE7DB)
                                : Colors.white.withOpacity(.6),
                            fontSize: 9,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(width: 10),

                  /// 2x2 button grid
                  Expanded(
                    child: Column(
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: CustomActionButton(
                                title: "Punch In",
                                icon: Icons.punch_clock,
                                backgroundColor: const Color(0xff2A9D8F),
                                width: double.infinity,
                                height: 40,
                                fontSize: 13,   // ✅ smaller so "Punch In" fits on one line
                                iconSize: 18,
                                onPressed: () async {
                                  if (cubit.isRunning) {
                                    _showSnack(context, "Already punched in.");
                                    return;
                                  }
                                  final canPunch =
                                  await cubit.canPunchIn(staff.docId);
                                  if (!canPunch) {
                                    _showSnack(context,
                                        "Today's attendance is already completed.");
                                    return;
                                  }
                                  await cubit.punchIn(staffId: staff.docId);
                                },
                              ),
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: CustomActionButton(
                                title: "Tea Break",
                                icon: Icons.emoji_food_beverage,
                                backgroundColor: const Color(0xffE76F51),
                                width: double.infinity,
                                height: 40,
                                fontSize: 13,   // ✅ smaller so "Punch In" fits on one line
                                iconSize: 18,
                                onPressed: () => _showTeaBreakDialog(context),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            Expanded(
                              child: CustomActionButton(
                                title: "Lunch Break",
                                icon: Icons.lunch_dining,
                                backgroundColor: const Color(0xff2A6F97),
                                width: double.infinity,
                                height: 40,
                                fontSize: 13,   // ✅ smaller so "Punch In" fits on one line
                                iconSize: 18,
                                onPressed: () => _showLunchBreakDialog(context),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: CustomActionButton(
                                title: "Logout",
                                icon: Icons.logout_rounded,
                                backgroundColor: const Color(0xff9B5DE5),
                                width: double.infinity,
                                height: 40,
                                fontSize: 13,   // ✅ smaller so "Punch In" fits on one line
                                iconSize: 18,
                                onPressed: () async {
                                  if (!cubit.isRunning) {
                                    _showSnack(context, "Already logged out.");
                                    return;
                                  }
                                  await cubit.logout(
                                    staffId: staff.docId,
                                    fullName: staff.fullName,
                                  );
                                  onLogout?.call();
                                },
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _timerSection({
    required double progresssize,
    required String timeText,
    required double progressValue,
  }) {
    return Center(
      child: SizedBox(
        width: progresssize,
        height: progresssize,
        child: Stack(
          alignment: Alignment.center,
          children: [
            GradientCircularProgressIndicator(
              value: progressValue,
              size: progresssize,
              strokeWidth: 8,
              gradient: const LinearGradient(
                colors: [Colors.purple, Colors.pink],
              ),
              backgroundColor: Colors.grey,
            ),
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  timeText,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: progresssize * 0.12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  "Timer",
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: progresssize * 0.07,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _desktopCard() {
    return BlocBuilder<AttendanceCubit, String>(
      builder: (context, state) {
        final cubit = context.read<AttendanceCubit>();
        final repository = cubit.repository;

        final progress = repository.attendanceSeconds /
            Attendancerepository.maxSeconds;

        final bool isRunning = cubit.isRunning;

        return Container(
          width: 480,
          height: 320,
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Color(0xff6B2E27), Color(0xff3E1D18)],
            ),
            borderRadius: BorderRadius.circular(28),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(.25),
                blurRadius: 24,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          "Today's Attendance",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 17,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 3),
                        Text(
                          _formattedDate(),
                          style: TextStyle(
                            color: Colors.white.withOpacity(.55),
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Row(
                    children: [
                      _PulseDot(active: isRunning),
                      const SizedBox(width: 6),
                      Text(
                        "Live",
                        style: TextStyle(
                          color: Colors.white.withOpacity(.5),
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ],
              ),

              const SizedBox(height: 12),

              Expanded(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(
                      flex: 4,
                      child: Center(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Container(
                              padding: const EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: Colors.white.withOpacity(.03),
                                border: Border.all(
                                  color: Colors.white.withOpacity(.06),
                                ),
                              ),
                              child: _timerSection(
                                progresssize: 130,
                                timeText: state,
                                progressValue: progress.clamp(0.0, 1.0),
                              ),
                            ),
                            const SizedBox(height: 10),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 5,
                              ),
                              decoration: BoxDecoration(
                                color: isRunning
                                    ? const Color(0xff2A9D8F).withOpacity(.18)
                                    : Colors.white.withOpacity(.06),
                                borderRadius: BorderRadius.circular(30),
                                border: Border.all(
                                  color: isRunning
                                      ? const Color(0xff2A9D8F).withOpacity(.4)
                                      : Colors.white.withOpacity(.1),
                                ),
                              ),
                              child: Text(
                                isRunning ? "Shift in progress" : "Shift not started",
                                style: TextStyle(
                                  color: isRunning
                                      ? const Color(0xff6EE7DB)
                                      : Colors.white.withOpacity(.6),
                                  fontSize: 11,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    const SizedBox(width: 8),

                    Container(
                      width: 1,
                      height: 240,
                      color: Colors.white.withOpacity(.08),
                    ),

                    const SizedBox(width: 16),

                    Expanded(
                      flex: 5,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          CustomActionButton(
                            title: "Punch In",
                            icon: Icons.punch_clock,
                            backgroundColor: const Color(0xff2A9D8F),
                            width: 150,
                            height: 45,
                            onPressed: () async {
                              if (cubit.isRunning) {
                                _showSnack(context, "Already punched in.");
                                return;
                              }
                              final canPunch = await cubit.canPunchIn(staff.docId);
                              if (!canPunch) {
                                _showSnack(context,
                                    "Today's attendance is already completed.");
                                return;
                              }
                              await cubit.punchIn(staffId: staff.docId);
                            },
                          ),
                          const SizedBox(height: 10),
                          CustomActionButton(
                            title: "Tea Break",
                            icon: Icons.emoji_food_beverage,
                            backgroundColor: const Color(0xffE76F51),
                            width: 150,
                            height: 45,
                            onPressed: () => _showTeaBreakDialog(context),
                          ),
                          const SizedBox(height: 10),
                          CustomActionButton(
                            title: "Lunch Break",
                            icon: Icons.lunch_dining,
                            backgroundColor: const Color(0xff2A6F97),
                            width: 150,
                            height: 45,
                            onPressed: () => _showLunchBreakDialog(context),
                          ),
                          const SizedBox(height: 10),
                          CustomActionButton(
                            title: "Logout",
                            icon: Icons.logout,
                            backgroundColor: const Color(0xff9B5DE5),
                            width: 150,
                            height: 45,
                            onPressed: () async {
                              if (!cubit.isRunning) {
                                _showSnack(context, "Already logged out.");
                                return;
                              }
                              await cubit.logout(
                                staffId: staff.docId,
                                fullName: staff.fullName,
                              );
                              onLogout?.call();
                            },
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  String _formattedDate() {
    final now = DateTime.now();
    const months = [
      "Jan","Feb","Mar","Apr","May","Jun",
      "Jul","Aug","Sep","Oct","Nov","Dec",
    ];
    return "${months[now.month - 1]} ${now.day}, ${now.year}";
  }

  void _showSnack(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        margin: const EdgeInsets.all(16),
      ),
    );
  }
}

/// Small pulsing dot for the "Live" indicator
class _PulseDot extends StatefulWidget {
  final bool active;
  const _PulseDot({required this.active});

  @override
  State<_PulseDot> createState() => _PulseDotState();
}

class _PulseDotState extends State<_PulseDot>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 1),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final color = widget.active ? const Color(0xff6EE7DB) : Colors.white38;

    if (!widget.active) {
      return Container(
        width: 8,
        height: 8,
        decoration: BoxDecoration(shape: BoxShape.circle, color: color),
      );
    }

    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        final opacity = 0.6 + (_controller.value * 0.4);
        return Opacity(
          opacity: opacity,
          child: Container(
            width: 8,
            height: 8,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: color,
              boxShadow: [
                BoxShadow(
                  color: color.withOpacity(.6),
                  blurRadius: 6,
                  spreadRadius: 1,
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}