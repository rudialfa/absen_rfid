import 'dart:convert';

import 'package:absensi/data/datasources/api_helper.dart';
import 'package:absensi/data/datasources/teacher_remote_datasource.dart';
import 'package:absensi/data/model/request/teacher/teacher_request_model.dart';
import 'package:absensi/data/model/response/account/password_response_model.dart';
import 'package:absensi/data/model/response/teacher/teacher_response_model.dart';
import 'package:absensi/presentation/bloc/teacher/teacher_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

import 'test_helpers.dart';

const passwordUji = 'PW1234567890';

Map<String, dynamic> teacherMap({
  int id = 1,
  int userId = 10,
  String name = 'Bu Ani',
  String email = 'ani@contoh.test',
  String uid = 'AABBCCDD',
  bool active = true,
  bool hasToken = true,
  List<Map<String, dynamic>> classes = const [
    {'id': 5, 'name': 'X-A'},
  ],
}) =>
    {
      'id': id,
      'user_id': userId,
      'name': name,
      'email': email,
      'rfid_uid': uid,
      'is_active': active,
      'has_token': hasToken,
      'classes': classes,
    };

final rigs = <Rig>[];

class Rig {
  Rig(Future<http.Response> Function(http.Request) handler) {
    final client = MockClient((req) async {
      calls.add(req);
      return handler(req);
    });
    bloc = TeacherBloc(
      TeacherRemoteDatasource(
        api: ApiHelper(local: AdminLocal(), client: client),
      ),
    );
    rigs.add(this);
  }

  final calls = <http.Request>[];
  late final TeacherBloc bloc;
}

void main() {
  tearDown(() async {
    for (final r in rigs) {
      await r.bloc.close();
    }
    rigs.clear();
  });

  group('model', () {
    test('TeacherModel membaca data lengkap beserta kelas', () {
      final t = TeacherModel.fromMap(teacherMap());

      expect(t.name, 'Bu Ani');
      expect(t.userId, 10);
      expect(t.rfidUid, 'AABBCCDD');
      expect(t.isActive, isTrue);
      expect(t.hasToken, isTrue);
      expect(t.classes, const [TeacherClassModel(id: 5, name: 'X-A')]);
    });

    test('TeacherModel menolak tipe data yang salah', () {
      expect(
        () => TeacherModel.fromMap({...teacherMap(), 'id': 'x'}),
        throwsA(isA<FormatException>()),
      );
    });

    test('permintaan tambah guru dirapikan sebelum dikirim', () {
      final json = jsonDecode(
        TeacherCreateRequestModel(
          name: '  Bu Ani ',
          email: ' ANI@Contoh.Test ',
          rfidUid: 'aabbccdd',
          classIds: const [5, 6],
        ).toJson(),
      );

      expect(json, {
        'name': 'Bu Ani',
        'email': 'ani@contoh.test',
        'rfid_uid': 'AABBCCDD',
        'class_ids': [5, 6],
      });
    });

    test('permintaan ubah guru hanya mengirim yang diisi', () {
      expect(
        jsonDecode(TeacherUpdateRequestModel(isActive: false).toJson()),
        {'is_active': false},
      );
      expect(
        jsonDecode(TeacherUpdateRequestModel(name: ' Baru ', classIds: const [])
            .toJson()),
        {'name': 'Baru', 'class_ids': []},
      );
    });

    test('jawaban reset password tanpa password dianggap rusak', () {
      expect(
        () => PasswordResponseModel.fromJson(jsonEncode({'success': true})),
        throwsA(isA<FormatException>()),
      );
    });
  });

  group('daftar guru', () {
    test('berhasil: memakai token admin', () async {
      final t = Rig((req) async => reply(200, {
            'success': true,
            'data': [teacherMap(), teacherMap(id: 2, name: 'Pak Budi')],
          }));

      final states = await collect(t.bloc, const TeacherEvent.getList(), 2);

      expect(states[0], const TeacherState.listLoading());

      final items = states[1].maybeWhen<List<TeacherModel>>(
        listLoaded: (i) => i,
        orElse: () => const [],
      );
      expect(items.map((x) => x.name), ['Bu Ani', 'Pak Budi']);

      final req = t.calls.single;
      expect(req.method, 'GET');
      expect(req.url.path, '/api/teachers');
      expect(req.headers['Authorization'], 'Bearer 5|adm');
    });

    test('bukan admin (403): pesan dari server', () async {
      final t = Rig((req) async => reply(403, {
            'success': false,
            'code': 'FORBIDDEN',
            'message': 'Anda tidak punya akses',
          }));

      final states = await collect(t.bloc, const TeacherEvent.getList(), 2);

      expect(
          states[1], const TeacherState.listFailed('Anda tidak punya akses'));
    });

    test('jaringan putus: pesan jelas', () async {
      final t = Rig((req) async => throw http.ClientException('putus'));

      final states = await collect(t.bloc, const TeacherEvent.getList(), 2);

      expect(states[1], const TeacherState.listFailed(ApiHelper.networkError));
    });
  });

  group('tambah guru', () {
    final request = TeacherCreateRequestModel(
      name: 'Bu Ani',
      email: 'ani@contoh.test',
      rfidUid: 'AABBCCDD',
      classIds: const [5],
    );

    test('berhasil: saving lalu passwordIssued, password hanya di state itu',
        () async {
      final t = Rig((req) async => reply(201, {
            'success': true,
            'data': teacherMap(),
            'password': passwordUji,
          }));

      final states = await collect(t.bloc, TeacherEvent.create(request), 2);

      expect(states[0], const TeacherState.saving());
      expect(
        states[1],
        const TeacherState.passwordIssued('ani@contoh.test', passwordUji, true),
      );

      final req = t.calls.single;
      expect(req.method, 'POST');
      expect(req.url.path, '/api/teachers');
      expect(jsonDecode(req.body)['rfid_uid'], 'AABBCCDD');
    });

    test('kartu lama tanpa token: penanda hasToken false ikut', () async {
      final t = Rig((req) async => reply(201, {
            'success': true,
            'data': teacherMap(hasToken: false),
            'password': passwordUji,
          }));

      final states = await collect(t.bloc, TeacherEvent.create(request), 2);

      expect(
        states[1],
        const TeacherState.passwordIssued(
          'ani@contoh.test',
          passwordUji,
          true,
          hasToken: false,
        ),
      );
    });

    test('jawaban tanpa password dianggap rusak', () async {
      final t = Rig((req) async => reply(201, {
            'success': true,
            'data': teacherMap(),
          }));

      final states = await collect(t.bloc, TeacherEvent.create(request), 2);

      expect(states[1], const TeacherState.saveFailed(ApiHelper.badResponse));
    });

    test('email sudah dipakai (422): pesan dari server', () async {
      final t = Rig((req) async => reply(422, {
            'success': false,
            'code': 'EMAIL_TAKEN',
            'message': 'Email sudah dipakai',
          }));

      final states = await collect(t.bloc, TeacherEvent.create(request), 2);

      expect(states[1], const TeacherState.saveFailed('Email sudah dipakai'));
    });

    test('dobel tekan: hanya satu permintaan terkirim', () async {
      final t = Rig((req) async {
        await Future<void>.delayed(const Duration(milliseconds: 80));
        return reply(201, {
          'success': true,
          'data': teacherMap(),
          'password': passwordUji,
        });
      });

      final event = TeacherEvent.create(request);
      t.bloc.add(event);
      t.bloc.add(event);

      await Future<void>.delayed(const Duration(milliseconds: 300));

      expect(t.calls.where((c) => c.method == 'POST').length, 1);
    });
  });

  group('ubah guru', () {
    test('berhasil: PUT hanya dengan data yang diisi', () async {
      final t = Rig((req) async => reply(200, {
            'success': true,
            'data': teacherMap(id: 3, name: 'Baru'),
          }));

      final states = await collect(
        t.bloc,
        TeacherEvent.update(
          3,
          TeacherUpdateRequestModel(
              name: 'Baru', isActive: false, classIds: const [5, 6]),
        ),
        2,
      );

      expect(states[1], const TeacherState.saved('Data guru diperbarui'));

      final req = t.calls.single;
      expect(req.method, 'PUT');
      expect(req.url.path, '/api/teachers/3');
      expect(jsonDecode(req.body), {
        'name': 'Baru',
        'is_active': false,
        'class_ids': [5, 6],
      });
    });
  });

  group('ganti kartu guru', () {
    test('berhasil: POST ke replace-card, kartu bertoken', () async {
      final t = Rig((req) async => reply(200, {
            'success': true,
            'data': teacherMap(id: 3, uid: 'EEFF0011'),
          }));

      final states =
          await collect(t.bloc, const TeacherEvent.replaceCard(3), 2);

      expect(states[1], const TeacherState.saved('Kartu guru diganti'));

      final req = t.calls.single;
      expect(req.method, 'POST');
      expect(req.url.path, '/api/teachers/3/replace-card');
    });

    test('kartu pengganti tanpa token: pesan peringatan', () async {
      final t = Rig((req) async => reply(200, {
            'success': true,
            'data': teacherMap(id: 3, hasToken: false),
          }));

      final states =
          await collect(t.bloc, const TeacherEvent.replaceCard(3), 2);

      final message =
          states[1].maybeWhen<String>(saved: (m) => m, orElse: () => '');
      expect(message, contains('belum bertoken'));
    });
  });

  group('reset password guru', () {
    test('berhasil: passwordIssued untuk akun yang sudah ada', () async {
      final t = Rig((req) async => reply(200, {
            'success': true,
            'password': passwordUji,
          }));

      final states = await collect(
        t.bloc,
        const TeacherEvent.resetPassword(10, 'ani@contoh.test'),
        2,
      );

      expect(
        states[1],
        const TeacherState.passwordIssued(
            'ani@contoh.test', passwordUji, false),
      );

      final req = t.calls.single;
      expect(req.method, 'POST');
      expect(req.url.path, '/api/users/10/reset-password');
    });

    test('sesi berakhir (401)', () async {
      final t = Rig((req) async => reply(401, {'message': 'Unauthenticated.'}));

      final states = await collect(
        t.bloc,
        const TeacherEvent.resetPassword(10, 'ani@contoh.test'),
        2,
      );

      expect(
          states[1], const TeacherState.saveFailed(ApiHelper.sessionExpired));
    });
  });
}
