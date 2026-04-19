import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/user_model.dart';

class UserController {
  Future<List<UserModel>> fetchUsers() async {
    try {
      final response = await http.get(
        Uri.parse('https://jsonplaceholder.typicode.com/users'),
        headers: {
          'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/91.0.4472.124 Safari/537.36',
          'Accept': 'application/json',
        },
      );

      if (response.statusCode == 200) {
        List<dynamic> data = json.decode(response.body);
        return data.map((json) => UserModel.fromJson(json)).toList();
      } else {
        print('API Error. Status Code: ${response.statusCode}');
        throw Exception('Failed to load users. Code: ${response.statusCode}');
      }
    } catch (e) {
      print('Network/Parse Error: $e');
      throw Exception('Lỗi kết nối: $e');
    }
  }
}