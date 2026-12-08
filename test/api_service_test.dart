import 'dart:convert';
import 'dart:typed_data';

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

<<<<<<< HEAD
  test('tuition request uses the authenticated endpoint and parses balances',
      () async {
    final requests = <http.Request>[];
    final client = MockClient((incoming) async {
      requests.add(incoming);
      if (incoming.url.path.endsWith('/api/auth/login/')) {
=======
  test('creating a post sends it to the API with the login token', () async {
    final requests = <http.Request>[];
    final client = MockClient((request) async {
      requests.add(request);
      if (request.url.path.endsWith('/api/auth/login/')) {
>>>>>>> origin/gantig-campus-hub
        return http.Response(
          jsonEncode({'access': 'access-token', 'refresh': 'refresh-token'}),
          200,
        );
      }
<<<<<<< HEAD
      if (incoming.url.path.endsWith('/api/auth/me/')) {
=======
      if (request.url.path.endsWith('/api/auth/me/')) {
>>>>>>> origin/gantig-campus-hub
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
<<<<<<< HEAD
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

=======
      if (request.url.path.endsWith('/api/posts/')) {
        return http.Response.bytes(
          utf8.encode(
            jsonEncode({
              'id': 7,
              'text': 'Хамт бэлдье',
              'category': 'Шалгалт',
            }),
          ),
          201,
          headers: {'content-type': 'application/json; charset=utf-8'},
        );
      }
      return http.Response('Not found', 404);
    });
    final service = ApiService(client: client);
>>>>>>> origin/gantig-campus-hub
    await service.login(
      studentCode: 'STU24001',
      password: 'SafeCampus!2401',
    );
<<<<<<< HEAD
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
=======

    final post = await service.createPost(
      text: 'Хамт бэлдье',
      category: 'Шалгалт',
    );

    final request = requests.last;
    expect(post['id'], 7);
    expect(request.url.path, endsWith('/api/posts/'));
    expect(request.headers['authorization'], 'Bearer access-token');
    expect(request.headers['content-type'], startsWith('multipart/form-data'));
    expect(request.body, contains('Хамт бэлдье'));
    expect(request.body, contains('Шалгалт'));
  });

  test('chat messages are sent and fetched with authentication', () async {
    final requests = <http.Request>[];
    final client = MockClient((request) async {
      requests.add(request);
      if (request.url.path.endsWith('/api/auth/login/')) {
        return http.Response(
          jsonEncode({'access': 'access-token', 'refresh': 'refresh-token'}),
          200,
        );
      }
      if (request.method == 'GET' &&
          request.url.path.endsWith('/api/auth/me/')) {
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
      if (request.method == 'POST' &&
          request.url.path.endsWith('/api/messages/')) {
        return http.Response.bytes(
          utf8.encode(
            jsonEncode({
              'id': 1,
              'sender_code': 'STU24001',
              'recipient_code': 'STU24002',
              'text': 'Сайн уу',
            }),
          ),
          201,
          headers: {'content-type': 'application/json; charset=utf-8'},
        );
      }
      if (request.url.path.endsWith('/api/messages/conversations/')) {
        return http.Response.bytes(
          utf8.encode(
            jsonEncode([
              {
                'student_code': 'STU24002',
                'name': 'Нөгөө Оюутан',
                'last_message': 'Сайн уу',
              },
            ]),
          ),
          200,
          headers: {'content-type': 'application/json; charset=utf-8'},
        );
      }
      if (request.url.path.endsWith('/api/messages/')) {
        return http.Response.bytes(utf8.encode('[]'), 200);
      }
      return http.Response('Not found', 404);
    });
    final service = ApiService(client: client);
    await service.login(
      studentCode: 'STU24001',
      password: 'SafeCampus!2401',
    );

    final sent = await service.sendMessage(
      recipientCode: 'STU24002',
      text: 'Сайн уу',
    );
    final conversations = await service.fetchConversations();
    final messages = await service.fetchMessages('STU24002');

    expect(sent['id'], 1);
    expect(conversations.single['student_code'], 'STU24002');
    expect(messages, isEmpty);
    final messageRequest = requests.firstWhere(
      (request) =>
          request.method == 'POST' &&
          request.url.path.endsWith('/api/messages/'),
    );
    expect(messageRequest.headers['authorization'], 'Bearer access-token');
    expect(
      jsonDecode(messageRequest.body)['recipient_code'],
      'STU24002',
    );
    expect(
      requests.last.url.queryParameters['with'],
      'STU24002',
    );
  });

  test('profile image uploads use the authenticated multipart endpoint',
      () async {
    final requests = <http.Request>[];
    final client = MockClient((request) async {
      requests.add(request);
      if (request.url.path.endsWith('/api/auth/login/')) {
        return http.Response(
          jsonEncode({'access': 'access-token', 'refresh': 'refresh-token'}),
          200,
        );
      }
      if (request.method == 'GET' &&
          request.url.path.endsWith('/api/auth/me/')) {
        return http.Response(
          jsonEncode({'student_code': 'STU24001'}),
          200,
        );
      }
      if (request.method == 'PATCH' &&
          request.url.path.endsWith('/api/auth/me/')) {
        return http.Response(
          jsonEncode({
            'student_code': 'STU24001',
            'image': 'http://127.0.0.1:8000/media/profiles/profile.png',
          }),
          200,
        );
      }
      return http.Response('Not found', 404);
    });
    final service = ApiService(client: client);
    await service.login(
      studentCode: 'STU24001',
      password: 'SafeCampus!2401',
    );

    final profile =
        await service.updateProfileImage(Uint8List.fromList([1, 2]));
    final request = requests.last;

    expect(request.method, 'PATCH');
    expect(request.url.path, endsWith('/api/auth/me/'));
    expect(request.headers['authorization'], 'Bearer access-token');
    expect(request.body, contains('profile.jpg'));
    expect(profile['image'], contains('/media/profiles/'));
  });

  test('post reactions and notifications use authenticated endpoints',
      () async {
    final requests = <http.Request>[];
    final client = MockClient((request) async {
      requests.add(request);
      if (request.url.path.endsWith('/api/auth/login/')) {
        return http.Response(
          jsonEncode({'access': 'access-token', 'refresh': 'refresh-token'}),
          200,
        );
      }
      if (request.method == 'GET' &&
          request.url.path.endsWith('/api/auth/me/')) {
        return http.Response.bytes(
          utf8.encode(jsonEncode({'student_code': 'STU24001'})),
          200,
          headers: {'content-type': 'application/json; charset=utf-8'},
        );
      }
      if (request.method == 'POST' &&
          request.url.path.endsWith('/api/posts/5/like/')) {
        return http.Response(
          jsonEncode({'liked': true, 'like_count': 1}),
          200,
        );
      }
      if (request.method == 'POST' &&
          request.url.path.endsWith('/api/posts/5/comments/')) {
        return http.Response.bytes(
          utf8.encode(
            jsonEncode({
              'id': 12,
              'author_code': 'STU24001',
              'author_name': 'Тест оюутан',
              'text': 'Сайн байна',
            }),
          ),
          201,
          headers: {'content-type': 'application/json; charset=utf-8'},
        );
      }
      if (request.method == 'GET' &&
          request.url.path.endsWith('/api/notifications/')) {
        return http.Response.bytes(
          utf8.encode(
            jsonEncode([
              {
                'id': 2,
                'kind': 'like',
                'text': 'Таалагдлаа',
                'actor_code': 'STU24002',
                'actor_name': 'Нөгөө оюутан',
                'is_read': false,
              },
            ]),
          ),
          200,
          headers: {'content-type': 'application/json; charset=utf-8'},
        );
      }
      if (request.method == 'POST' &&
          request.url.path.endsWith('/api/notifications/mark_read/')) {
        return http.Response('', 204);
      }
      return http.Response('Not found', 404);
    });
    final service = ApiService(client: client);
    await service.login(
      studentCode: 'STU24001',
      password: 'SafeCampus!2401',
    );

    final like = await service.togglePostLike(5);
    final comment = await service.addPostComment(postId: 5, text: 'Сайн байна');
    final notifications = await service.fetchNotifications();
    await service.markNotificationsRead();

    expect(like['liked'], isTrue);
    expect(comment['text'], 'Сайн байна');
    expect(notifications.single['kind'], 'like');
    expect(
      requests
          .firstWhere(
            (request) => request.url.path.endsWith('/api/posts/5/like/'),
          )
          .headers['authorization'],
      'Bearer access-token',
    );
    expect(
      requests.any(
        (request) => request.url.path.endsWith('/notifications/mark_read/'),
      ),
      isTrue,
    );
  });

  test('presence heartbeat returns active student codes', () async {
    final requests = <http.Request>[];
    final client = MockClient((request) async {
      requests.add(request);
      if (request.url.path.endsWith('/api/auth/login/')) {
        return http.Response(
          jsonEncode({'access': 'access-token', 'refresh': 'refresh-token'}),
          200,
        );
      }
      if (request.method == 'GET' &&
          request.url.path.endsWith('/api/auth/me/')) {
        return http.Response(
          jsonEncode({'student_code': 'STU24001'}),
          200,
        );
      }
      if (request.method == 'POST' &&
          request.url.path.endsWith('/api/auth/presence/')) {
        return http.Response(
          jsonEncode({
            'online_codes': ['STU24001', 'STU24002']
          }),
          200,
        );
      }
      return http.Response('Not found', 404);
    });
    final service = ApiService(client: client);
    await service.login(
      studentCode: 'STU24001',
      password: 'SafeCampus!2401',
    );

    final onlineCodes = await service.sendPresenceHeartbeat();

    expect(onlineCodes, containsAll(['STU24001', 'STU24002']));
    final heartbeat = requests.last;
    expect(heartbeat.method, 'POST');
    expect(heartbeat.headers['authorization'], 'Bearer access-token');
  });

  test('student search queries the authenticated directory', () async {
    final requests = <http.Request>[];
    final client = MockClient((request) async {
      requests.add(request);
      if (request.url.path.endsWith('/api/auth/login/')) {
        return http.Response(
          jsonEncode({'access': 'access-token', 'refresh': 'refresh-token'}),
          200,
        );
      }
      if (request.method == 'GET' &&
          request.url.path.endsWith('/api/auth/me/')) {
        return http.Response(
          jsonEncode({'student_code': 'STU24001'}),
          200,
        );
      }
      if (request.method == 'GET' &&
          request.url.path.endsWith('/api/auth/students/')) {
        return http.Response.bytes(
          utf8.encode(
            jsonEncode([
              {
                'student_code': 'STU24002',
                'name': 'Blue Sky',
                'department': 'Програм хангамж',
                'course': '2-р курс',
                'is_online': true,
              },
            ]),
          ),
          200,
          headers: {'content-type': 'application/json; charset=utf-8'},
        );
      }
      return http.Response('Not found', 404);
    });
    final service = ApiService(client: client);
    await service.login(
      studentCode: 'STU24001',
      password: 'SafeCampus!2401',
    );

    final students = await service.searchStudents('Sky Blue');

    expect(students.single['student_code'], 'STU24002');
    final request = requests.last;
    expect(request.url.queryParameters['search'], 'Sky Blue');
    expect(request.headers['authorization'], 'Bearer access-token');
  });

  test('toggling a saved listing uses the authenticated endpoint', () async {
    final requests = <http.Request>[];
    final client = MockClient((request) async {
      requests.add(request);
      if (request.url.path.endsWith('/api/auth/login/')) {
        return http.Response(
          jsonEncode({'access': 'access-token', 'refresh': 'refresh-token'}),
          200,
        );
      }
      if (request.method == 'GET' &&
          request.url.path.endsWith('/api/auth/me/')) {
        return http.Response(
          jsonEncode({'student_code': 'STU24001'}),
          200,
        );
      }
      if (request.method == 'POST' &&
          request.url.path.endsWith('/api/items/12/favorite/')) {
        return http.Response(
          jsonEncode({'is_favorite': true}),
          200,
        );
      }
      return http.Response('Not found', 404);
    });
    final service = ApiService(client: client);
    await service.login(
      studentCode: 'STU24001',
      password: 'SafeCampus!2401',
    );

    final result = await service.toggleItemFavorite(12);

    expect(result['is_favorite'], isTrue);
    expect(requests.last.url.path, endsWith('/api/items/12/favorite/'));
    expect(requests.last.headers['authorization'], 'Bearer access-token');
  });
>>>>>>> origin/gantig-campus-hub
}
