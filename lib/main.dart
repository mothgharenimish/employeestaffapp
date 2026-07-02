import 'package:employeestaffapp/firebase_options.dart';
import 'package:employeestaffapp/repository/AttendanceRepository/attendancefirestorerepository.dart';
import 'package:employeestaffapp/repository/AttendanceRepository/attendancerepository.dart';
import 'package:employeestaffapp/repository/HRLeaveRepository/hrleaverepository.dart';
import 'package:employeestaffapp/repository/LeaveRepository/leaverepository.dart';
import 'package:employeestaffapp/view/Home/Home.dart';
import 'package:employeestaffapp/view/auth/auth_screen.dart';
import 'package:employeestaffapp/viewmodel/Attendancecubit/attendancecubit.dart';
import 'package:employeestaffapp/viewmodel/AuthCubit/auth_cubit.dart';
import 'package:employeestaffapp/viewmodel/HRLeaveCubit/hrleavecubit.dart';
import 'package:employeestaffapp/viewmodel/LeaveRequestCubit/leaverequestcubit.dart';
import 'package:employeestaffapp/viewmodel/staff_cubit.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) => AuthCubit(),
        ),
        
        BlocProvider(
          create: (_) => StaffCubit(),
        ),

        BlocProvider(
          create: (_) => AttendanceCubit(
            Attendancerepository(),
            AttendanceFirestoreRepository(),
          ),
        ),

        BlocProvider(
          create: (_) => LeaveCubit(
            LeaveRepository(),
          ),
        ),

        BlocProvider(
          create: (_) => HrLeaveCubit(
            HrLeaveRepository(),
          ),
        )
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Employee Management System',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(
            seedColor: Colors.indigo,
          ),
          fontFamily: 'Roboto',
          useMaterial3: true,
        ),
        home: const AuthScreen(),
        routes: {
          '/home': (context) =>  Home(),
        },
      ),
    );
  }
}