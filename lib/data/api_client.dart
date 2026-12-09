import 'dart:async';
import 'dart:convert';
import 'dart:developer';

import 'package:http/http.dart' as http;
import 'package:smart_home/domain/app_exception.dart';

class ApiClient {
  final String baseUrl;
  final http.Client _http;

  ApiClient(this.baseUrl, this._http);

  Future<dynamic> request(
    String method,
    String path, {
    Map<String, dynamic>? body,
  }) async {
    final uri = Uri.parse('$baseUrl$path');
    try {
      final request = http.Request(method, uri);
      request.headers['Content-Type'] = 'application/json';
      if (body != null) request.body = jsonEncode(body);

      final streamed = await _http
          .send(request)
          .timeout(const Duration(seconds: 10));
      final response = await http.Response.fromStream(streamed);

      if (response.statusCode < 200 || response.statusCode >= 300) {
        throw AppException(_messageFor(response.statusCode));
      }
      if (response.body.isEmpty) return null;
      return jsonDecode(response.body);
    } on AppException {
      rethrow;
    } on TimeoutException {
      throw const AppException('Сервер не відповідає. Спробуйте пізніше');
    } on FormatException {
      throw const AppException('Сервер повернув некоректні дані');
    } catch (e) {
      log('REST request failed', error: e);
      throw const AppException('Немає зʼєднання з сервером');
    }
  }

  String _messageFor(int status) {
    if (status == 400) return 'Некоректний запит (400)';
    if (status == 401 || status == 403) return 'Немає доступу ($status)';
    if (status == 404) return 'Дані не знайдено (404)';
    if (status >= 500) return 'Помилка сервера ($status)';
    return 'Помилка запиту ($status)';
  }
}
