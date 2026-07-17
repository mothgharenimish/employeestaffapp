import 'package:employeestaffapp/view/auth/auth_screen.dart';
import 'package:employeestaffapp/viewmodel/AuthCubit/auth_cubit.dart';
import 'package:employeestaffapp/viewmodel/staff_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() =>
      _SettingsScreenState();
}

class _SettingsScreenState
    extends State<SettingsScreen> {
  @override
  void initState() {
    super.initState();
    context.read<StaffCubit>().getStaffData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF4F6FA),

      body: SafeArea(
        child: BlocBuilder<StaffCubit, dynamic>(
          builder: (context, staff) {
            return SingleChildScrollView(
              padding: const EdgeInsets.all(18),
              child: Column(
                children: [

                  const SizedBox(height: 10),
                  _profileCard(staff),

                  const SizedBox(height: 25),

                  _sectionTitle("General"),

                  const SizedBox(height: 10),

                  _settingTile(
                    Icons.person_outline,
                    "Edit Profile",
                    "Update your personal information",
                  ),

                  _settingTile(
                    Icons.language,
                    "Language",
                    "English",
                  ),

                  _settingTile(
                    Icons.dark_mode_outlined,
                    "Theme",
                    "Light Mode",
                  ),

                  const SizedBox(height: 20),

                  _sectionTitle("Security"),

                  const SizedBox(height: 10),

                  _settingTile(
                    Icons.lock_outline,
                    "Change Password",
                    "Update account password",
                  ),

                  _settingTile(
                    Icons.fingerprint,
                    "Biometric Login",
                    "Enable fingerprint login",
                    trailing: Switch(
                      value: false,
                      onChanged: (_) {},
                    ),
                  ),

                  const SizedBox(height: 20),

                  _sectionTitle("Work"),

                  const SizedBox(height: 10),

                  _settingTile(
                    Icons.history,
                    "Attendance History",
                    "View attendance records",
                  ),

                  _settingTile(
                    Icons.calendar_month,
                    "Leave Requests",
                    "View applied leaves",
                  ),

                  const SizedBox(height: 20),

                  _sectionTitle("Support"),

                  const SizedBox(height: 10),

                  _settingTile(
                    Icons.help_outline,
                    "Help Center",
                    "FAQ & Support",
                  ),

                  _settingTile(
                    Icons.info_outline,
                    "About App",
                    "Version 1.0.0",
                  ),

                  const SizedBox(height: 35),

                  SizedBox(
                    width: double.infinity,
                    height: 58,
                    child: ElevatedButton.icon(
                      icon: const Icon(
                        Icons.logout,
                        color: Colors.white,
                      ),
                      label: const Text(
                        "Logout",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight:
                          FontWeight.bold,
                        ),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor:
                        Colors.redAccent,
                        shape:
                        RoundedRectangleBorder(
                          borderRadius:
                          BorderRadius.circular(
                              18),
                        ),
                      ),
                      onPressed: () {
                        _logoutDialog(context);
                      },
                    ),
                  ),

                  const SizedBox(height: 20),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _profileCard(staff) {
    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        borderRadius:
        BorderRadius.circular(22),
        gradient: const LinearGradient(
          colors: [
            Color(0xff4F46E5),
            Color(0xff6366F1),
          ],
        ),
      ),
      child: Column(
        children: [

          const CircleAvatar(
            radius: 45,
            backgroundColor: Colors.white,
            child: Icon(
              Icons.person,
              size: 45,
              color: Color(0xff4F46E5),
            ),
          ),

          const SizedBox(height: 15),

          Text(
            staff?.fullName ?? "Employee",
            style: const TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 5),

          Text(
            staff?.email ?? "",
            style: const TextStyle(
              color: Colors.white70,
            ),
          ),

          const SizedBox(height: 18),

          Row(
            children: [

              Expanded(
                child: _infoBox(
                  "Employee ID",
                  staff?.employeeId ?? "-",
                ),
              ),

              const SizedBox(width: 12),

              Expanded(
                child: _infoBox(
                  "Department",
                  staff?.department ?? "-",
                ),
              ),
            ],
          ),

          const SizedBox(height: 12),

          Row(
            children: [

              Expanded(
                child: _infoBox(
                  "Role",
                  staff?.role ?? "-",
                ),
              ),

              const SizedBox(width: 12),

              Expanded(
                child: _infoBox(
                  "Status",
                  staff?.status ?? "-",
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _infoBox(
      String title,
      String value,
      ) {
    return Container(
      padding:
      const EdgeInsets.symmetric(
        vertical: 12,
      ),
      decoration: BoxDecoration(
        color: Colors.white24,
        borderRadius:
        BorderRadius.circular(15),
      ),
      child: Column(
        children: [
          Text(
            title,
            style: const TextStyle(
              color: Colors.white70,
              fontSize: 12,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Colors.white,
              fontWeight:
              FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _sectionTitle(String title) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Text(
        title,
        style: const TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: 19,
        ),
      ),
    );
  }

  Widget _settingTile(
      IconData icon,
      String title,
      String subtitle, {
        Widget? trailing,
      }) {
    return Card(
      elevation: 0,
      margin:
      const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(
        borderRadius:
        BorderRadius.circular(18),
      ),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor:
          Colors.indigo.shade50,
          child: Icon(
            icon,
            color: Colors.indigo,
          ),
        ),
        title: Text(title),
        subtitle: Text(subtitle),
        trailing:
        trailing ??
            const Icon(
              Icons.arrow_forward_ios,
              size: 16,
            ),
      ),
    );
  }

  void _logoutDialog(
      BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        shape:
        RoundedRectangleBorder(
          borderRadius:
          BorderRadius.circular(
              20),
        ),
        title: const Text("Logout"),
        content: const Text(
          "Are you sure you want to logout?",
        ),
        actions: [

          TextButton(
            onPressed: () =>
                Navigator.pop(context),
            child: const Text("Cancel"),
          ),

          ElevatedButton(
            style:
            ElevatedButton.styleFrom(
              backgroundColor:
              Colors.red,
            ),
            onPressed: () async {
              await context
                  .read<AuthCubit>()
                  .logout();

              if (context.mounted) {
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(
                    builder: (_) =>
                    const AuthScreen(),
                  ),
                      (route) => false,
                );
              }
            },
            child: const Text(
              "Logout",
              style: TextStyle(
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }
}