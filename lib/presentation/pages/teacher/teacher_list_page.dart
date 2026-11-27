import 'package:absensi/core/core.dart';
import 'package:absensi/data/model/response/teacher/teacher_response_model.dart';
import 'package:absensi/presentation/bloc/teacher/teacher_bloc.dart';
import 'package:absensi/presentation/pages/teacher/teacher_form_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

enum _Filter { all, active, inactive }

class TeacherListPage extends StatefulWidget {
  const TeacherListPage({super.key});

  @override
  State<TeacherListPage> createState() => _TeacherListPageState();
}

class _TeacherListPageState extends State<TeacherListPage> {
  final searchC = TextEditingController();
  _Filter _filter = _Filter.all;

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void dispose() {
    searchC.dispose();
    super.dispose();
  }

  void _load() => context.read<TeacherBloc>().add(const TeacherEvent.getList());

  Future<void> _open([TeacherModel? teacher]) async {
    final changed = await context.push<bool>(TeacherFormPage(initial: teacher));
    if (changed == true && mounted) _load();
  }

  List<TeacherModel> _visible(List<TeacherModel> items) {
    final q = searchC.text.trim().toLowerCase();

    return items.where((t) {
      if (_filter == _Filter.active && !t.isActive) return false;
      if (_filter == _Filter.inactive && t.isActive) return false;
      if (q.isEmpty) return true;

      return t.name.toLowerCase().contains(q) ||
          t.email.toLowerCase().contains(q) ||
          t.rfidUid.toLowerCase().contains(q);
    }).toList();
  }

  Widget _filterChip(String label, _Filter value) {
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: ChoiceChip(
        label: Text(label),
        selected: _filter == value,
        onSelected: (_) => setState(() => _filter = value),
      ),
    );
  }

  Widget _tile(TeacherModel t) {
    final classes = t.classes.isEmpty
        ? 'Belum mengampu kelas'
        : t.classes.map((c) => c.name).join(', ');

    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AppColors.stroke),
      ),
      child: ListTile(
        isThreeLine: true,
        leading: CircleAvatar(
          backgroundColor: t.isActive ? AppColors.primary : AppColors.gray,
          child: Text(
            t.name.isEmpty ? '?' : t.name[0].toUpperCase(),
            style: const TextStyle(color: AppColors.white),
          ),
        ),
        title: Text(
          t.name,
          style: const TextStyle(fontWeight: FontWeight.w700),
        ),
        subtitle: Text('${t.email}\n$classes'),
        trailing: !t.isActive
            ? const Text('Nonaktif', style: TextStyle(color: AppColors.red))
            : (t.hasToken
                ? const Icon(Icons.verified_outlined, color: Colors.green)
                : const Icon(Icons.warning_amber_outlined,
                    color: Colors.orange)),
        onTap: () => _open(t),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Guru dan kartu')),
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColors.primary,
        foregroundColor: AppColors.white,
        onPressed: _open,
        child: const Icon(Icons.add),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
            child: TextField(
              controller: searchC,
              onChanged: (_) => setState(() {}),
              decoration: InputDecoration(
                hintText: 'Cari nama, email, atau UID',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
            child: Row(
              children: [
                _filterChip('Semua', _Filter.all),
                _filterChip('Aktif', _Filter.active),
                _filterChip('Nonaktif', _Filter.inactive),
              ],
            ),
          ),
          Expanded(
            child: BlocBuilder<TeacherBloc, TeacherState>(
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
                    final visible = _visible(items);

                    return RefreshIndicator(
                      onRefresh: () async => _load(),
                      child: ListView(
                        padding: const EdgeInsets.all(16),
                        children: [
                          if (visible.isEmpty)
                            Padding(
                              padding: const EdgeInsets.only(top: 80),
                              child: Center(
                                child: Text(
                                  items.isEmpty
                                      ? 'Belum ada guru.'
                                      : 'Tidak ada guru yang cocok.',
                                ),
                              ),
                            )
                          else
                            ...visible.map(_tile),
                        ],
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
                  orElse: () =>
                      const Center(child: CircularProgressIndicator()),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
