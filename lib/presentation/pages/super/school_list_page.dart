import 'package:absensi/core/core.dart';
import 'package:absensi/data/model/response/school/school_response_model.dart';
import 'package:absensi/presentation/bloc/school/school_bloc.dart';
import 'package:absensi/presentation/pages/super/school_detail_page.dart';
import 'package:absensi/presentation/pages/super/school_form_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SchoolListPage extends StatefulWidget {
  const SchoolListPage({super.key});

  @override
  State<SchoolListPage> createState() => _SchoolListPageState();
}

class _SchoolListPageState extends State<SchoolListPage> {
  @override
  void initState() {
    super.initState();
    _load();
  }

  void _load() => context.read<SchoolBloc>().add(const SchoolEvent.getList());

  Future<void> _add() async {
    await context.push<bool>(const SchoolFormPage());
    if (mounted) _load();
  }

  Future<void> _open(SchoolModel school) async {
    await context.push<bool>(SchoolDetailPage(initial: school));
    if (mounted) _load();
  }

  Widget _tile(SchoolModel s) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AppColors.stroke),
      ),
      child: ListTile(
        isThreeLine: true,
        leading: Icon(
          Icons.school_outlined,
          color: s.isActive ? AppColors.primary : AppColors.gray,
        ),
        title: Text(
          s.name,
          style: const TextStyle(fontWeight: FontWeight.w700),
        ),
        subtitle: Text(
          'Murid ${s.students}  •  Guru ${s.teachers}  •  '
          'Perangkat ${s.devices}  •  Admin ${s.admins}\n'
          '${s.isActive ? 'Aktif' : 'Nonaktif'}'
          '${s.hasCardKey ? '' : '  •  Kunci kartu belum diatur'}',
        ),
        trailing: !s.isActive
            ? const Icon(Icons.block, color: AppColors.red)
            : (s.hasCardKey
                ? const Icon(Icons.chevron_right)
                : const Icon(Icons.warning_amber_outlined,
                    color: Colors.orange)),
        onTap: () => _open(s),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Sekolah')),
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColors.primary,
        foregroundColor: AppColors.white,
        onPressed: _add,
        child: const Icon(Icons.add),
      ),
      body: BlocBuilder<SchoolBloc, SchoolState>(
        buildWhen: (_, current) => current.maybeWhen(
          initial: () => true,
          listLoading: () => true,
          listLoaded: (_) => true,
          listFailed: (_) => true,
          orElse: () => false,
        ),
        builder: (context, state) {
          return state.maybeWhen<Widget>(
            listLoaded: (items) {
              if (items.isEmpty) {
                return const Center(child: Text('Belum ada sekolah.'));
              }

              return RefreshIndicator(
                onRefresh: () async => _load(),
                child: ListView(
                  padding: const EdgeInsets.all(16),
                  children: items.map(_tile).toList(),
                ),
              );
            },
            listFailed: (message) => Center(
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
        },
      ),
    );
  }
}
