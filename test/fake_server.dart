import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

class FakeServer {
  final devices = <Map<String, dynamic>>[
    {'id': '1', 'name': 'Полив', 'isOn': true},
  ];
  bool isAvailable = true;

  http.Client get client => MockClient(_handle);

  Future<http.Response> _handle(http.Request request) async {
    if (!isAvailable) {
      throw http.ClientException('offline');
    }

    final path = request.url.path;
    if (path == '/login' || path == '/register') {
      final body = jsonDecode(request.body) as Map<String, dynamic>;
      if (body['password'] == 'wrong-password') {
        return _reply({'message': 'Неправильна пошта або пароль'}, 401);
      }
      return _reply({
        'token': 'token',
        'user': {'name': body['name'] ?? 'Степан', 'email': body['email']},
      });
    }
    if (request.headers['Authorization'] != 'Bearer token') {
      return _reply({'message': 'Увійдіть ще раз'}, 401);
    }

    switch (request.method) {
      case 'GET':
        return _reply(devices);
      case 'POST':
        final body = jsonDecode(request.body) as Map<String, dynamic>;
        final id = '${devices.length + 1}';
        devices.add({'id': id, 'name': body['name'], 'isOn': false});
      case 'DELETE':
        devices.removeWhere((item) => path.endsWith('/${item['id']}'));
    }
    return _reply(<String, dynamic>{});
  }

  http.Response _reply(Object data, [int status = 200]) {
    return http.Response.bytes(utf8.encode(jsonEncode(data)), status);
  }
}
