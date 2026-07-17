import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:employeestaffapp/model/staffmodel.dart';
import 'package:employeestaffapp/view/Home/Home.dart';
import 'package:employeestaffapp/view/LeaveApproval/hrleaveapproval.dart';
import 'package:employeestaffapp/view/Leaverequest/leaverequest.dart';
import 'package:employeestaffapp/view/Setting/settings.dart';
import 'package:employeestaffapp/viewmodel/staff_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sidebarx/sidebarx.dart';

class Sidebarxdrawer extends StatefulWidget {
  const Sidebarxdrawer({super.key});

  @override
  State<Sidebarxdrawer> createState() => _SidebarxdrawerState();
}

class _SidebarxdrawerState extends State<Sidebarxdrawer> {
  final SidebarXController _controller = SidebarXController(
    selectedIndex: 0,
    extended: true,
  );

  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  Widget build(BuildContext context) {
    final staff = context.watch<StaffCubit>().state;
    final bool isMobile = MediaQuery.of(context).size.width < 700;

    return Scaffold(
      key: _scaffoldKey,

      // No AppBar

      // =====================================================
      // MOBILE DRAWER
      // =====================================================
      drawer: isMobile
          ? SizedBox(
        width: 260,
        child: Drawer(
          child: SidebarX(
            controller: _controller,
            showToggleButton: false,
            extendedTheme: const SidebarXTheme(
              width: 220,
            ),
            theme: SidebarXTheme(
              decoration: const BoxDecoration(
                color: Colors.indigo,
              ),
              margin: EdgeInsets.zero,
              textStyle: const TextStyle(
                color: Colors.white,
                fontSize: 16,
              ),
              selectedTextStyle: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
              iconTheme: const IconThemeData(
                color: Colors.white70,
                size: 24,
              ),
              selectedIconTheme: const IconThemeData(
                color: Colors.white,
                size: 26,
              ),
            ),
            headerBuilder: (context, extended) {
              return Container(
                height: 120,
                alignment: Alignment.center,
                child: const CircleAvatar(
                  radius: 35,
                  backgroundColor: Colors.white,
                  child: Icon(
                    Icons.admin_panel_settings,
                    size: 40,
                    color: Colors.indigo,
                  ),
                ),
              );
            },
            items: [
              SidebarXItem(
                icon: Icons.home,
                label: 'Home',
                onTap: () {
                  Navigator.pop(context);
                  _controller.selectIndex(0);
                  setState(() {});
                },
              ),
              SidebarXItem(
                icon: Icons.settings,
                label: 'Settings',
                onTap: () {
                  Navigator.pop(context);
                  _controller.selectIndex(1);
                  setState(() {});
                },
              ),
              SidebarXItem(
                icon: Icons.time_to_leave,
                label: 'LeaveRequest',
                onTap: () {
                  Navigator.pop(context);
                  _controller.selectIndex(2);
                  setState(() {});
                },
              ),
              if (staff != null &&
                  staff.department.toUpperCase() == "HR")
                SidebarXItem(
                  icon: Icons.time_to_leave,
                  label: 'LeaveApproval',
                  onTap: () {
                    Navigator.pop(context);
                    _controller.selectIndex(3);
                    setState(() {});
                  },
                ),
            ],
          ),
        ),
      )
          : null,

      // =====================================================
      // BODY
      // =====================================================
      body: Row(
        children: [
          // =================================================
          // DESKTOP SIDEBAR — with a floating expand button
          // positioned at its top-right corner
          // =================================================
          if (!isMobile)
            AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              width: _controller.extended ? 200 : 70,
              child: Stack(
                children: [
                  SidebarX(
                    controller: _controller,
                    showToggleButton: false, // ✅ no built-in toggle
                    theme: SidebarXTheme(
                      width: 70,
                      decoration: const BoxDecoration(
                        color: Colors.indigo,
                      ),
                      margin: EdgeInsets.zero,
                      textStyle: const TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                      ),
                      selectedTextStyle: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                      iconTheme: const IconThemeData(
                        color: Colors.white70,
                        size: 24,
                      ),
                      selectedIconTheme: const IconThemeData(
                        color: Colors.white,
                        size: 26,
                      ),
                      itemDecoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      selectedItemDecoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    extendedTheme: const SidebarXTheme(
                      width: 240,
                    ),
                    headerBuilder: (context, extended) {
                      if (!extended) {
                        return const SizedBox(height: 20);
                      }
                      return Container(
                        height: 120,
                        alignment: Alignment.center,
                        child: const CircleAvatar(
                          radius: 35,
                          backgroundColor: Colors.white,
                          child: Icon(
                            Icons.admin_panel_settings,
                            size: 40,
                            color: Colors.indigo,
                          ),
                        ),
                      );
                    },
                    items: [
                      SidebarXItem(
                        icon: Icons.home,
                        label: 'Home',
                      ),
                      SidebarXItem(
                        icon: Icons.settings,
                        label: 'Settings',
                      ),
                      SidebarXItem(
                        icon: Icons.time_to_leave,
                        label: 'LeaveRequest',
                      ),
                      if (staff != null &&
                          staff.department.toUpperCase() == "HR")
                        SidebarXItem(
                          icon: Icons.time_to_leave,
                          label: 'LeaveApproval',
                        ),
                    ],
                  ),

                  // ✅ Floating expand/collapse button — top-right of the sidebar
                  Positioned(
                    top: 8,
                    right: 8,
                    child: Material(
                      color: Colors.white.withOpacity(0.15),
                      shape: const CircleBorder(),
                      child: InkWell(
                        customBorder: const CircleBorder(),
                        onTap: () {
                          setState(() {
                            _controller.setExtended(!_controller.extended);
                          });
                        },
                        child: Padding(
                          padding: const EdgeInsets.all(6),
                          child: Icon(
                            _controller.extended
                                ? Icons.chevron_left
                                : Icons.chevron_right,
                            color: Colors.white,
                            size: 20,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

          Expanded(
            child: AnimatedBuilder(
              animation: _controller,
              builder: (context, child) {
                switch (_controller.selectedIndex) {
                  case 0:
                    return Home();
                  case 1:
                    return SettingsScreen();
                  case 2:
                    return Leaverequest();
                  case 3:
                    return Hrleaveapproval();
                  default:
                    return Home();
                }
              },
            ),
          ),
        ],
      ),
    );
  }
}