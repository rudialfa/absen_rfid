import 'package:absensi/core/core.dart';
import 'package:absensi/data/model/request/school/school_request_model.dart';
import 'package:absensi/presentation/bloc/school/school_bloc.dart';
import 'package:absensi/presentation/pages/shared/credentials_dialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Tambah sekolah baru beserta admin pertamanya
class SchoolFormPage extends StatefulWidget {
  const SchoolFormPage({super.key});

  @override
  State<SchoolFormPage> createState() => _SchoolFormPageState();
}

class _SchoolFormPageState extends State<SchoolFormPage> {
  final nameC = TextEditingController();
  final adminNameC = TextEditingController();
  final adminEmailC = TextEditingController();

  @override
  void dispose() {
    nameC.dispose();
    adminNameC.dispose();
    adminEmailC.dispose();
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

  Future<void> _onCreated(
      String schoolName, String email, String password) async {
    await showCredentialsDialog(
      context,
      title: 'Sekolah dibuat',
      email: email,
      password: password,
      note: 'Berikan email dan password ini ke admin $schoolName. '
          'Kunci kartu sekolah dibuat otomatis dan tidak ditampilkan.',
    );
    if (!mounted) return;
    Navigator.pop(context, true);
  }

  void _submit() {
    FocusScope.of(context).unfocus();

    final name = nameC.text.trim();
    final adminName = adminNameC.text.trim();
    final email = adminEmailC.text.trim();

    if (name.isEmpty || name.length > 100) {
      _snack('Nama sekolah wajib diisi, maksimal 100 karakter');
      return;
    }
    if (adminName.isEmpty || adminName.length > 100) {
      _snack('Nama admin wajib diisi, maksimal 100 karakter');
      return;
    }
    if (!RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(email)) {
      _snack('Email admin tidak valid');
      return;
    }

    context.read<SchoolBloc>().add(
          SchoolEvent.create(
            SchoolCreateRequestModel(
              name: name,
              adminName: adminName,
              adminEmail: email,
            ),
          ),
        );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tambah Sekolah')),
      body: BlocConsumer<SchoolBloc, SchoolState>(
        listener: (context, state) {
          state.maybeWhen(
            saveFailed: (message) => _snack(message),
            created: (school, email, password) =>
                _onCreated(school.name, email, password),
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
                label: 'Nama sekolah',
                textCapitalization: TextCapitalization.words,
                prefixIcon: const Icon(Icons.school_outlined),
                readOnly: saving,
              ),
              const SpaceHeight(16),
              CustomTextField(
                controller: adminNameC,
                label: 'Nama admin sekolah',
                textCapitalization: TextCapitalization.words,
                prefixIcon: const Icon(Icons.person_outline),
                readOnly: saving,
              ),
              const SpaceHeight(16),
              CustomTextField(
                controller: adminEmailC,
                label: 'Email admin sekolah',
                keyboardType: TextInputType.emailAddress,
                prefixIcon: const Icon(Icons.email_outlined),
                readOnly: saving,
                helperText: 'Password dibuat otomatis dan tampil sekali.',
              ),
              const SpaceHeight(24),
              Button.filled(
                onPressed: _submit,
                label: saving ? 'Menyimpan...' : 'Buat sekolah',
                disabled: saving,
              ),
            ],
          );
        },
      ),
    );
  }
}
