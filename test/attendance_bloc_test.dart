import 'package:absensi/data/datasources/api_helper.dart';
import 'package:absensi/data/datasources/attendance_remote_datasource.dart';
import 'package:absensi/data/datasources/student_remote_datasource.dart';
import 'package:absensi/data/model/response/attendance/attendance_response_model.dart';
import 'package:absensi/presentation/bloc/attendance/attendance_bloc.dart';
import 'package:absensi/presentation/pages/attendance/date_helper.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

import 'test_helpers.dart';

Map<String, dynamic> att({
  int id = 1,
  int sid = 1,
  String name = 'Budi',
  String cls = 'X-A',
  String inAt = '07:05',
  String? outAt,
  String status = 'hadir',
}) =>
    {
      'id': id,
      'student': {'id': sid, 'name': name, 'class': cls},
      'date': '2026-11-14',
      'checked_in_at': inAt,
      'checked_out_at': outAt,
      'status': status,
    };

Map<String, dynamic> tch({
  int id = 1,
  int tid = 1,
  String name = 'Bu Ani',
  String inAt = '06:50',
  String? outAt,
}) =>
    {
      'id': id,
      'teacher': {'id': tid, 'name': name},
      'date': '2026-11-14',
      'checked_in_at': inAt,
      'checked_out_at': outAt,
    };

Map<String, dynamic> stu(int id, String name) => {
      'id': id,
      'name': name,
      'class': 'X-A',
      'class_id': 5,
      'rfid_uid': 'AAAA000$id',
      'is_active': true,
      'has_token': true,
    };

/// Server palsu: mengikuti tanggal yang diminta
Future<http.Response> Function(http.Request) server({
  List<Map<String, dynamic>> attendances = const [],
  List<Map<String, dynamic>> teachers = const [],
  List<Map<String, dynamic>> students = const [],
}) {
  return (req) async {
    final date = req.url.queryParameters['date'];

    switch (req.url.path) {
      case '/api/attendances':
        return reply(200, {'success': true, 'date': date, 'data': attendances});
      case '/api/teacher-attendances':
        return reply(200, {'success': true, 'date': date, 'data': teachers});
      case '/api/students':
        return reply(200, {'success': true, 'data': students});
    }
    return reply(404, {});
  };
}

final rigs = <Rig>[];

class Rig {
  Rig(Future<http.Response> Function(http.Request) handler) {
    final client = MockClient((req) async {
      calls.add(req);
      return handler(req);
    });
    final api = ApiHelper(local: AdminLocal(), client: client);
    bloc = AttendanceBloc(
      AttendanceRemoteDatasource(api: api),
      StudentRemoteDatasource(api: api),
    );
    rigs.add(this);
  }

  final calls = <http.Request>[];
  late final AttendanceBloc bloc;
}

AttendanceBoard? boardOf(AttendanceState s) =>
    s.maybeWhen<AttendanceBoard?>(loaded: (b) => b, orElse: () => null);

void main() {
  tearDown(() async {
    for (final r in rigs) {
      await r.bloc.close();
    }
    rigs.clear();
  });

  group('model', () {
    test('AttendanceModel membaca data lengkap', () {
      final a = AttendanceModel.fromMap(
        att(outAt: '12:30', status: 'terlambat'),
      );

      expect(a.studentName, 'Budi');
      expect(a.className, 'X-A');
      expect(a.checkedInAt, '07:05');
      expect(a.checkedOutAt, '12:30');
      expect(a.isLate, isTrue);
    });

    test('AttendanceModel menolak tipe data yang salah', () {
      expect(
        () => AttendanceModel.fromMap({...att(), 'id': 'x'}),
        throwsA(isA<FormatException>()),
      );
      expect(
        () => AttendanceModel.fromMap({
          ...att(),
          'student': {'id': 1},
        }),
        throwsA(isA<FormatException>()),
      );
    });

    test('TeacherAttendanceModel: jam pulang boleh kosong', () {
      final t = TeacherAttendanceModel.fromMap(tch());

      expect(t.teacherName, 'Bu Ani');
      expect(t.checkedInAt, '06:50');
      expect(t.checkedOutAt, isNull);
    });

    test('AttendanceBoard menghitung ringkasan', () {
      final board = AttendanceBoard(
        date: '2026-11-14',
        students: [
          AttendanceModel.fromMap(att()),
          AttendanceModel.fromMap(att(
            id: 2,
            sid: 2,
            name: 'Siti',
            inAt: '07:40',
            outAt: '12:30',
            status: 'terlambat',
          )),
          AttendanceModel.fromMap(
              att(id: 3, sid: 3, name: 'Citra', outAt: '12:31')),
        ],
        teachers: [
          TeacherAttendanceModel.fromMap(tch()),
          TeacherAttendanceModel.fromMap(
            tch(id: 2, tid: 2, name: 'Pak Budi', outAt: '14:00'),
          ),
        ],
        notYet: const [],
      );

      expect(board.onTimeCount, 2);
      expect(board.lateCount, 1);
      expect(board.checkedOutCount, 2);
      expect(board.teachersOutCount, 1);
    });
  });

  group('pembantu tanggal', () {
    test('formatYmd: bulan dan hari diberi nol di depan', () {
      expect(formatYmd(DateTime(2026, 1, 5)), '2026-01-05');
      expect(formatYmd(DateTime(2026, 11, 14)), '2026-11-14');
    });

    test('formatDateLabel: nama hari dan bulan Indonesia', () {
      expect(
          formatDateLabel(DateTime(2026, 11, 14)), 'Sabtu, 14 November 2026');
      expect(
          formatDateLabel(DateTime(2026, 11, 16)), 'Senin, 16 November 2026');
      expect(
          formatDateLabel(DateTime(2026, 11, 22)), 'Minggu, 22 November 2026');
    });

    test('isSameDay mengabaikan jam', () {
      expect(isSameDay(DateTime(2026, 11, 14, 1), DateTime(2026, 11, 14, 23)),
          isTrue);
      expect(
          isSameDay(DateTime(2026, 11, 14), DateTime(2026, 11, 15)), isFalse);
    });
  });

  group('memuat data', () {
    test('berhasil: tiga permintaan, belum hadir dihitung dari murid aktif',
        () async {
      final t = Rig(server(
        attendances: [
          att(),
          att(
            id: 2,
            sid: 2,
            name: 'Siti',
            inAt: '07:40',
            outAt: '12:30',
            status: 'terlambat',
          ),
        ],
        teachers: [tch()],
        students: [
          stu(1, 'Budi'),
          stu(2, 'Siti'),
          stu(3, 'Citra'),
          stu(4, 'Dodi')
        ],
      ));

      final states = await collect(
        t.bloc,
        const AttendanceEvent.load('2026-11-14'),
        2,
      );

      expect(states[0], const AttendanceState.loading());

      final board = boardOf(states[1])!;
      expect(board.date, '2026-11-14');
      expect(board.students.map((a) => a.studentName), ['Budi', 'Siti']);
      expect(board.teachers.single.teacherName, 'Bu Ani');
      expect(board.notYet.map((s) => s.name), ['Citra', 'Dodi']);
      expect(board.onTimeCount, 1);
      expect(board.lateCount, 1);
      expect(board.checkedOutCount, 1);

      expect(t.calls.length, 3);
      final byPath = {for (final c in t.calls) c.url.path: c};
      expect(byPath['/api/attendances']!.url.queryParameters,
          {'date': '2026-11-14'});
      expect(
        byPath['/api/teacher-attendances']!.url.queryParameters,
        {'date': '2026-11-14'},
      );
      expect(byPath['/api/students']!.url.queryParameters, {'active': '1'});
      expect(t.calls.every((c) => c.headers['Authorization'] == 'Bearer 5|adm'),
          isTrue);
    });

    test('salah satu endpoint ditolak (403): failed dengan pesan server',
        () async {
      final ok = server();
      final t = Rig((req) async {
        if (req.url.path == '/api/teacher-attendances') {
          return reply(403, {
            'success': false,
            'code': 'FORBIDDEN',
            'message': 'Anda tidak punya akses',
          });
        }
        return ok(req);
      });

      final states = await collect(
        t.bloc,
        const AttendanceEvent.load('2026-11-14'),
        2,
      );

      expect(states[1], const AttendanceState.failed('Anda tidak punya akses'));
    });

    test('jaringan putus: failed dengan pesan jelas', () async {
      final t = Rig((req) async => throw http.ClientException('putus'));

      final states = await collect(
        t.bloc,
        const AttendanceEvent.load('2026-11-14'),
        2,
      );

      expect(states[1], const AttendanceState.failed(ApiHelper.networkError));
    });

    test('tanggal ditolak server (422): pesan dari server', () async {
      final ok = server();
      final t = Rig((req) async {
        if (req.url.path == '/api/attendances') {
          return reply(422, {
            'success': false,
            'code': 'VALIDATION',
            'message': 'Format tanggal harus YYYY-MM-DD',
          });
        }
        return ok(req);
      });

      final states = await collect(
        t.bloc,
        const AttendanceEvent.load('ngawur'),
        2,
      );

      expect(
        states[1],
        const AttendanceState.failed('Format tanggal harus YYYY-MM-DD'),
      );
    });

    test('jawaban server rusak: pesan umum', () async {
      final ok = server();
      final t = Rig((req) async {
        if (req.url.path == '/api/attendances') {
          return reply(200, {
            'success': true,
            'date': '2026-11-14',
            'data': [
              {'id': 1},
            ],
          });
        }
        return ok(req);
      });

      final states = await collect(
        t.bloc,
        const AttendanceEvent.load('2026-11-14'),
        2,
      );

      expect(states[1], const AttendanceState.failed(ApiHelper.badResponse));
    });

    test('jawaban lama diabaikan kalau tanggal sudah berganti', () async {
      final t = Rig((req) async {
        final date = req.url.queryParameters['date'];

        if (req.url.path == '/api/attendances') {
          // Tanggal pertama sengaja lambat
          if (date == '2026-11-13') {
            await Future<void>.delayed(const Duration(milliseconds: 150));
          }
          return reply(200, {
            'success': true,
            'date': date,
            'data': [att(name: date == '2026-11-13' ? 'Lama' : 'Baru')],
          });
        }
        if (req.url.path == '/api/teacher-attendances') {
          return reply(200, {'success': true, 'date': date, 'data': []});
        }
        return reply(200, {'success': true, 'data': []});
      });

      final states = <AttendanceState>[];
      t.bloc.stream.listen(states.add);

      t.bloc.add(const AttendanceEvent.load('2026-11-13'));
      t.bloc.add(const AttendanceEvent.load('2026-11-14'));
      await Future<void>.delayed(const Duration(milliseconds: 400));

      final names = states
          .map(boardOf)
          .whereType<AttendanceBoard>()
          .map((b) => b.students.first.studentName)
          .toList();

      expect(names, ['Baru']);
    });

    test('pindah tanggal: loading muncul lagi walau data sebelumnya ada',
        () async {
      final t = Rig(server(attendances: [att()], students: [stu(1, 'Budi')]));
      await collect(t.bloc, const AttendanceEvent.load('2026-11-14'), 2);

      final states = await collect(
        t.bloc,
        const AttendanceEvent.load('2026-11-15'),
        2,
      );

      expect(states[0], const AttendanceState.loading());
      expect(boardOf(states[1])!.date, '2026-11-15');
    });
  });

  group('pembaruan otomatis (silent)', () {
    test('tanpa loading, data diperbarui', () async {
      var round = 0;
      final t = Rig((req) async {
        final date = req.url.queryParameters['date'];

        if (req.url.path == '/api/attendances') {
          final list =
              round == 0 ? [att()] : [att(), att(id: 2, sid: 2, name: 'Siti')];
          return reply(200, {'success': true, 'date': date, 'data': list});
        }
        if (req.url.path == '/api/teacher-attendances') {
          return reply(200, {'success': true, 'date': date, 'data': []});
        }
        return reply(200, {'success': true, 'data': []});
      });

      await collect(t.bloc, const AttendanceEvent.load('2026-11-14'), 2);

      round = 1;
      final next = await collect(
        t.bloc,
        const AttendanceEvent.load('2026-11-14', silent: true),
        1,
      );

      // Satu-satunya state baru adalah data baru, tanpa loading di antaranya
      expect(boardOf(next.single)!.students.length, 2);
    });

    test('gagal: tampilan lama dipertahankan tanpa pesan error', () async {
      var down = false;
      final ok = server(attendances: [att()], students: [stu(1, 'Budi')]);
      final t = Rig((req) async {
        if (down) throw http.ClientException('putus');
        return ok(req);
      });

      await collect(t.bloc, const AttendanceEvent.load('2026-11-14'), 2);
      final before = t.bloc.state;

      down = true;
      t.bloc.add(const AttendanceEvent.load('2026-11-14', silent: true));
      await Future<void>.delayed(const Duration(milliseconds: 150));

      expect(t.bloc.state, before);
      expect(t.calls.length, 6); // 3 permintaan pertama + 3 percobaan silent
    });
  });
}
