import 'package:absensi/core/core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// Menampilkan password baru sekali. Tidak bisa ditutup dengan tombol back
/// atau klik di luar dialog, supaya password tidak hilang sebelum disalin.
Future<void> showCredentialsDialog(
  BuildContext context, {
  required String title,
  required String email,
  required String password,
  String? note,
}) {
  return showDialog<void>(
    context: context,
    barrierDismissible: false,
    builder: (context) => _CredentialsDialog(
      title: title,
      email: email,
      password: password,
      note: note,
    ),
  );
}

class _CredentialsDialog extends StatefulWidget {
  const _CredentialsDialog({
    required this.title,
    required this.email,
    required this.password,
    this.note,
  });

  final String title;
  final String email;
  final String password;
  final String? note;

  @override
  State<_CredentialsDialog> createState() => _CredentialsDialogState();
}

class _CredentialsDialogState extends State<_CredentialsDialog> {
  bool _copied = false;

  Future<void> _copy() async {
    await Clipboard.setData(ClipboardData(text: widget.password));
    if (!mounted) return;
    setState(() => _copied = true);
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      child: AlertDialog(
        title: Text(widget.title),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Email',
                style: TextStyle(fontSize: 12, color: AppColors.gray),
              ),
              SelectableText(
                widget.email,
                style: const TextStyle(fontWeight: FontWeight.w700),
              ),
              const SpaceHeight(12),
              const Text(
                'Password',
                style: TextStyle(fontSize: 12, color: AppColors.gray),
              ),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: AppColors.stroke),
                ),
                child: SelectableText(
                  widget.password,
                  style: const TextStyle(
                    fontFamily: 'monospace',
                    fontWeight: FontWeight.w700,
                    letterSpacing: 1,
                  ),
                ),
              ),
              const SpaceHeight(12),
              const Text(
                'Password ini hanya tampil sekali. Salin sekarang dan berikan '
                'ke pemilik akun. Jangan kirim ke chat atau repositori.',
                style: TextStyle(fontSize: 12, color: AppColors.gray),
              ),
              if (widget.note != null) ...[
                const SpaceHeight(8),
                Text(
                  widget.note!,
                  style: const TextStyle(fontSize: 12, color: AppColors.red),
                ),
              ],
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: _copy,
            child: Text(_copied ? 'Tersalin' : 'Salin password'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Sudah saya simpan'),
          ),
        ],
      ),
    );
  }
}
