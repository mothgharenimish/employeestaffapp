import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:employeestaffapp/firebase_options.dart';
import 'package:employeestaffapp/repository/AttendanceRepository/attendancefirestorerepository.dart';
import 'package:employeestaffapp/repository/AttendanceRepository/attendancerepository.dart';
import 'package:employeestaffapp/repository/HRLeaveRepository/hrleaverepository.dart';
import 'package:employeestaffapp/repository/LeaveRepository/leaverepository.dart';
import 'package:employeestaffapp/repository/MonthlySummaryRepository/monthly_summary_repository.dart';
import 'package:employeestaffapp/view/Auth/auth_screen.dart' show AuthScreen;
import 'package:employeestaffapp/view/Home/Home.dart';
import 'package:employeestaffapp/view/sidebarxdrawer/app_shell.dart'; // ✅ changed from sidebarxdrawer.dart
import 'package:employeestaffapp/viewmodel/Attendancecubit/attendancecubit.dart';
import 'package:employeestaffapp/viewmodel/AuthCubit/auth_cubit.dart';
import 'package:employeestaffapp/viewmodel/HRLeaveCubit/hrleavecubit.dart';
import 'package:employeestaffapp/viewmodel/LeaveRequestCubit/leaverequestcubit.dart';
import 'package:employeestaffapp/viewmodel/MonthlySummaryCubit/monthly_summary_cubit.dart';
import 'package:employeestaffapp/viewmodel/staff_cubit.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  if (kIsWeb) {
    await FirebaseAuth.instance.setPersistence(Persistence.LOCAL);
  }

  print('Startup User: ${FirebaseAuth.instance.currentUser?.uid}');

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => AuthCubit()),
        BlocProvider(create: (_) => StaffCubit()),
        BlocProvider(
          create: (_) => AttendanceCubit(
            Attendancerepository(),
            AttendanceFirestoreRepository(),
          ),
        ),
        BlocProvider(create: (_) => LeaveCubit(LeaveRepository())),
        BlocProvider(create: (_) => HrLeaveCubit(HrLeaveRepository())),
        BlocProvider(create: (_) => MonthlySummaryCubit(MonthlySummaryRepository())),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Employee Management System',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
          fontFamily: 'Roboto',
          useMaterial3: true,
        ),
        home: StreamBuilder<User?>(
          stream: FirebaseAuth.instance.authStateChanges(),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Scaffold(
                body: Center(child: CircularProgressIndicator()),
              );
            }

            if (snapshot.data == null) {
              return const AuthScreen();
            }

            return FutureBuilder(
              future: FirebaseFirestore.instance
                  .collection("staff")
                  .doc(snapshot.data!.uid)
                  .get(),
              builder: (context, staffSnapshot) {
                if (staffSnapshot.connectionState == ConnectionState.waiting) {
                  return const Scaffold(
                    body: Center(child: CircularProgressIndicator()),
                  );
                }

                if (!staffSnapshot.hasData || !staffSnapshot.data!.exists) {
                  FirebaseAuth.instance.signOut();
                  return const AuthScreen();
                }

                final data = staffSnapshot.data!.data()!;

                if ((data["status"] ?? "").toString().toLowerCase() ==
                    "inactive") {
                  FirebaseAuth.instance.signOut();
                  return const AuthScreen();
                }

                final attendanceCubit = context.read<AttendanceCubit>();

                if (data["isPunchedIn"] == true &&
                    data["punchInTimestamp"] != null) {
                  final punchInTime = (data["punchInTimestamp"] as Timestamp)
                      .toDate();

                  attendanceCubit.restorePunchIn(punchInTime);
                }

                if (data["isFirstLogin"] == true) {
                  return AuthScreen(showChangePasswordDialog: true);
                }

                return const AppShell(); // ✅ changed from Sidebarxdrawer()
              },
            );
          },
        ),
        routes: {'/home': (context) => Home()},
      ),
    );
  }
}