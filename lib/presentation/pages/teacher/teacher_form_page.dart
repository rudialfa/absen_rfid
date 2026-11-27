import 'package:absensi/core/core.dart';
import 'package:absensi/data/model/request/teacher/teacher_request_model.dart';
import 'package:absensi/data/model/response/class/class_response_model.dart';
import 'package:absensi/data/model/response/teacher/teacher_response_model.dart';
import 'package:absensi/presentation/bloc/class/class_bloc.dart';
import 'package:absensi/presentation/bloc/teacher/teacher_bloc.dart';
import 'package:absensi/presentation/pages/shared/credentials_dialog.dart';
import 'package:absensi/presentation/pages/student/scan_card_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class TeacherFormPage extends StatefulWidget {
  final TeacherModel? initial;
  const TeacherFormPage({super.key, this.initial});

  @override
  State<TeacherFormPage> createState() => _TeacherFormPageState();
}

class _TeacherFormPageState extends State<TeacherFormPage> {
  late final TextEditingController nameC;
  late final TextEditingController emailC;

  final Set<int> _classIds = {};
  String? _uid; // hasil scan, hanya untuk tambah guru
  bool _active = true;

  bool get isEdit => widget.initial != null;

  @override
  void initState() {
    super.initState();
    final i = widget.initial;
    nameC = TextEditingController(text: i?.name ?? '');
    emailC = TextEditingController(text: i?.email ?? '');
    _active = i?.isActive ?? true;
    _classIds.addAll(i?.classes.map((c) => c.id) ?? const <int>[]);

    context.read<ClassBloc>().add(const ClassEvent.getList());
  }

  @override
  void dispose() {
    nameC.dispose();
    emailC.dispose();
    super.dispose();
  }

  void _snack(String message, {bool error = true}) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: error ? Colors.red : Colors.green,
      ),
    );
  }

  Future<void> _scan() async {
    final uid = await context.push<String>(
      const ScanCardPage(title: 'Scan kartu guru'),
    );
    if (uid == null || !mounted) return;
    setState(() => _uid = uid);
  }

  Future<bool> _confirm({
    required String title,
    required String message,
    required String action,
  }) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(title),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Batal'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text(action),
          ),
        ],
      ),
    );
    return ok ?? false;
  }

  Future<void> _replaceCard() async {
    final i = widget.initial!;

    final uid = await context.push<String>(
      const ScanCardPage(title: 'Scan kartu pengganti'),
    );
    if (uid == null || !mounted) return;

    final ok = await _confirm(
      title: 'Ganti kartu?',
      message: 'Kartu lama ${i.rfidUid} milik ${i.name} tidak berlaku lagi. '
          'Kartu baru: $uid.',
      action: 'Ganti',
    );
    if (!ok || !mounted) return;

    context.read<TeacherBloc>().add(TeacherEvent.replaceCard(i.id));
  }

  Future<void> _resetPassword() async {
    final i = widget.initial!;

    final ok = await _confirm(
      title: 'Reset password?',
      message: 'Password lama ${i.name} tidak berlaku lagi dan semua sesinya '
          'keluar. Password baru ditampilkan sekali.',
      action: 'Reset',
    );
    if (!ok || !mounted) return;

    context
        .read<TeacherBloc>()
        .add(TeacherEvent.resetPassword(i.userId, i.email));
  }

  Future<void> _onIssued(
    String email,
    String password,
    bool isNew,
    bool hasToken,
  ) async {
    await showCredentialsDialog(
      context,
      title: isNew ? 'Akun guru dibuat' : 'Password baru',
      email: email,
      password: password,
      note: hasToken
          ? null
          : 'Kartu belum bertoken (kartu lama). Anti kartu clone belum aktif.',
    );
    if (!mounted) return;

    if (isNew) {
      Navigator.pop(context, true);
    } else {
      _snack('Password guru direset', error: false);
    }
  }

  void _submit() {
    FocusScope.of(context).unfocus();

    final name = nameC.text.trim();
    if (name.isEmpty) {
      _snack('Nama wajib diisi');
      return;
    }
    if (name.length > 100) {
      _snack('Nama maksimal 100 karakter');
      return;
    }

    final ids = _classIds.toList()..sort();

    if (isEdit) {
      context.read<TeacherBloc>().add(
            TeacherEvent.update(
              widget.initial!.id,
              TeacherUpdateRequestModel(
                name: name,
                isActive: _active,
                classIds: ids,
              ),
            ),
          );
      return;
    }

    final email = emailC.text.trim();
    if (!RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(email)) {
      _snack('Email tidak valid');
      return;
    }
    if (_uid == null) {
      _snack('Scan kartu guru dulu');
      return;
    }

    context.read<TeacherBloc>().add(
          TeacherEvent.create(
            TeacherCreateRequestModel(
              name: name,
              email: email,
              rfidUid: _uid!,
              classIds: ids,
            ),
          ),
        );
  }

  Widget _classField(bool saving) {
    return BlocBuilder<ClassBloc, ClassState>(
      builder: (context, state) {
        return state.maybeWhen<Widget>(
          loaded: (items) {
            if (items.isEmpty) {
              return const Text(
                'Belum ada kelas. Kelas dibuat dari menu "Murid dan kartu".',
                style: TextStyle(color: AppColors.gray),
              );
            }

            return Wrap(
              spacing: 8,
              runSpacing: 4,
              children: items.map((ClassModel c) {
                return FilterChip(
                  label: Text(c.name),
                  selected: _classIds.contains(c.id),
                  onSelected: saving
                      ? null
                      : (selected) => setState(() {
                            if (selected) {
                              _classIds.add(c.id);
                            } else {
                              _classIds.remove(c.id);
                            }
                          }),
                );
              }).toList(),
            );
          },
          error: (message) => Text(
            message,
            style: const TextStyle(color: AppColors.red),
          ),
          orElse: () => const LinearProgressIndicator(),
        );
      },
    );
  }

  Widget _cardSection(bool saving) {
    final i = widget.initial;
    final uid = isEdit ? i!.rfidUid : _uid;

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AppColors.stroke),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Kartu RFID',
            style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700),
          ),
          const SpaceHeight(8),
          if (uid == null)
            const Text(
              'Belum ada kartu. Tekan "Scan kartu", lalu tempelkan kartu ke '
              'perangkat.',
              style: TextStyle(color: AppColors.gray),
            )
          else ...[
            Text(
              'UID: $uid',
              style: const TextStyle(
                fontFamily: 'monospace',
                fontWeight: FontWeight.w700,
                letterSpacing: 1,
              ),
            ),
            const SpaceHeight(4),
            Text(
              isEdit
                  ? (i!.hasToken
                      ? 'Token anti kartu clone aktif'
                      : 'Belum bertoken (anti kartu clone belum aktif)')
                  : 'Token sudah ditulis ke kartu. Simpan dalam 5 menit.',
              style: const TextStyle(color: AppColors.gray, fontSize: 12),
            ),
          ],
          const SpaceHeight(12),
          Button.outlined(
            onPressed: isEdit ? _replaceCard : _scan,
            label: isEdit
                ? 'Ganti kartu'
                : (uid == null ? 'Scan kartu' : 'Scan ulang kartu'),
            icon: const Icon(Icons.nfc),
            disabled: saving,
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(isEdit ? 'Edit Guru' : 'Tambah Guru')),
      body: BlocConsumer<TeacherBloc, TeacherState>(
        listener: (context, state) {
          state.maybeWhen(
            saveFailed: (message) => _snack(message),
            saved: (message) {
              _snack(message, error: false);
              Navigator.pop(context, true);
            },
            passwordIssued: (email, password, isNew, hasToken) =>
                _onIssued(email, password, isNew, hasToken),
            orElse: () {},
          );
        },
        builder: (context, state) {
          final saving =
              state.maybeWhen(saving: () => true, orElse: () => false);

          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              CustomTextField(
                controller: nameC,
                label: 'Nama',
                textCapitalization: TextCapitalization.words,
                prefixIcon: const Icon(Icons.person_outline),
                readOnly: saving,
              ),
              const SpaceHeight(16),
              CustomTextField(
                controller: emailC,
                label: 'Email',
                keyboardType: TextInputType.emailAddress,
                prefixIcon: const Icon(Icons.email_outlined),
                readOnly: saving || isEdit,
                helperText: isEdit
                    ? 'Email tidak bisa diubah'
                    : 'Untuk masuk ke aplikasi. Password dibuat otomatis.',
              ),
              const SpaceHeight(16),
              const Text(
                'Kelas yang diampu',
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700),
              ),
              const SpaceHeight(8),
              _classField(saving),
              const SpaceHeight(16),
              _cardSection(saving),
              if (isEdit) ...[
                const SpaceHeight(8),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: const Text(
                    'Guru aktif',
                    style: TextStyle(fontWeight: FontWeight.w700),
                  ),
                  subtitle: const Text(
                    'Guru nonaktif tidak bisa masuk dan kartunya dianggap '
                    'tidak terdaftar. Riwayat absensi tetap tersimpan.',
                  ),
                  value: _active,
                  onChanged: saving
                      ? null
                      : (value) => setState(() => _active = value),
                ),
                const SpaceHeight(8),
                Button.outlined(
                  onPressed: _resetPassword,
                  label: 'Reset password',
                  icon: const Icon(Icons.lock_reset),
                  disabled: saving,
                ),
              ],
              const SpaceHeight(24),
              Button.filled(
                onPressed: _submit,
                label: saving
                    ? 'Menyimpan...'
                    : (isEdit ? 'Simpan' : 'Tambah guru'),
                disabled: saving,
              ),
            ],
          );
        },
      ),
    );
  }
}
