import 'dart:convert';

import 'package:absensi/data/datasources/api_helper.dart';
import 'package:absensi/data/datasources/school_remote_datasource.dart';
import 'package:absensi/data/model/request/school/school_request_model.dart';
import 'package:absensi/data/model/response/school/school_response_model.dart';
import 'package:absensi/presentation/bloc/school/school_bloc.dart';
import 'package:absensi/presentation/bloc/school_admin/school_admin_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

import 'test_helpers.dart';

const passwordUji = 'PW1234567890';
const created = '2026-11-26T10:00:00+07:00';

Map<String, dynamic> schoolMap({
  int id = 1,
  String name = 'Sekolah Utama',
  bool active = true,
  bool hasKey = true,
}) =>
    {
      'id': id,
      'name': name,
      'is_active': active,
      'students': 30,
      'teachers': 4,
      'devices': 2,
      'admins': 1,
      'has_card_key': hasKey,
      'created_at': created,
    };

SchoolModel school({
  int id = 1,
  String name = 'Sekolah Utama',
  bool active = true,
  bool hasKey = true,
}) =>
    SchoolModel(
      id: id,
      name: name,
      isActive: active,
      students: 30,
      teachers: 4,
      devices: 2,
      admins: 1,
      hasCardKey: hasKey,
      createdAt: created,
    );

final rigs = <Rig>[];

class Rig {
  Rig(Future<http.Response> Function(http.Request) handler) {
    final client = MockClient((req) async {
      calls.add(req);
      return handler(req);
    });
    final datasource = SchoolRemoteDatasource(
      api: ApiHelper(local: AdminLocal(), client: client),
    );
    bloc = SchoolBloc(datasource);
    adminBloc = SchoolAdminBloc(datasource);
    rigs.add(this);
  }

  final calls = <http.Request>[];
  late final SchoolBloc bloc;
  late final SchoolAdminBloc adminBloc;
}

void main() {
  tearDown(() async {
    for (final r in rigs) {
      await r.bloc.close();
      await r.adminBloc.close();
    }
    rigs.clear();
  });

  group('model', () {
    test('SchoolModel membaca data lengkap', () {
      final s = SchoolModel.fromMap(schoolMap());

      expect(s, school());
      expect(s.hasCardKey, isTrue);
    });

    test('SchoolModel menolak tipe data yang salah', () {
      expect(
        () => SchoolModel.fromMap({...schoolMap(), 'id': 'x'}),
        throwsA(isA<FormatException>()),
      );
    });

    test('aturan kunci kartu sama dengan server, kunci tidak dicetak', () {
      expect(CardKeyRequestModel.problem('0a1b2c3d4e5f'), isNull);
      expect(CardKeyRequestModel.problem('FFFFFFFFFFFF'), isNotNull);
      expect(CardKeyRequestModel.problem('000000000000'), isNotNull);
      expect(CardKeyRequestModel.problem('12AB'), isNotNull);
      expect(CardKeyRequestModel.problem('ZZZZZZZZZZZZ'), isNotNull);

      final r = CardKeyRequestModel(cardKey: ' 0a1b2c3d4e5f ');
      expect(jsonDecode(r.toJson()), {'card_key': '0A1B2C3D4E5F'});
      expect(r.toString(), isNot(contains('0a1b')));
    });

    test(
        'jawaban sekolah baru memuat admin pertama, tanpa password dianggap rusak',
        () {
      final ok = SchoolCreatedResponseModel.fromJson(jsonEncode({
        'success': true,
        'data': schoolMap(id: 9, name: 'Uji'),
        'admin': {
          'id': 20,
          'name': 'Admin Uji',
          'email': 'admin@uji.test',
          'password': passwordUji,
        },
      }));

      expect(ok.school.name, 'Uji');
      expect(ok.adminEmail, 'admin@uji.test');
      expect(ok.adminPassword, passwordUji);

      expect(
        () => SchoolCreatedResponseModel.fromJson(jsonEncode({
          'success': true,
          'data': schoolMap(),
          'admin': {'id': 20, 'name': 'A', 'email': 'a@uji.test'},
        })),
        throwsA(isA<FormatException>()),
      );
    });

    test('permintaan dirapikan sebelum dikirim', () {
      expect(
        jsonDecode(SchoolCreateRequestModel(
          name: ' Sekolah Baru ',
          adminName: ' Admin ',
          adminEmail: ' ADMIN@Baru.Test ',
        ).toJson()),
        {
          'name': 'Sekolah Baru',
          'admin_name': 'Admin',
          'admin_email': 'admin@baru.test',
        },
      );
      expect(
        jsonDecode(SchoolUpdateRequestModel(isActive: false).toJson()),
        {'is_active': false},
      );
    });
  });

  group('daftar sekolah', () {
    test('berhasil: GET /api/super/schools dengan token', () async {
      final t = Rig((req) async => reply(200, {
            'success': true,
            'data': [
              schoolMap(),
              schoolMap(id: 2, name: 'Sekolah B', hasKey: false)
            ],
          }));

      final states = await collect(t.bloc, const SchoolEvent.getList(), 2);

      expect(states[0], const SchoolState.listLoading());
      expect(
        states[1],
        SchoolState.listLoaded(
            [school(), school(id: 2, name: 'Sekolah B', hasKey: false)]),
      );

      final req = t.calls.single;
      expect(req.method, 'GET');
      expect(req.url.path, '/api/super/schools');
      expect(req.headers['Authorization'], 'Bearer 5|adm');
    });

    test('bukan super admin (403): pesan dari server', () async {
      final t = Rig((req) async => reply(403, {
            'success': false,
            'code': 'FORBIDDEN',
            'message': 'Anda tidak punya akses',
          }));

      final states = await collect(t.bloc, const SchoolEvent.getList(), 2);

      expect(states[1], const SchoolState.listFailed('Anda tidak punya akses'));
    });
  });

  group('tambah sekolah', () {
    final request = SchoolCreateRequestModel(
      name: 'Uji',
      adminName: 'Admin Uji',
      adminEmail: 'admin@uji.test',
    );

    test('berhasil: saving lalu created dengan password admin', () async {
      final t = Rig((req) async => reply(201, {
            'success': true,
            'data': schoolMap(id: 9, name: 'Uji'),
            'admin': {
              'id': 20,
              'name': 'Admin Uji',
              'email': 'admin@uji.test',
              'password': passwordUji,
            },
          }));

      final states = await collect(t.bloc, SchoolEvent.create(request), 2);

      expect(states[0], const SchoolState.saving());
      expect(
        states[1],
        SchoolState.created(
            school(id: 9, name: 'Uji'), 'admin@uji.test', passwordUji),
      );

      final req = t.calls.single;
      expect(req.method, 'POST');
      expect(req.url.path, '/api/super/schools');
    });

    test('nama sudah dipakai (422): pesan dari server', () async {
      final t = Rig((req) async => reply(422, {
            'success': false,
            'code': 'SCHOOL_EXISTS',
            'message': 'Nama sekolah sudah dipakai',
          }));

      final states = await collect(t.bloc, SchoolEvent.create(request), 2);

      expect(states[1],
          const SchoolState.saveFailed('Nama sekolah sudah dipakai'));
    });

    test('dobel tekan: hanya satu permintaan terkirim', () async {
      final t = Rig((req) async {
        await Future<void>.delayed(const Duration(milliseconds: 80));
        return reply(201, {
          'success': true,
          'data': schoolMap(id: 9, name: 'Uji'),
          'admin': {
            'id': 20,
            'name': 'Admin Uji',
            'email': 'admin@uji.test',
            'password': passwordUji,
          },
        });
      });

      final event = SchoolEvent.create(request);
      t.bloc.add(event);
      t.bloc.add(event);

      await Future<void>.delayed(const Duration(milliseconds: 300));

      expect(t.calls.where((c) => c.method == 'POST').length, 1);
    });
  });

  group('ubah sekolah dan kunci kartu', () {
    test('nonaktifkan: PUT dengan is_active false, data terbaru ikut',
        () async {
      final t = Rig((req) async => reply(200, {
            'success': true,
            'data': schoolMap(id: 3, name: 'Sekolah C', active: false),
          }));

      final states = await collect(
        t.bloc,
        SchoolEvent.update(3, SchoolUpdateRequestModel(isActive: false)),
        2,
      );

      expect(
        states[1],
        SchoolState.saved('Sekolah diperbarui',
            school(id: 3, name: 'Sekolah C', active: false)),
      );

      final req = t.calls.single;
      expect(req.method, 'PUT');
      expect(req.url.path, '/api/super/schools/3');
      expect(jsonDecode(req.body), {'is_active': false});
    });

    test('putar kunci: POST rotate, pesan mengingatkan daftar ulang kartu',
        () async {
      final t = Rig((req) async => reply(200, {
            'success': true,
            'data': schoolMap(id: 3),
          }));

      final states = await collect(t.bloc, const SchoolEvent.rotateKey(3), 2);

      final message =
          states[1].maybeWhen<String>(saved: (m, _) => m, orElse: () => '');
      expect(message, contains('didaftarkan ulang'));

      final req = t.calls.single;
      expect(req.method, 'POST');
      expect(req.url.path, '/api/super/schools/3/card-key/rotate');
    });

    test('isi kunci manual: PUT dengan kunci huruf besar', () async {
      final t = Rig((req) async => reply(200, {
            'success': true,
            'data': schoolMap(id: 3),
          }));

      final states = await collect(
        t.bloc,
        SchoolEvent.setKey(3, CardKeyRequestModel(cardKey: '0a1b2c3d4e5f')),
        2,
      );

      expect(
          states[1], SchoolState.saved('Kunci kartu disimpan', school(id: 3)));

      final req = t.calls.single;
      expect(req.method, 'PUT');
      expect(req.url.path, '/api/super/schools/3/card-key');
      expect(jsonDecode(req.body), {'card_key': '0A1B2C3D4E5F'});
    });
  });

  group('admin sekolah', () {
    test('daftar: GET admin sekolah itu', () async {
      final t = Rig((req) async => reply(200, {
            'success': true,
            'data': [
              {'id': 7, 'name': 'Admin Satu', 'email': 'satu@x.test'},
            ],
          }));

      final states =
          await collect(t.adminBloc, const SchoolAdminEvent.getList(3), 2);

      expect(states[0], const SchoolAdminState.listLoading());
      expect(
        states[1],
        const SchoolAdminState.listLoaded([
          SchoolAdminModel(id: 7, name: 'Admin Satu', email: 'satu@x.test'),
        ]),
      );
      expect(t.calls.single.url.path, '/api/super/schools/3/admins');
    });

    test('daftar gagal (404): pesan umum', () async {
      final t = Rig((req) async => reply(404, {'message': 'No query results'}));

      final states =
          await collect(t.adminBloc, const SchoolAdminEvent.getList(99), 2);

      expect(states[1], const SchoolAdminState.listFailed(ApiHelper.notFound));
    });

    test('tambah admin: passwordIssued untuk akun baru', () async {
      final t = Rig((req) async => reply(201, {
            'success': true,
            'data': {
              'id': 8,
              'name': 'Admin Dua',
              'email': 'dua@x.test',
              'password': passwordUji,
            },
          }));

      final states = await collect(
        t.adminBloc,
        SchoolAdminEvent.create(
          3,
          SchoolAdminRequestModel(name: 'Admin Dua', email: 'DUA@x.test'),
        ),
        2,
      );

      expect(states[0], const SchoolAdminState.saving());
      expect(
        states[1],
        const SchoolAdminState.passwordIssued('dua@x.test', passwordUji, true),
      );

      final req = t.calls.single;
      expect(req.method, 'POST');
      expect(req.url.path, '/api/super/schools/3/admins');
      expect(jsonDecode(req.body)['email'], 'dua@x.test');
    });

    test('email admin sudah dipakai (422): pesan dari server', () async {
      final t = Rig((req) async => reply(422, {
            'success': false,
            'code': 'EMAIL_TAKEN',
            'message': 'Email sudah dipakai',
          }));

      final states = await collect(
        t.adminBloc,
        SchoolAdminEvent.create(
          3,
          SchoolAdminRequestModel(name: 'Admin Dua', email: 'dua@x.test'),
        ),
        2,
      );

      expect(
          states[1], const SchoolAdminState.saveFailed('Email sudah dipakai'));
    });

    test('reset password admin: passwordIssued untuk akun yang sudah ada',
        () async {
      final t = Rig((req) async => reply(200, {
            'success': true,
            'password': passwordUji,
          }));

      final states = await collect(
        t.adminBloc,
        const SchoolAdminEvent.resetPassword(7, 'satu@x.test'),
        2,
      );

      expect(
        states[1],
        const SchoolAdminState.passwordIssued(
            'satu@x.test', passwordUji, false),
      );

      final req = t.calls.single;
      expect(req.method, 'POST');
      expect(req.url.path, '/api/super/admins/7/reset-password');
    });
  });
}
