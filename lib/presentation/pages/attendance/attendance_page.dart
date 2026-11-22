import 'dart:async';

import 'package:absensi/core/core.dart';
import 'package:absensi/data/model/response/attendance/attendance_response_model.dart';
import 'package:absensi/data/model/response/student/student_response_model.dart';
import 'package:absensi/presentation/bloc/attendance/attendance_bloc.dart';
import 'package:absensi/presentation/pages/attendance/date_helper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AttendancePage extends StatefulWidget {
  const AttendancePage({super.key});

  @override
  State<AttendancePage> createState() => _AttendancePageState();
}

class _AttendancePageState extends State<AttendancePage> {
  static const _refreshEvery = Duration(seconds: 10);

  late DateTime _date;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    final now = DateTime.now();
    _date = DateTime(now.year, now.month, now.day);
    _load();

    // Pembaruan otomatis hanya untuk hari ini
    _timer = Timer.periodic(_refreshEvery, (_) {
      if (!mounted) return;
      if (isSameDay(_date, DateTime.now())) _load(silent: true);
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  bool get _isToday => isSameDay(_date, DateTime.now());

  void _load({bool silent = false}) {
    context.read<AttendanceBloc>().add(
          AttendanceEvent.load(formatYmd(_date), silent: silent),
        );
  }

  void _setDate(DateTime d) {
    setState(() => _date = DateTime(d.year, d.month, d.day));
    _load();
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _date,
      firstDate: DateTime(2020),
      lastDate: DateTime.now(),
    );
    if (picked == null || !mounted) return;
    _setDate(picked);
  }

  Widget _dateBar() {
    final today = _isToday;

    return Padding(
      padding: const EdgeInsets.fromLTRB(8, 8, 8, 0),
      child: Row(
        children: [
          IconButton(
            tooltip: 'Hari sebelumnya',
            icon: const Icon(Icons.chevron_left),
            onPressed: () =>
                _setDate(DateTime(_date.year, _date.month, _date.day - 1)),
          ),
          Expanded(
            child: InkWell(
              onTap: _pickDate,
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: Column(
                  children: [
                    Text(
                      formatDateLabel(_date),
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Text(
                      today
                          ? 'Hari ini, diperbarui otomatis tiap 10 detik'
                          : 'Ketuk untuk memilih tanggal',
                      style: const TextStyle(
                        fontSize: 11,
                        color: AppColors.gray,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          IconButton(
            tooltip: 'Hari berikutnya',
            icon: const Icon(Icons.chevron_right),
            onPressed: today
                ? null
                : () => _setDate(
                      DateTime(_date.year, _date.month, _date.day + 1),
                    ),
          ),
        ],
      ),
    );
  }

  Widget _stat(String label, int value, Color color) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 4),
        padding: const EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: AppColors.stroke),
        ),
        child: Column(
          children: [
            Text(
              '$value',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w700,
                color: color,
              ),
            ),
            FittedBox(
              child: Text(
                label,
                style: const TextStyle(fontSize: 11, color: AppColors.gray),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _summary(AttendanceBoard b) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 8, 12, 8),
      child: Row(
        children: [
          _stat('Hadir', b.onTimeCount, Colors.green),
          _stat('Terlambat', b.lateCount, Colors.orange),
          _stat(
            _isToday ? 'Belum hadir' : 'Tidak hadir',
            b.notYet.length,
            AppColors.red,
          ),
          _stat('Sudah pulang', b.checkedOutCount, AppColors.gray),
        ],
      ),
    );
  }

  Widget _chip(String label, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: color,
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  Widget _card(Widget child) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AppColors.stroke),
      ),
      child: child,
    );
  }

  Widget _avatar(String name) {
    return CircleAvatar(
      backgroundColor: AppColors.primary,
      child: Text(
        name.isEmpty ? '?' : name[0].toUpperCase(),
        style: const TextStyle(color: AppColors.white),
      ),
    );
  }

  Widget _studentTile(AttendanceModel a) {
    final out = a.checkedOutAt == null ? '' : '  •  Pulang ${a.checkedOutAt}';

    return _card(
      ListTile(
        leading: _avatar(a.studentName),
        title: Text(
          a.studentName,
          style: const TextStyle(fontWeight: FontWeight.w700),
        ),
        subtitle: Text(
          '${a.className.isEmpty ? '-' : a.className}  •  '
          'Masuk ${a.checkedInAt}$out',
        ),
        trailing: a.isLate
            ? _chip('Terlambat', Colors.orange)
            : _chip('Hadir', Colors.green),
      ),
    );
  }

  Widget _teacherTile(TeacherAttendanceModel t) {
    final out = t.checkedOutAt == null ? '' : '  •  Pulang ${t.checkedOutAt}';

    return _card(
      ListTile(
        leading: _avatar(t.teacherName),
        title: Text(
          t.teacherName,
          style: const TextStyle(fontWeight: FontWeight.w700),
        ),
        subtitle: Text('Masuk ${t.checkedInAt}$out'),
        trailing: t.checkedOutAt == null
            ? _chip('Masuk', Colors.green)
            : _chip('Pulang', AppColors.gray),
      ),
    );
  }

  Widget _notYetTile(StudentModel s) {
    return _card(
      ListTile(
        leading: _avatar(s.name),
        title: Text(
          s.name,
          style: const TextStyle(fontWeight: FontWeight.w700),
        ),
        subtitle: Text(s.className.isEmpty ? '-' : s.className),
      ),
    );
  }

  Widget _list(List<Widget> items, String empty, {String? note}) {
    return RefreshIndicator(
      onRefresh: () async => _load(),
      child: ListView(
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
        children: [
          if (note != null && items.isNotEmpty)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Text(
                note,
                style: const TextStyle(fontSize: 12, color: AppColors.gray),
              ),
            ),
          if (items.isEmpty)
            Padding(
              padding: const EdgeInsets.only(top: 80),
              child: Center(child: Text(empty)),
            )
          else
            ...items,
        ],
      ),
    );
  }

  Widget _body(AttendanceState state) {
    return state.maybeWhen<Widget>(
      loaded: (b) => Column(
        children: [
          _summary(b),
          Expanded(
            child: TabBarView(
              children: [
                _list(
                  b.students.map(_studentTile).toList(),
                  'Belum ada murid yang absen.',
                ),
                _list(
                  b.teachers.map(_teacherTile).toList(),
                  'Belum ada guru yang absen.',
                ),
                _list(
                  b.notYet.map(_notYetTile).toList(),
                  _isToday
                      ? 'Semua murid aktif sudah hadir.'
                      : 'Tidak ada data.',
                  note: _isToday
                      ? null
                      : 'Berdasarkan daftar murid aktif saat ini.',
                ),
              ],
            ),
          ),
        ],
      ),
      failed: (message) => Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                message,
                textAlign: TextAlign.center,
                style: const TextStyle(color: AppColors.red),
              ),
              const SpaceHeight(16),
              Button.outlined(
                onPressed: _load,
                label: 'Coba lagi',
                width: 200,
              ),
            ],
          ),
        ),
      ),
      orElse: () => const Center(child: CircularProgressIndicator()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AttendanceBloc, AttendanceState>(
      builder: (context, state) {
        final board = state.maybeWhen<AttendanceBoard?>(
          loaded: (b) => b,
          orElse: () => null,
        );

        return DefaultTabController(
          length: 3,
          child: Scaffold(
            appBar: AppBar(
              title: const Text('Kehadiran'),
              actions: [
                IconButton(
                  tooltip: 'Muat ulang',
                  icon: const Icon(Icons.refresh),
                  onPressed: _load,
                ),
              ],
              bottom: TabBar(
                labelColor: AppColors.primary,
                indicatorColor: AppColors.primary,
                tabs: [
                  Tab(text: 'Murid (${board?.students.length ?? 0})'),
                  Tab(text: 'Guru (${board?.teachers.length ?? 0})'),
                  Tab(
                    text: '${_isToday ? 'Belum hadir' : 'Tidak hadir'} '
                        '(${board?.notYet.length ?? 0})',
                  ),
                ],
              ),
            ),
            body: Column(
              children: [
                _dateBar(),
                Expanded(child: _body(state)),
              ],
            ),
          ),
        );
      },
    );
  }
}
