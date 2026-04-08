import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/user.dart';

class UserService {
  static const String _baseUrl = 'https://jsonplaceholder.typicode.com';

  static Future<List<User>> fetchUsers() async {
    final response = await http
        .get(Uri.parse('$_baseUrl/users'))
        .timeout(const Duration(seconds: 10)); // timeout manuel

    if (response.statusCode == 200) {
      final List<dynamic> json = jsonDecode(response.body);
      return json.map((j) => User.fromJson(j)).toList();
    } else {
      throw Exception('Failed to load users (${response.statusCode})');
    }
  }
}