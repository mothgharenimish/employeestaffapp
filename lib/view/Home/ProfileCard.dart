import 'package:analog_clock/analog_clock.dart';
import 'package:employeestaffapp/core/adapativelayout.dart';
import 'package:employeestaffapp/model/staffmodel.dart';
import 'package:employeestaffapp/repository/AttendanceRepository/attendancerepository.dart';
import 'package:employeestaffapp/viewmodel/Attendancecubit/attendancecubit.dart';
import 'package:employeestaffapp/widgets/custom_action_button.dart';
import 'package:flutter/material.dart';
import 'package:circle_time_progress/circle_time_progress.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

class Profilecard extends StatelessWidget {
  final StaffModel staff;

  const Profilecard({super.key, required this.staff});

  @override
  Widget build(BuildContext context) {
    return AdaptiveLayout(
      mobilePortrait: _mobileCard(),
      mobileLandscape: _mobileCard(),

      tabletPortrait: _mobileCard(),
      tabletLandscape: _mobileCard(),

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

  Widget _mobileCard() {
    return BlocBuilder<AttendanceCubit, String>(
      builder: (context, state) {
        final repository = context.read<AttendanceCubit>().repository;

        final progress = repository.attendanceSeconds / Attendancerepository.maxSeconds;

        return SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              children: [
                // ================= PROFILE (Full Width) =================
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    color: const Color(0xff592720),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Column(
                    children: [
                      CircleAvatar(
                        radius: 35,
                        backgroundColor: Colors.white,
                        child: Text(
                          staff.fullName.isNotEmpty
                              ? staff.fullName[0].toUpperCase()
                              : "S",
                          style: const TextStyle(
                            fontSize: 30,
                            fontWeight: FontWeight.bold,
                            color: Color(0xff2563EB),
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        staff.fullName,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        staff.role,
                        style: const TextStyle(
                          color: Colors.white70,
                          fontSize: 15,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 12),

                // ================= TWO COLUMN GRID =================
                // Row 1: Employee ID & Department
                Row(
                  children: [
                    Expanded(
                      child: Container(
                        margin: const EdgeInsets.all(4),
                        padding: const EdgeInsets.all(15),
                        decoration: BoxDecoration(
                          color: const Color(0xff592720),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                const Icon(Icons.badge, color: Colors.white70, size: 20),
                                const SizedBox(width: 8),
                                Text(
                                  "Employee ID",
                                  style: TextStyle(
                                    color: Colors.white70,
                                    fontSize: 12,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 5),
                            Text(
                              staff.employeeId,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    Expanded(
                      child: Container(
                        margin: const EdgeInsets.all(4),
                        padding: const EdgeInsets.all(15),
                        decoration: BoxDecoration(
                          color: const Color(0xff592720),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                const Icon(Icons.apartment, color: Colors.white70, size: 20),
                                const SizedBox(width: 8),
                                Text(
                                  "Department",
                                  style: TextStyle(
                                    color: Colors.white70,
                                    fontSize: 12,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 5),
                            Text(
                              staff.department,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),

                // Row 2: Email & Status
                Row(
                  children: [
                    Expanded(
                      child: Container(
                        margin: const EdgeInsets.all(4),
                        padding: const EdgeInsets.all(15),
                        decoration: BoxDecoration(
                          color: const Color(0xff592720),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                const Icon(Icons.email, color: Colors.white70, size: 20),
                                const SizedBox(width: 8),
                                Text(
                                  "Email",
                                  style: TextStyle(
                                    color: Colors.white70,
                                    fontSize: 12,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 5),
                            Text(
                              staff.email,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        ),
                      ),
                    ),
                    Expanded(
                      child: Container(
                        margin: const EdgeInsets.all(4),
                        padding: const EdgeInsets.all(15),
                        decoration: BoxDecoration(
                          color: const Color(0xff592720),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                const Icon(Icons.circle, color: Colors.white70, size: 20),
                                const SizedBox(width: 8),
                                Text(
                                  "Status",
                                  style: TextStyle(
                                    color: Colors.white70,
                                    fontSize: 12,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 5),
                            _statusRow(14),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 12),

                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: const Color(0xff592720),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Center(
                    child: _timerSection(
                      progresssize: 200,
                      timeText: state,
                      progressValue: progress.clamp(0.0, 1.0),
                    ),
                  ),
                ),

                const SizedBox(height: 12),

                // ================= ACTION BUTTONS (Two Columns) =================
                // Row 3: Punch In & Tea Break
                Row(
                  children: [
                    Expanded(
                      child: Container(
                        margin: const EdgeInsets.all(4),
                        child: CustomActionButton(
                          title: "Punch In",
                          icon: Icons.punch_clock,
                          backgroundColor: const Color(0xff317873),
                          onPressed: () async {
                            final cubit = context.read<AttendanceCubit>();

                            final canPunch =
                                await cubit.canPunchIn(staff.docId);

                            if (!canPunch) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text(
                                    "You have already punched in today. Punch In available tomorrow.",
                                  ),
                                ),
                              );
                              return;
                            }

                            cubit.punchIn(staffId: staff.docId);
                          },
                        ),
                      ),
                    ),
                    Expanded(
                      child: Container(
                        margin: const EdgeInsets.all(4),
                        child: CustomActionButton(
                          title: "Tea Break",
                          icon: Icons.breakfast_dining,
                          backgroundColor: const Color(0xffCB410B),
                          onPressed: () {
                            _showTeaBreakDialog(context);
                          },
                        ),
                      ),
                    ),
                  ],
                ),

                // Row 4: Lunch Break & Logout
                Row(
                  children: [
                    Expanded(
                      child: Container(
                        margin: const EdgeInsets.all(4),
                        child: CustomActionButton(
                          title: "Lunch Break",
                          icon: Icons.lunch_dining,
                          backgroundColor: const Color(0xff2072AF),
                          onPressed: () {
                            _showLunchBreakDialog(context);
                          },
                        ),
                      ),
                    ),
                    Expanded(
                      child: Container(
                        margin: const EdgeInsets.all(4),
                        child: CustomActionButton(
                          title: "Logout",
                          icon: Icons.logout_rounded,
                          backgroundColor: const Color(0xff856088),
                          onPressed: () {
                            context.read<AttendanceCubit>().logout(
                              staffId: staff.docId,
                              fullName: staff.fullName,
                            );
                          },
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 12),

                Row(
                  children: [
                    Expanded(
                      child: Container(
                        margin: const EdgeInsets.all(4),
                        padding: const EdgeInsets.all(15),
                        decoration: BoxDecoration(
                          color: const Color(0xff592720),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Column(
                          children: [
                            const Icon(
                              Icons.calendar_month,
                              color: Colors.white,
                              size: 30,
                            ),
                            const SizedBox(height: 8),
                            Text(
                              DateFormat('dd MMM yyyy').format(DateTime.now()),
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                              ),
                              textAlign: TextAlign.center,
                            ),
                            const SizedBox(height: 5),
                            Text(
                              DateFormat('hh:mm:ss a').format(DateTime.now()),
                              style: const TextStyle(
                                color: Colors.white70,
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ],
                        ),
                      ),
                    ),
                    const Spacer(),
                    Expanded(
                      child: Container(
                        margin: const EdgeInsets.all(4),
                        padding: const EdgeInsets.all(15),
                        decoration: BoxDecoration(
                          color: const Color(0xff592720),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: const Column(
                          children: [
                            Icon(
                              Icons.wb_cloudy,
                              color: Colors.amber,
                              size: 30,
                            ),
                            SizedBox(height: 8),
                            Text(
                              "Satara",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              "28°C",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            SizedBox(height: 5),
                            Text(
                              "Humidity: 65%",
                              style: TextStyle(
                                color: Colors.white70,
                                fontSize: 11,
                              ),
                            ),
                            Text(
                              "Wind: 12 km/h",
                              style: TextStyle(
                                color: Colors.white70,
                                fontSize: 11,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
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

  Widget _tabletCard() {
    return Container(
      height: 190,
      width: double.infinity,
      margin: const EdgeInsets.all(10),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xff592720),
        borderRadius: BorderRadius.circular(22),
      ),
      child: Row(
        children: [
          Expanded(
            flex: 2,
            child: _profileSection(
              avatarRadius: 35,
              nameSize: 18,
              roleSize: 14,
              circlesize: 27,
            ),
          ),
          Container(width: 1, height: double.infinity, color: Colors.white24),
          const SizedBox(width: 12),
          Expanded(flex: 3, child: _detailsSection(13)),
        ],
      ),
    );
  }

  Widget _desktopCard() {
    return BlocBuilder<AttendanceCubit, String>(
      builder: (context, state) {
        final repository = context.read<AttendanceCubit>().repository;
        final progress =
            repository.attendanceSeconds / Attendancerepository.maxSeconds;
        return Container(
          height: 220,
          width: double.infinity,
          margin: const EdgeInsets.all(10),
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: const Color(0xff592720),
            borderRadius: BorderRadius.circular(24),
            boxShadow: const [
              BoxShadow(
                color: Colors.black12,
                blurRadius: 12,
                offset: Offset(0, 5),
              ),
            ],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Container(
                constraints: const BoxConstraints(maxWidth: 250, minWidth: 120),
                child: _profileSection(
                  avatarRadius: 42,
                  nameSize: 24,
                  roleSize: 16,
                  circlesize: 31,
                ),
              ),

              const SizedBox(width: 20),

              Container(
                width: 1,
                height: double.infinity,
                color: Colors.white24,
              ),

              const SizedBox(width: 20),

              Container(
                constraints: const BoxConstraints(maxWidth: 200, minWidth: 10),
                child: _detailsSection(15),
              ),

              const SizedBox(width: 30),

              _timerSection(
                progresssize: 160,
                timeText: state,
                progressValue: progress.clamp(0.0, 1.0),
              ),
              const SizedBox(width: 25),

              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CustomActionButton(
                    title: "Punch In",
                    icon: Icons.punch_clock,
                    backgroundColor: const Color(0xff317873),
                    onPressed: () async {
                      final cubit = context.read<AttendanceCubit>();

                      // Already running
                      if (cubit.isRunning) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text("Already punched in."),
                          ),
                        );
                        return;
                      }

                      final canPunch = await cubit.canPunchIn(staff.docId);

                      if (!canPunch) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text(
                              "You have already completed today's attendance. You can punch in tomorrow.",
                            ),
                          ),
                        );
                        return;
                      }

                      await cubit.punchIn(
                        staffId: staff.docId,
                      );
                    },
                  ),

                  const SizedBox(height: 6),

                  CustomActionButton(
                    title: "Tea Break",
                    icon: Icons.breakfast_dining,
                    backgroundColor: const Color(0xffCB410B),
                    onPressed: () {
                      _showTeaBreakDialog(context);
                    },
                  ),

                  const SizedBox(height: 6),

                  CustomActionButton(
                    title: "Lunch Break",
                    icon: Icons.lunch_dining,
                    backgroundColor: const Color(0xff2072AF),
                    onPressed: () {
                      _showLunchBreakDialog(context);
                    },
                  ),

                  const SizedBox(height: 6),

                  CustomActionButton(
                    title: "Logout",
                    icon: Icons.logout_rounded,
                    backgroundColor: const Color(0xff856088),
                    onPressed: () async {
                      final cubit = context.read<AttendanceCubit>();

                      if (!cubit.isRunning) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text("You are already logged out."),
                          ),
                        );
                        return;
                      }

                      await cubit.logout(
                        staffId: staff.docId,
                        fullName: staff.fullName,
                      );
                    },
                  ),
                ],
              ),

              SizedBox(width: 30),

              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(),
                    decoration: BoxDecoration(
                      color: Colors.white10,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(
                          Icons.calendar_month,
                          color: Colors.white,
                          size: 22,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          DateFormat('dd MMM yyyy').format(DateTime.now()),
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 13),

                  SizedBox(
                    width: 120,
                    height: 120,
                    child: AnalogClock(
                      decoration: BoxDecoration(
                        color: Colors.white10,
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white, width: 2),
                      ),
                      width: 120,
                      isLive: true,
                      showNumbers: true,
                      showAllNumbers: true,
                      showTicks: true,
                      hourHandColor: Colors.white,
                      minuteHandColor: Colors.white,
                      secondHandColor: Colors.red,
                      numberColor: Colors.white,
                      textScaleFactor: 1.2,
                    ),
                  ),

                  const SizedBox(height: 2),

                  Text(
                    DateFormat('hh:mm:ss a').format(DateTime.now()),
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),

              SizedBox(width: 30),
              Container(
                width: 120,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white10,
                  borderRadius: BorderRadius.circular(15),
                  border: Border.all(color: Colors.white24),
                ),
                child: const Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.wb_cloudy, color: Colors.amber, size: 28),
                        SizedBox(width: 8),
                        Text(
                          "Satara",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),

                    SizedBox(height: 10),

                    Text(
                      "28°C",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    SizedBox(height: 10),

                    Row(
                      children: [
                        Icon(
                          Icons.water_drop,
                          color: Colors.lightBlueAccent,
                          size: 18,
                        ),
                        SizedBox(width: 8),
                        Text(
                          "Humidity : 65%",
                          style: TextStyle(color: Colors.white70, fontSize: 9),
                        ),
                      ],
                    ),

                    SizedBox(height: 6),

                    Row(
                      children: [
                        Icon(Icons.air, color: Colors.white70, size: 18),
                        SizedBox(width: 8),
                        Text(
                          "Wind : 12 km/h",
                          style: TextStyle(color: Colors.white70, fontSize: 9),
                        ),
                      ],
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

  Widget _profileSection({
    required double avatarRadius,
    required double nameSize,
    required double roleSize,
    required double circlesize,
  }) {
    return Row(
      children: [
        CircleAvatar(
          radius: avatarRadius,
          backgroundColor: Colors.white,
          child: Text(
            staff.fullName.isNotEmpty ? staff.fullName[0].toUpperCase() : "S",
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: circlesize,
              color: const Color(0xff2563EB),
            ),
          ),
        ),
        const SizedBox(width: 15),
        Expanded(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                staff.fullName,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: nameSize,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 5),
              Text(
                staff.role,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(color: Colors.white70, fontSize: roleSize),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _detailsSection(double fontSize) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        _infoRow(
          Icons.badge_outlined,
          "Employee ID",
          staff.employeeId,
          fontSize,
        ),
        _infoRow(Icons.apartment, "Department", staff.department, fontSize),
        _infoRow(Icons.email_outlined, "Email", staff.email, fontSize),
        _statusRow(fontSize),
      ],
    );
  }

  Widget _infoRow(IconData icon, String title, String value, double fontSize) {
    return Row(
      children: [
        Icon(icon, color: Colors.white70, size: fontSize + 4),
        const SizedBox(width: 8),
        Text(
          "$title : ",
          style: TextStyle(
            color: Colors.white70,
            fontSize: fontSize,
            fontWeight: FontWeight.w600,
          ),
        ),
        Expanded(
          child: Text(
            value,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              color: Colors.white,
              fontSize: fontSize,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ],
    );
  }

  Widget _statusRow(double fontSize) {
    return Row(
      children: [
        Icon(Icons.verified_user, color: Colors.white70, size: fontSize + 4),
        const SizedBox(width: 8),
        Text(
          "Status : ",
          style: TextStyle(
            color: Colors.white70,
            fontSize: fontSize,
            fontWeight: FontWeight.w600,
          ),
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          decoration: BoxDecoration(
            color: staff.status.toLowerCase() == "active"
                ? Colors.green
                : Colors.red,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Text(
            staff.status,
            style: TextStyle(
              color: Colors.white,
              fontSize: fontSize - 1,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ],
    );
  }
}
