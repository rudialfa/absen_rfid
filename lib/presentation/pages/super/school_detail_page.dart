import 'package:absensi/core/core.dart';
import 'package:absensi/data/model/request/school/school_request_model.dart';
import 'package:absensi/data/model/response/school/school_response_model.dart';
import 'package:absensi/presentation/bloc/school/school_bloc.dart';
import 'package:absensi/presentation/bloc/school_admin/school_admin_bloc.dart';
import 'package:absensi/presentation/pages/shared/credentials_dialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SchoolDetailPage extends StatefulWidget {
  final SchoolModel initial;
  const SchoolDetailPage({super.key, required this.initial});

  @override
  State<SchoolDetailPage> createState() => _SchoolDetailPageState();
}

class _SchoolDetailPageState extends State<SchoolDetailPage> {
  late SchoolModel _school;
  late final TextEditingController nameC;

  bool _schoolSaving = false;
  bool _adminSaving = false;

  bool get _busy => _schoolSaving || _adminSaving;

  @override
  void initState() {
    super.initState();
    _school = widget.initial;
    nameC = TextEditingController(text: _school.name);
    _loadAdmins();
  }

  @override
  void dispose() {
    nameC.dispose();
    super.dispose();
  }

  void _loadAdmins() =>
      context.read<SchoolAdminBloc>().add(SchoolAdminEvent.getList(_school.id));

  void _snack(String message, {bool error = true}) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: error ? Colors.red : Colors.green,
      ),
    );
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

  void _saveName() {
    FocusScope.of(context).unfocus();

    final name = nameC.text.trim();
    if (name.isEmpty || name.length > 100) {
      _snack('Nama sekolah wajib diisi, maksimal 100 karakter');
      return;
    }
    if (name == _school.name) return;

    context.read<SchoolBloc>().add(
          SchoolEvent.update(_school.id, SchoolUpdateRequestModel(name: name)),
        );
  }

  Future<void> _toggleActive(bool value) async {
    if (!value) {
      final ok = await _confirm(
        title: 'Nonaktifkan "${_school.name}"?',
        message: 'Semua admin, guru, wali, dan perangkat sekolah ini langsung '
            'tidak bisa masuk atau absen. Data tetap tersimpan dan bisa '
            'diaktifkan lagi.',
        action: 'Nonaktifkan',
      );
      if (!ok || !mounted) return;
    }

    context.read<SchoolBloc>().add(
          SchoolEvent.update(
            _school.id,
            SchoolUpdateRequestModel(isActive: value),
          ),
        );
  }

  Future<void> _rotateKey() async {
    final ok = await _confirm(
      title: 'Putar kunci kartu?',
      message: 'Kunci baru dibuat acak. Semua kartu yang sudah didaftarkan '
          'dengan kunci lama harus didaftarkan ulang. Lakukan ini hanya kalau '
          'kunci lama diduga bocor.',
      action: 'Putar kunci',
    );
    if (!ok || !mounted) return;

    context.read<SchoolBloc>().add(SchoolEvent.rotateKey(_school.id));
  }

  Future<void> _setKey() async {
    final key = await showDialog<String>(
      context: context,
      builder: (context) => const _KeyInputDialog(),
    );
    if (key == null || !mounted) return;

    context.read<SchoolBloc>().add(
          SchoolEvent.setKey(_school.id, CardKeyRequestModel(cardKey: key)),
        );
  }

  Future<void> _addAdmin() async {
    final input = await showDialog<(String, String)>(
      context: context,
      builder: (context) => const _AdminInputDialog(),
    );
    if (input == null || !mounted) return;

    context.read<SchoolAdminBloc>().add(
          SchoolAdminEvent.create(
            _school.id,
            SchoolAdminRequestModel(name: input.$1, email: input.$2),
          ),
        );
  }

  Future<void> _resetAdmin(SchoolAdminModel admin) async {
    final ok = await _confirm(
      title: 'Reset password?',
      message: 'Password lama ${admin.name} tidak berlaku lagi dan semua '
          'sesinya keluar. Password baru ditampilkan sekali.',
      action: 'Reset',
    );
    if (!ok || !mounted) return;

    context
        .read<SchoolAdminBloc>()
        .add(SchoolAdminEvent.resetPassword(admin.id, admin.email));
  }

  Future<void> _onPasswordIssued(
      String email, String password, bool isNew) async {
    await showCredentialsDialog(
      context,
      title: isNew ? 'Admin sekolah dibuat' : 'Password baru',
      email: email,
      password: password,
    );
    if (!mounted) return;

    if (isNew) _loadAdmins();
  }

  Widget _section(String title, List<Widget> children) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AppColors.stroke),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700),
          ),
          const SpaceHeight(8),
          ...children,
        ],
      ),
    );
  }

  Widget _adminTile(SchoolAdminModel a) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: const Icon(Icons.admin_panel_settings_outlined),
      title: Text(a.name, style: const TextStyle(fontWeight: FontWeight.w700)),
      subtitle: Text(a.email),
      trailing: IconButton(
        tooltip: 'Reset password',
        icon: const Icon(Icons.lock_reset),
        onPressed: _busy ? null : () => _resetAdmin(a),
      ),
    );
  }

  Widget _admins() {
    return BlocBuilder<SchoolAdminBloc, SchoolAdminState>(
      buildWhen: (_, current) => current.maybeWhen(
        initial: () => true,
        listLoading: () => true,
        listLoaded: (_) => true,
        listFailed: (_) => true,
        orElse: () => false,
      ),
      builder: (context, state) {
        return state.maybeWhen<Widget>(
          listLoaded: (items) => items.isEmpty
              ? const Text('Belum ada admin.')
              : Column(children: items.map(_adminTile).toList()),
          listFailed: (message) => Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(message, style: const TextStyle(color: AppColors.red)),
              TextButton(
                  onPressed: _loadAdmins, child: const Text('Coba lagi')),
            ],
          ),
          orElse: () => const LinearProgressIndicator(),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocListener(
      listeners: [
        BlocListener<SchoolBloc, SchoolState>(
          listener: (context, state) {
            final saving =
                state.maybeWhen(saving: () => true, orElse: () => false);
            if (saving != _schoolSaving) setState(() => _schoolSaving = saving);

            state.maybeWhen(
              saved: (message, school) {
                setState(() => _school = school);
                nameC.text = school.name;
                _snack(message, error: false);
              },
              saveFailed: (message) => _snack(message),
              orElse: () {},
            );
          },
        ),
        BlocListener<SchoolAdminBloc, SchoolAdminState>(
          listener: (context, state) {
            final saving =
                state.maybeWhen(saving: () => true, orElse: () => false);
            if (saving != _adminSaving) setState(() => _adminSaving = saving);

            state.maybeWhen(
              saveFailed: (message) => _snack(message),
              passwordIssued: (email, password, isNew) =>
                  _onPasswordIssued(email, password, isNew),
              orElse: () {},
            );
          },
        ),
      ],
      child: Scaffold(
        appBar: AppBar(title: Text(_school.name)),
        body: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            if (_busy) const LinearProgressIndicator(),
            if (_busy) const SpaceHeight(8),
            _section('Sekolah', [
              CustomTextField(
                controller: nameC,
                label: 'Nama sekolah',
                textCapitalization: TextCapitalization.words,
                prefixIcon: const Icon(Icons.school_outlined),
                readOnly: _busy,
              ),
              const SpaceHeight(8),
              Button.outlined(
                onPressed: _saveName,
                label: 'Simpan nama',
                disabled: _busy,
              ),
              const SpaceHeight(8),
              Text(
                'Murid ${_school.students}  •  Guru ${_school.teachers}  •  '
                'Perangkat ${_school.devices}  •  Admin ${_school.admins}',
                style: const TextStyle(fontSize: 12, color: AppColors.gray),
              ),
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text(
                  'Sekolah aktif',
                  style: TextStyle(fontWeight: FontWeight.w700),
                ),
                subtitle: const Text(
                  'Sekolah nonaktif: admin, guru, wali, dan perangkatnya '
                  'ditolak. Data tetap tersimpan.',
                ),
                value: _school.isActive,
                onChanged: _busy ? null : _toggleActive,
              ),
            ]),
            _section('Kunci kartu', [
              Text(
                _school.hasCardKey
                    ? 'Kunci kartu sudah diatur.'
                    : 'Belum diatur: perangkat sekolah ini belum bisa mengambil '
                        'kunci kartu.',
                style: TextStyle(
                  color: _school.hasCardKey ? Colors.green : Colors.orange,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SpaceHeight(4),
              const Text(
                'Kunci tidak pernah ditampilkan. ESP32 mengambilnya sendiri '
                'dari server.',
                style: TextStyle(fontSize: 12, color: AppColors.gray),
              ),
              const SpaceHeight(12),
              Button.outlined(
                onPressed: _setKey,
                label: 'Isi kunci manual',
                icon: const Icon(Icons.vpn_key_outlined),
                disabled: _busy,
              ),
              const SpaceHeight(8),
              Button.outlined(
                onPressed: _rotateKey,
                label: 'Putar kunci acak',
                icon: const Icon(Icons.autorenew),
                disabled: _busy,
              ),
            ]),
            _section('Admin sekolah', [
              _admins(),
              const SpaceHeight(8),
              Button.outlined(
                onPressed: _addAdmin,
                label: 'Tambah admin',
                icon: const Icon(Icons.person_add_alt),
                disabled: _busy,
              ),
            ]),
          ],
        ),
      ),
    );
  }
}

/// Isi kunci kartu manual (12 karakter heksadesimal). Kunci tidak ditampilkan
/// kembali setelah disimpan.
class _KeyInputDialog extends StatefulWidget {
  const _KeyInputDialog();

  @override
  State<_KeyInputDialog> createState() => _KeyInputDialogState();
}

class _KeyInputDialogState extends State<_KeyInputDialog> {
  final c = TextEditingController();
  String? error;

  @override
  void dispose() {
    c.dispose();
    super.dispose();
  }

  void _ok() {
    final problem = CardKeyRequestModel.problem(c.text);
    if (problem != null) {
      setState(() => error = problem);
      return;
    }

    Navigator.pop(context, c.text.trim());
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Isi kunci kartu'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Dipakai untuk kartu yang sudah didaftarkan dengan kunci ini, '
            'supaya tetap terbaca. Jangan kirim kunci ke chat atau repositori.',
            style: TextStyle(fontSize: 12, color: AppColors.gray),
          ),
          const SpaceHeight(12),
          TextField(
            controller: c,
            autofocus: true,
            obscureText: true,
            autocorrect: false,
            enableSuggestions: false,
            maxLength: 12,
            textCapitalization: TextCapitalization.characters,
            onSubmitted: (_) => _ok(),
            decoration: InputDecoration(
              hintText: '12 karakter heksadesimal',
              errorText: error,
              errorMaxLines: 3,
            ),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Batal'),
        ),
        TextButton(onPressed: _ok, child: const Text('Simpan')),
      ],
    );
  }
}

/// Nama dan email admin baru
class _AdminInputDialog extends StatefulWidget {
  const _AdminInputDialog();

  @override
  State<_AdminInputDialog> createState() => _AdminInputDialogState();
}

class _AdminInputDialogState extends State<_AdminInputDialog> {
  final nameC = TextEditingController();
  final emailC = TextEditingController();
  String? error;

  @override
  void dispose() {
    nameC.dispose();
    emailC.dispose();
    super.dispose();
  }

  void _ok() {
    final name = nameC.text.trim();
    final email = emailC.text.trim();

    if (name.isEmpty || name.length > 100) {
      setState(() => error = 'Nama wajib diisi, maksimal 100 karakter');
      return;
    }
    if (!RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(email)) {
      setState(() => error = 'Email tidak valid');
      return;
    }

    Navigator.pop(context, (name, email));
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Tambah admin'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            controller: nameC,
            autofocus: true,
            textCapitalization: TextCapitalization.words,
            decoration: const InputDecoration(hintText: 'Nama admin'),
          ),
          const SpaceHeight(8),
          TextField(
            controller: emailC,
            keyboardType: TextInputType.emailAddress,
            onSubmitted: (_) => _ok(),
            decoration: InputDecoration(hintText: 'Email', errorText: error),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Batal'),
        ),
        TextButton(onPressed: _ok, child: const Text('Tambah')),
      ],
    );
  }
}
