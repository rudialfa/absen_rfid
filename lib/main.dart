import 'package:absensi/core/core.dart';
import 'package:absensi/data/datasources/attendance_remote_datasource.dart';
import 'package:absensi/data/datasources/auth_local_datsource.dart';
import 'package:absensi/data/datasources/auth_remote_datasource.dart';
import 'package:absensi/data/datasources/ble_provision_datasource.dart';
import 'package:absensi/data/datasources/class_remote_datasource.dart';
import 'package:absensi/data/datasources/device_remote_datasource.dart';
import 'package:absensi/data/datasources/school_remote_datasource.dart';
import 'package:absensi/data/datasources/settings_remote_datasource.dart';
import 'package:absensi/data/datasources/student_remote_datasource.dart';
import 'package:absensi/data/datasources/teacher_remote_datasource.dart';
import 'package:absensi/presentation/bloc/attendance/attendance_bloc.dart';
import 'package:absensi/presentation/bloc/auth/auth_bloc.dart';
import 'package:absensi/presentation/bloc/class/class_bloc.dart';
import 'package:absensi/presentation/bloc/device/device_bloc.dart';
import 'package:absensi/presentation/bloc/provision/provision_bloc.dart';
import 'package:absensi/presentation/bloc/school/school_bloc.dart';
import 'package:absensi/presentation/bloc/school_admin/school_admin_bloc.dart';
import 'package:absensi/presentation/bloc/settings/settings_bloc.dart';
import 'package:absensi/presentation/bloc/student/student_bloc.dart';
import 'package:absensi/presentation/bloc/teacher/teacher_bloc.dart';
import 'package:absensi/presentation/pages/auth/login_page.dart';
import 'package:absensi/presentation/pages/home/home_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

final _navigatorKey = GlobalKey<NavigatorState>();

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) =>
              AuthBloc(AuthRemoteDatasource(), AuthLocalDatsource())
                ..add(const AuthEvent.started()),
        ),
        BlocProvider(
          create: (context) => SettingsBloc(SettingsRemoteDatasource()),
        ),
        BlocProvider(
          create: (context) => StudentBloc(StudentRemoteDatasource()),
        ),
        BlocProvider(
          create: (context) => ClassBloc(ClassRemoteDatasource()),
        ),
        BlocProvider(
          create: (context) => DeviceBloc(DeviceRemoteDatasource()),
        ),
        BlocProvider(
          create: (context) => AttendanceBloc(
            AttendanceRemoteDatasource(),
            StudentRemoteDatasource(),
          ),
        ),
        BlocProvider(
          create: (context) => ProvisionBloc(BleProvisionDatasource()),
        ),
        BlocProvider(
          create: (context) => TeacherBloc(TeacherRemoteDatasource()),
        ),
        BlocProvider(
          create: (context) => SchoolBloc(SchoolRemoteDatasource()),
        ),
        BlocProvider(
          create: (context) => SchoolAdminBloc(SchoolRemoteDatasource()),
        ),
      ],
      child: MaterialApp(
        title: Variables.appName,
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light,
        navigatorKey: _navigatorKey,
        // Begitu keluar (logout atau sesi berakhir), tutup semua halaman yang
        // terbuka supaya yang tampil halaman login.
        builder: (context, child) => BlocListener<AuthBloc, AuthState>(
          listenWhen: (previous, current) => current.maybeWhen(
            unauthenticated: (_) => true,
            orElse: () => false,
          ),
          listener: (context, state) =>
              _navigatorKey.currentState?.popUntil((route) => route.isFirst),
          child: child ?? const SizedBox.shrink(),
        ),
        home: BlocBuilder<AuthBloc, AuthState>(
          builder: (context, state) => state.maybeWhen<Widget>(
            authenticated: (_) => const HomePage(),
            initial: () => const _Splash(),
            orElse: () => const LoginPage(),
          ),
        ),
      ),
    );
  }
}

class _Splash extends StatelessWidget {
  const _Splash();

  @override
  Widget build(BuildContext context) {
    return const Scaffold(body: Center(child: CircularProgressIndicator()));
  }
}
