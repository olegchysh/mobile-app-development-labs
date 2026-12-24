import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:my_project/data/token_storage.dart';
import 'package:my_project/domain/app_exception.dart';

class ApiClient {
  ApiClient(this._client, this._tokenStorage);

  static const _url = String.fromEnvironment(
    'API_URL',
    defaultValue: 'http://10.0.2.2:8000',
  );

  final http.Client _client;
  final TokenStorage _tokenStorage;

  Future<dynamic> get(String path) => _send('GET', path);

  Future<dynamic> post(String path, Map<String, dynamic> body) {
    return _send('POST', path, body);
  }

  Future<dynamic> put(String path, Map<String, dynamic> body) {
    return _send('PUT', path, body);
  }

  Future<dynamic> delete(String path) => _send('DELETE', path);

  Future<dynamic> _send(
    String method,
    String path, [
    Map<String, dynamic>? body,
  ]) async {
    final request = http.Request(method, Uri.parse('$_url$path'));
    request.headers['Content-Type'] = 'application/json';
    final token = await _tokenStorage.read();
    if (token != null) {
      request.headers['Authorization'] = 'Bearer $token';
    }
    if (body != null) {
      request.body = jsonEncode(body);
    }

    final http.Response response;
    final dynamic data;
    try {
      final stream = await _client
          .send(request)
          .timeout(const Duration(seconds: 5));
      response = await http.Response.fromStream(stream);
      data = jsonDecode(utf8.decode(response.bodyBytes));
    } on http.ClientException {
      throw const NetworkException();
    } on TimeoutException {
      throw const NetworkException();
    } on FormatException {
      throw const AppException('Неправильна відповідь сервера');
    }

    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw AppException(_errorMessage(data, response.statusCode));
    }
    return data;
  }

  String _errorMessage(dynamic data, int status) {
    if (data is Map<String, dynamic> && data['message'] is String) {
      return data['message'] as String;
    }
    return 'Помилка сервера: $status';
  }
}
