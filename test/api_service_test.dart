import 'dart:convert';

import 'package:campus_hub/api_service.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

void main() {
  test('login gets the authenticated student profile', () async {
    final requests = <http.Request>[];
    final client = MockClient((request) async {
      requests.add(request);
      if (request.url.path.endsWith('/api/auth/login/')) {
        return http.Response(
          jsonEncode({'access': 'access-token', 'refresh': 'refresh-token'}),
          200,
        );
      }
      if (request.url.path.endsWith('/api/auth/me/')) {
        return http.Response.bytes(
          utf8.encode(
            jsonEncode({
              'student_code': 'STU24001',
              'first_name': 'Оюутан',
              'last_name': 'Бат',
              'department': 'Програм хангамж',
            }),
          ),
          200,
          headers: {'content-type': 'application/json; charset=utf-8'},
        );
      }
      return http.Response('Not found', 404);
    });
    final service = ApiService(client: client);

    final profile = await service.login(
      studentCode: 'STU24001',
      password: 'SafeCampus!2401',
    );

    expect(profile['student_code'], 'STU24001');
    expect(jsonDecode(requests.first.body)['username'], 'STU24001');
    expect(requests.last.headers['authorization'], 'Bearer access-token');
  });

  test('registration sends student profile fields to Campus API', () async {
    late http.Request request;
    final client = MockClient((incoming) async {
      request = incoming;
      return http.Response(jsonEncode({'id': 1}), 201);
    });
    final service = ApiService(client: client);

    await service.registerStudent(
      lastName: 'Бат',
      firstName: 'Оюутан',
      studentCode: 'STU24001',
      phoneNumber: '99112233',
      email: 'student@example.com',
      password: 'SafeCampus!2401',
      course: '2-р курс',
      department: 'Програм хангамж',
    );

    final body = jsonDecode(request.body) as Map<String, dynamic>;
    expect(request.url.path, endsWith('/api/auth/register/'));
    expect(body['student_code'], 'STU24001');
    expect(body['phone_number'], '99112233');
    expect(body['course'], '2-р курс');
    expect(body['department'], 'Програм хангамж');
  });

  test('tuition request uses the authenticated endpoint and parses balances',
      () async {
    final requests = <http.Request>[];
    final client = MockClient((incoming) async {
      requests.add(incoming);
      if (incoming.url.path.endsWith('/api/auth/login/')) {
        return http.Response(
          jsonEncode({'access': 'access-token', 'refresh': 'refresh-token'}),
          200,
        );
      }
      if (incoming.url.path.endsWith('/api/auth/me/')) {
        return http.Response.bytes(
          utf8.encode(
            jsonEncode({
              'student_code': 'STU24001',
              'first_name': 'Оюутан',
              'last_name': 'Бат',
            }),
          ),
          200,
          headers: {'content-type': 'application/json; charset=utf-8'},
        );
      }
      return http.Response.bytes(
        utf8.encode(
          jsonEncode([
            {
              'academic_year': '2026-2027',
              'semester_label': '1-р улирал',
              'total_amount': '2500000.00',
              'paid_amount': '1000000.00',
              'remaining_amount': '1500000.00',
              'due_date': '2026-09-01',
            }
          ]),
        ),
        200,
        headers: {'content-type': 'application/json; charset=utf-8'},
      );
    });
    final service = ApiService(client: client);

    await service.login(
      studentCode: 'STU24001',
      password: 'SafeCampus!2401',
    );
    final balances = await service.fetchMyTuitionBalances();

    expect(requests.last.url.path, endsWith('/api/auth/payments/me/'));
    expect(requests.last.headers['authorization'], 'Bearer access-token');
    expect(balances.single['remaining_amount'], '1500000.00');
  });

  test('school info request returns the official source', () async {
    late http.Request request;
    final service = ApiService(
      client: MockClient((incoming) async {
        request = incoming;
        return http.Response(
          jsonEncode({
            'answer': 'Сургалтын төлбөр хөтөлбөр бүрээр өөр байна.',
            'source_url': 'https://mandakh.edu.mn/usuult-hariult',
            'source_title': 'Албан ёсны асуулт, хариулт',
          }),
          200,
          headers: {'content-type': 'application/json; charset=utf-8'},
        );
      }),
    );

    final result = await service.fetchSchoolInfo('Сургалтын төлбөр хэд вэ?');

    expect(request.url.path, endsWith('/api/auth/school-info/'));
    expect(request.url.queryParameters['q'], 'Сургалтын төлбөр хэд вэ?');
    expect(result['answer'], contains('хөтөлбөр бүрээр'));
    expect(result['source_url'], startsWith('https://mandakh.edu.mn/'));
  });

  test('HTML server errors do not leak into API error messages', () async {
    final service = ApiService(
      client: MockClient(
        (_) async => http.Response(
          '<!doctype html><html><h1>Server Error (500)</h1></html>',
          500,
          headers: {'content-type': 'text/html; charset=utf-8'},
        ),
      ),
    );

    await expectLater(
      service.fetchMyTuitionBalances(),
      throwsA(
        isA<ApiException>()
            .having((error) => error.message, 'message', contains('(500)'))
            .having(
                (error) => error.message, 'message', isNot(contains('<html>'))),
      ),
    );
  });
}
