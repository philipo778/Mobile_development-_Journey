import 'dart:convert';
import '../models/user.dart';
import 'package:http/http.dart' as http;

import '../models/user.dart';

class UserService {
  Future<List<User>> fetchUsers() async {
    final url = Uri.parse(
      'https://jsonplaceholder.typicode.com/users',
    );

    final response = await http.get(url);
    final decodedData = jsonDecode(response.body);

    final users = (decodedData as List)
    .map((userJson) => User.fromJson(userJson))
    .toList();

    return users;
  }
}
