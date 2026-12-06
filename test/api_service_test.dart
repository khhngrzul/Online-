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
}
