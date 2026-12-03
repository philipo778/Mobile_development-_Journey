import 'dart:convert';
import '../models/user.dart';
import 'package:http/http.dart' as http;

import '../models/user.dart';

class UserService {
  Future<List<User>> fetchUsers() async {
    try {
      final url = Uri.parse(
        'https://jsonplaceholder.typicode.com/users',
      );

      final response = await http.get(url);

      if (response.statusCode >= 200 && response.statusCode < 300) {
        final decodedData = jsonDecode(response.body);

        final users = (decodedData as List)
            .map((userJson) => User.fromJson(userJson))
            .toList();

        return users;
      }
      else {
        throw Exception(
          'Failed to load user. Status Code: ${response.statusCode}',
        );
      }
    }

    catch (error) {
      throw Exception(
        'Failed to Fetch users: $error',
      );
    }
  }
}
