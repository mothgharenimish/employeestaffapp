import 'package:employeestaffapp/core/adapativelayout.dart';
import 'package:employeestaffapp/model/staffmodel.dart';
import 'package:employeestaffapp/view/Home/ProfileCard.dart';
import 'package:employeestaffapp/viewmodel/Attendancecubit/attendancecubit.dart';
import 'package:employeestaffapp/viewmodel/staff_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {

  @override
  void initState() {
    super.initState();

    Future.microtask(() async {
      await context.read<StaffCubit>().getStaffData();

      if (!mounted) return;

      final staff = context.read<StaffCubit>().state;

      if (staff != null &&
          staff.isPunchedIn &&
          staff.punchInTimestamp != null) {

        context.read<AttendanceCubit>().restorePunchIn(
          staff.punchInTimestamp!,
        );
      }
    });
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
    return _homeBody();
  }

  Widget mobileLandscapeHomeUI() {
    return _homeBody();
  }

  Widget tabletPortraitHomeUI() {
    return _homeBody();
  }

  Widget tabletLandscapeHomeUI() {
    return _homeBody();
  }

  Widget websiteMobileUI() {
    return _homeBody();
  }

  Widget websiteDesktopUI() {
    return _homeBody();
  }

  Widget _homeBody() {
    return Scaffold(
      backgroundColor: const Color(0xffF5F7FB),
      body: BlocBuilder<StaffCubit, StaffModel?>(
        builder: (context, staff) {

          if (staff == null) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          return SingleChildScrollView(
            padding: const EdgeInsets.all(10),
            child: Column(
              children: [
                Profilecard(
                  staff: staff,
                ),

                const SizedBox(height: 20),

              ],
            ),
          );
        },
      ),
    );
  }
}