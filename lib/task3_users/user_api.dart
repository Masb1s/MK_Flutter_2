import 'dart:convert';

import 'package:http/http.dart' as http;

import 'user.dart';

class ApiException implements Exception {
  final String message;
  ApiException(this.message);

  @override
  String toString() => 'ApiException: $message';
}

class UserApi {
  static final Uri _uri =
      Uri.parse('https://jsonplaceholder.typicode.com/users');

  final http.Client _client;
  final Duration timeout;

  UserApi({
    http.Client? client,
    this.timeout = const Duration(seconds: 5),
  }) : _client = client ?? http.Client();

  Future<List<User>> fetchUsers() async {
    try {
      final response = await _client.get(_uri).timeout(timeout);
      if (response.statusCode != 200) {
        throw ApiException('HTTP ${response.statusCode}');
      }
      final decoded = jsonDecode(response.body);
      if (decoded is! List) {
        throw ApiException('Некоректний формат відповіді');
      }
      return decoded
          .map((e) => User.fromJson(e as Map<String, dynamic>))
          .toList();
    } on ApiException {
      rethrow;
    } on Exception catch (e) {
      throw ApiException(e.toString());
    }
  }
}