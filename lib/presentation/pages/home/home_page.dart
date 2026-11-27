import 'package:absensi/core/core.dart';
import 'package:absensi/presentation/bloc/auth/auth_bloc.dart';
import 'package:absensi/presentation/pages/attendance/attendance_page.dart';
import 'package:absensi/presentation/pages/device/device_list_page.dart';
import 'package:absensi/presentation/pages/device/device_setup_page.dart';
import 'package:absensi/presentation/pages/settings/settings_page.dart';
import 'package:absensi/presentation/pages/student/student_list_page.dart';
import 'package:absensi/presentation/pages/super/school_list_page.dart';
import 'package:absensi/presentation/pages/teacher/teacher_list_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(Variables.appName),
        actions: [
          IconButton(
            tooltip: 'Keluar',
            icon: const Icon(Icons.logout),
            onPressed: () =>
                context.read<AuthBloc>().add(const AuthEvent.logout()),
          ),
        ],
      ),
      body: BlocBuilder<AuthBloc, AuthState>(
        builder: (context, state) {
          final user = state.maybeWhen(
            authenticated: (u) => u,
            orElse: () => null,
          );
          final schoolName = user?.schoolName;

          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Column(
                children: [
                  const SpaceHeight(8),
                  const Icon(
                    Icons.verified_user,
                    size: 64,
                    color: AppColors.primary,
                  ),
                  const SpaceHeight(16),
                  Text(
                    'Halo, ${user?.name ?? '-'}',
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SpaceHeight(4),
                  Text(user?.email ?? ''),
                  if (schoolName != null) ...[
                    const SpaceHeight(4),
                    Text(
                      schoolName,
                      style: const TextStyle(
                        fontWeight: FontWeight.w600,
                        color: AppColors.gray,
                      ),
                    ),
                  ],
                  const SpaceHeight(12),
                  Chip(label: Text(user?.roleLabel ?? '-')),
                ],
              ),
              const SpaceHeight(24),
              if (user?.isSuperAdmin ?? false) ...[
                _MenuTile(
                  icon: Icons.school_outlined,
                  title: 'Sekolah',
                  subtitle:
                      'Tambah sekolah, admin sekolah, aktif atau nonaktif, kunci kartu',
                  onTap: () => context.push(const SchoolListPage()),
                ),
              ] else if (user?.isAdmin ?? false) ...[
                _MenuTile(
                  icon: Icons.fact_check_outlined,
                  title: 'Kehadiran',
                  subtitle: 'Pantau absensi murid dan guru, per tanggal',
                  onTap: () => context.push(const AttendancePage()),
                ),
                const SpaceHeight(12),
                _MenuTile(
                  icon: Icons.badge_outlined,
                  title: 'Murid dan kartu',
                  subtitle: 'Tambah murid, daftarkan kartu, ganti kartu hilang',
                  onTap: () => context.push(const StudentListPage()),
                ),
                const SpaceHeight(12),
                _MenuTile(
                  icon: Icons.co_present_outlined,
                  title: 'Guru dan kartu',
                  subtitle:
                      'Tambah guru, daftarkan kartu, kelas yang diampu, reset password',
                  onTap: () => context.push(const TeacherListPage()),
                ),
                const SpaceHeight(12),
                _MenuTile(
                  icon: Icons.memory,
                  title: 'Perangkat (ESP32)',
                  subtitle: 'Tambah perangkat, device key, ganti nama, hapus',
                  onTap: () => context.push(const DeviceListPage()),
                ),
                const SpaceHeight(12),
                _MenuTile(
                  icon: Icons.bluetooth_searching,
                  title: 'Setup ESP32 (BLE)',
                  subtitle:
                      'Kirim Wi-Fi, alamat server, dan device key ke ESP32',
                  onTap: () => context.push(const DeviceSetupPage()),
                ),
                const SpaceHeight(12),
                _MenuTile(
                  icon: Icons.settings_outlined,
                  title: 'Setelan perangkat',
                  subtitle:
                      'Jam masuk, batas terlambat, jam pulang, cooldown, teks LCD',
                  onTap: () => context.push(const SettingsPage()),
                ),
              ] else
                const Text(
                  'Dashboard untuk peran ini menyusul di tahap berikutnya.',
                  textAlign: TextAlign.center,
                ),
            ],
          );
        },
      ),
    );
  }
}

class _MenuTile extends StatelessWidget {
  const _MenuTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AppColors.stroke),
      ),
      child: ListTile(
        leading: Icon(icon, color: AppColors.primary),
        title: Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.w700),
        ),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.chevron_right),
        onTap: onTap,
      ),
    );
  }
}
