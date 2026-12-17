import 'dart:convert';

import 'package:flutter_application_1/task3_users/user_api.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

void main() {
  test('fetchUsers парсить успішну відповідь', () async {
    final mock = MockClient((request) async {
      return http.Response(
        jsonEncode([
          {
            'id': 1,
            'name': 'Leanne Graham',
            'email': 'leanne@example.com',
            'address': {
              'city': 'Gwenborough',
              'street': 'Kulas Light',
            },
          }
        ]),
        200,
        headers: {'content-type': 'application/json'},
      );
    });

    final api = UserApi(client: mock);
    final users = await api.fetchUsers();

    expect(users, hasLength(1));
    expect(users.first.name, 'Leanne Graham');
    expect(users.first.address.city, 'Gwenborough');
  });

  test('fetchUsers кидає ApiException на 500', () async {
    final mock = MockClient(
      (request) async => http.Response('Server error', 500),
    );

    final api = UserApi(client: mock);
    await expectLater(api.fetchUsers(), throwsA(isA<ApiException>()));
  });
}