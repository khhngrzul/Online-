import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

class ApiException implements Exception {
  final String message;
  const ApiException(this.message);

  @override
  String toString() => message;
}

class ApiService {
  static const _configuredBaseUrl = String.fromEnvironment(
    'API_BASE_URL',
  );
  static const _timeout = Duration(seconds: 20);
  final http.Client _client;
  String? _accessToken;
  String? _refreshToken;

  ApiService({http.Client? client}) : _client = client ?? http.Client();

  String get _baseUrl {
    if (_configuredBaseUrl.isNotEmpty) return _configuredBaseUrl;
    if (!kIsWeb && defaultTargetPlatform == TargetPlatform.android) {
      return 'http://10.0.2.2:8000/api';
    }
    return 'http://127.0.0.1:8000/api';
  }

  Uri _endpoint(String path, [Map<String, String>? query]) {
    final base = _baseUrl.endsWith('/') ? _baseUrl : '$_baseUrl/';
    return Uri.parse(base).resolve('$path/').replace(queryParameters: query);
  }

  Map<String, String> get _headers => {
        'Accept': 'application/json',
        'Content-Type': 'application/json',
        if (_accessToken != null) 'Authorization': 'Bearer $_accessToken',
      };

  Future<void> registerStudent({
    required String lastName,
    required String firstName,
    required String studentCode,
    required String phoneNumber,
    required String email,
    required String password,
    required String course,
    required String department,
  }) async {
    final response = await _client
        .post(
          _endpoint('auth/register'),
          headers: _headers,
          body: jsonEncode({
            'last_name': lastName,
            'first_name': firstName,
            'student_code': studentCode,
            'phone_number': phoneNumber,
            'email': email,
            'password': password,
            'course': course,
            'department': department,
          }),
        )
        .timeout(_timeout);
    _decodeResponse(response);
  }

  Future<Map<String, dynamic>> login({
    required String studentCode,
    required String password,
  }) async {
    final tokenResponse = await _client
        .post(
          _endpoint('auth/login'),
          headers: _headers,
          body: jsonEncode({
            'username': studentCode,
            'password': password,
          }),
        )
        .timeout(_timeout);
    final tokens = _decodeResponse(tokenResponse);
    if (tokens is! Map<String, dynamic> ||
        tokens['access'] is! String ||
        tokens['refresh'] is! String) {
      throw const ApiException('Серверээс нэвтрэх токен буруу ирлээ.');
    }

    _accessToken = tokens['access'] as String;
    _refreshToken = tokens['refresh'] as String;
    var profileResponse = await _client
        .get(
          _endpoint('auth/me'),
          headers: _headers,
        )
        .timeout(_timeout);

    if (profileResponse.statusCode == 401 && await _refreshAccessToken()) {
      profileResponse = await _client
          .get(
            _endpoint('auth/me'),
            headers: _headers,
          )
          .timeout(_timeout);
    }

    final profile = _decodeResponse(profileResponse);
    if (profile is! Map<String, dynamic>) {
      throw const ApiException('Хэрэглэгчийн мэдээллийн формат буруу байна.');
    }
    return profile;
  }

  Future<bool> _refreshAccessToken() async {
    final refreshToken = _refreshToken;
    if (refreshToken == null) return false;

    final response = await _client
        .post(
          _endpoint('auth/token/refresh'),
          headers: const {
            'Accept': 'application/json',
            'Content-Type': 'application/json',
          },
          body: jsonEncode({'refresh': refreshToken}),
        )
        .timeout(_timeout);
    if (response.statusCode != 200) return false;

    final tokens = _decodeResponse(response);
    if (tokens is! Map<String, dynamic> || tokens['access'] is! String) {
      throw const ApiException('Серверээс шинэ токен буруу ирлээ.');
    }
    _accessToken = tokens['access'] as String;
    if (tokens['refresh'] is String) {
      _refreshToken = tokens['refresh'] as String;
    }
    return true;
  }

  void clearSession() {
    _accessToken = null;
    _refreshToken = null;
  }

  Future<List<Map<String, dynamic>>> fetchCategories() async {
    final response =
        await _client.get(_endpoint('categories')).timeout(_timeout);
    final data = _decodeResponse(response);
    if (data is! List) {
      throw const ApiException('Ангиллын өгөгдөл буруу форматтай байна.');
    }
    return data.cast<Map<String, dynamic>>();
  }

  Future<List<Map<String, dynamic>>> fetchItems() async {
    final response = await _client.get(_endpoint('items')).timeout(_timeout);
    final data = _decodeResponse(response);
    final results = data is List
        ? data
        : data is Map<String, dynamic>
            ? data['results']
            : null;
    if (results is! List) {
      throw const ApiException('Зарын өгөгдөл буруу форматтай байна.');
    }
    return results.cast<Map<String, dynamic>>();
  }

  Future<List<Map<String, dynamic>>> fetchMyTuitionBalances() async {
    var response = await _client
        .get(_endpoint('auth/payments/me'), headers: _headers)
        .timeout(_timeout);
    if (response.statusCode == 401 && await _refreshAccessToken()) {
      response = await _client
          .get(_endpoint('auth/payments/me'), headers: _headers)
          .timeout(_timeout);
    }
    final data = _decodeResponse(response);
    if (data is! List || data.any((item) => item is! Map<String, dynamic>)) {
      throw const ApiException('Төлбөрийн мэдээллийн формат буруу байна.');
    }
    return data.cast<Map<String, dynamic>>();
  }

  Future<Map<String, String>> fetchSchoolInfo(String question) async {
    final response = await _client
        .get(
          _endpoint('auth/school-info', {'q': question}),
          headers: _headers,
        )
        .timeout(_timeout);
    final data = _decodeResponse(response);
    if (data is! Map<String, dynamic> ||
        data['answer'] is! String ||
        data['source_url'] is! String) {
      throw const ApiException('Сургуулийн мэдээллийн формат буруу байна.');
    }
    return {
      'answer': data['answer'] as String,
      'source_url': data['source_url'] as String,
    };
  }

  Future<Map<String, dynamic>> createItem({
    required String title,
    required String description,
    required String price,
    required String kind,
    required String ownerName,
    required int categoryId,
    required Uint8List image,
  }) async {
    final request = http.MultipartRequest('POST', _endpoint('items'));
    request.fields.addAll({
      'title': title,
      'description': description,
      'price': price,
      'kind': kind,
      'owner_name': ownerName,
      'category': '$categoryId',
      'location': '',
      'phone': '',
    });
    request.files.add(
      http.MultipartFile.fromBytes('image', image, filename: 'listing.jpg'),
    );

    final streamed = await _client.send(request).timeout(_timeout);
    final response = await http.Response.fromStream(streamed);
    final data = _decodeResponse(response);
    if (data is! Map<String, dynamic>) {
      throw const ApiException('Шинэ зарын хариу буруу форматтай байна.');
    }
    return data;
  }

  Future<void> deleteItem(int id) async {
    final response =
        await _client.delete(_endpoint('items/$id')).timeout(_timeout);
    if (response.statusCode < 200 || response.statusCode >= 300) {
      _decodeResponse(response);
    }
  }

  dynamic _decodeResponse(http.Response response) {
    dynamic data;
    if (response.body.isNotEmpty) {
      try {
        data = jsonDecode(utf8.decode(response.bodyBytes));
      } on FormatException {
        data = response.body;
      }
    }
    if (response.statusCode < 200 || response.statusCode >= 300) {
      final contentType = response.headers['content-type']?.toLowerCase() ?? '';
      final isHtmlError = contentType.contains('text/html') ||
          data is String &&
              RegExp(
                r'^\s*<(?:!doctype\s+html|html\b)',
                caseSensitive: false,
              ).hasMatch(data);
      if (isHtmlError) {
        throw ApiException(
          'Сервер хүсэлтийг боловсруулах үед алдаа гарлаа '
          '(${response.statusCode}). Дараа дахин оролдоно уу.',
        );
      }
      if (data is Map<String, dynamic>) {
        final detail = data['detail'] ??
            data.entries
                .map((entry) => '${entry.key}: ${entry.value}')
                .join('\n');
        throw ApiException('API алдаа (${response.statusCode}): $detail');
      }
      throw ApiException('API алдаа (${response.statusCode}): $data');
    }
    return data;
  }
}
