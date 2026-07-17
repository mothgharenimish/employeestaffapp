import 'package:employeestaffapp/core/adapativelayout.dart';
import 'package:employeestaffapp/view/Home/Home.dart';
import 'package:employeestaffapp/view/LeaveApproval/hrleaveapproval.dart';
import 'package:employeestaffapp/view/Leaverequest/leaverequest.dart';
import 'package:employeestaffapp/view/Setting/settings.dart';
import 'package:employeestaffapp/view/sidebarxdrawer/sidebarxdrawer.dart';
import 'package:employeestaffapp/viewmodel/staff_cubit.dart';
import 'package:employeestaffapp/widgets/custom_bottom_nav_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Top-level widget deciding navigation style:
/// - Desktop web -> existing Sidebarxdrawer (collapsible sidebar)
/// - Mobile / tablet (including narrow web windows) -> bottom nav bar
class AppShell extends StatelessWidget {
  const AppShell({super.key});

  @override
  Widget build(BuildContext context) {
    return AdaptiveLayout(
      mobilePortrait: const _BottomNavShell(),
      mobileLandscape: const _BottomNavShell(),
      tabletPortrait: const _BottomNavShell(),
      tabletLandscape: const _BottomNavShell(),
      websiteMobile: const _BottomNavShell(),
      websiteDesktop: const Sidebarxdrawer(), // ✅ unchanged desktop behavior
    );
  }
}

class _BottomNavShell extends StatefulWidget {
  const _BottomNavShell();

  @override
  State<_BottomNavShell> createState() => _BottomNavShellState();
}

class _BottomNavShellState extends State<_BottomNavShell> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final staff = context.watch<StaffCubit>().state;
    final bool isHr =
        staff != null && staff.department.toUpperCase() == "HR";

    final items = <NavItem>[
      const NavItem(icon: Icons.home_rounded, label: "Home"),
      const NavItem(icon: Icons.event_available_rounded, label: "Leave"),
      const NavItem(icon: Icons.settings_rounded, label: "Settings"),
      if (isHr)
        const NavItem(icon: Icons.fact_check_rounded, label: "Approve"),
    ];

    final pages = <Widget>[
      const Home(),
      const Leaverequest(),
      SettingsScreen(),
      if (isHr) Hrleaveapproval(),
    ];

    // Clamp selected index if HR items appear/disappear dynamically
    final safeIndex = _selectedIndex < pages.length ? _selectedIndex : 0;

    return Scaffold(
      body: IndexedStack(
        index: safeIndex,
        children: pages,
      ),
      bottomNavigationBar: CustomBottomNavBar(
        items: items,
        selectedIndex: safeIndex,
        onTap: (index) => setState(() => _selectedIndex = index),
      ),
    );
  }
}