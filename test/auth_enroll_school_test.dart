import 'dart:convert';

import 'package:absensi/data/datasources/api_helper.dart';
import 'package:absensi/data/datasources/enroll_remote_datasource.dart';
import 'package:absensi/data/model/response/auth/auth_response_model.dart';
import 'package:absensi/data/model/response/enroll/enroll_response_model.dart';
import 'package:absensi/presentation/bloc/enroll/enroll_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

import 'test_helpers.dart';

Map<String, dynamic> statusReply({
  required bool otherSchool,
  String? ownerName,
  String? ownerType,
}) =>
    {
      'success': true,
      'active': false,
      'expires_in': 0,
      'captured': {
        'uid': 'AABBCCDD',
        'registered': true,
        'owner_type': ownerType,
        'student': ownerName,
        'other_school': otherSchool,
      },
      'card_token': null,
    };

Future<EnrollBloc> rigEnroll(Map<String, dynamic> body) async {
  final client = MockClient((http.Request req) async => reply(200, body));

  return EnrollBloc(
    EnrollRemoteDatasource(
      api: ApiHelper(local: AdminLocal(), client: client),
    ),
  );
}

void main() {
  group('data akun dengan sekolah', () {
    test('AuthUserModel membaca sekolah', () {
      final u = AuthUserModel.fromMap({
        'id': 1,
        'name': 'Admin',
        'email': 'admin@contoh.test',
        'role': 'admin',
        'school_id': 2,
        'school': 'Sekolah B',
      });

      expect(u.schoolId, 2);
      expect(u.schoolName, 'Sekolah B');
      expect(u.isAdmin, isTrue);
      expect(u.isSuperAdmin, isFalse);
    });

    test('data tersimpan lama tanpa sekolah tetap terbaca', () {
      final u = AuthUserModel.fromMap({
        'id': 1,
        'name': 'Admin',
        'email': 'admin@contoh.test',
        'role': 'admin',
      });

      expect(u.schoolId, isNull);
      expect(u.schoolName, isNull);
    });

    test('simpan lalu baca ulang menghasilkan data yang sama', () {
      final original = AuthResponseModel.fromJson(jsonEncode({
        'success': true,
        'token': '7|abc',
        'user': {
          'id': 3,
          'name': 'Pengelola',
          'email': 'super@contoh.test',
          'role': 'super_admin',
          'school_id': null,
          'school': null,
        },
      }));

      final restored = AuthResponseModel.fromJson(original.toJson());

      expect(restored.user, original.user);
      expect(restored.user.isSuperAdmin, isTrue);
    });

    test('label peran super_admin dikenali', () {
      const u = AuthUserModel(
        id: 1,
        name: 'P',
        email: 'p@contoh.test',
        role: 'super_admin',
      );

      expect(u.roleLabel, 'Pengelola sistem');
      expect(u.isAdmin, isFalse);
    });
  });

  group('kartu milik sekolah lain di layar scan', () {
    test('EnrollCapturedModel membaca penanda other_school', () {
      final c = EnrollCapturedModel.fromMap({
        'uid': 'AABBCCDD',
        'registered': true,
        'owner_type': null,
        'student': null,
        'other_school': true,
      });

      expect(c.otherSchool, isTrue);
      expect(c.ownerName, isNull);
    });

    test('tanpa penanda: dianggap bukan milik sekolah lain', () {
      final c = EnrollCapturedModel.fromMap({
        'uid': 'AABBCCDD',
        'registered': true,
        'owner_type': 'student',
        'student': 'Budi',
      });

      expect(c.otherSchool, isFalse);
    });

    test(
        'EnrollBloc: kartu sekolah lain menjadi alreadyUsed dengan otherSchool',
        () async {
      final bloc = await rigEnroll(statusReply(otherSchool: true));
      addTearDown(bloc.close);

      final states = await collect(bloc, const EnrollEvent.poll(), 1);

      expect(
        states.single,
        const EnrollState.alreadyUsed(uid: 'AABBCCDD', otherSchool: true),
      );
    });

    test(
        'EnrollBloc: kartu milik sekolah sendiri tetap menampilkan nama pemilik',
        () async {
      final bloc = await rigEnroll(
        statusReply(
            otherSchool: false, ownerName: 'Budi', ownerType: 'student'),
      );
      addTearDown(bloc.close);

      final states = await collect(bloc, const EnrollEvent.poll(), 1);

      expect(
        states.single,
        const EnrollState.alreadyUsed(
          uid: 'AABBCCDD',
          ownerName: 'Budi',
          ownerType: 'student',
        ),
      );
    });
  });
}
