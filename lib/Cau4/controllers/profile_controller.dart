import 'dart:convert';
import 'package:http/http.dart' as http;

class ProfileController {
  Future<Map<String, dynamic>> getUser() async {
    final response = await http.get(Uri.parse('https://jsonplaceholder.typicode.com/users/1'));
    return jsonDecode(response.body);
  }
  
  Future<void> updateUser(String name, String email) async {
    final response = await http.put(
      Uri.parse('https://jsonplaceholder.typicode.com/users/1'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'name': name, 'email': email}),
    );
    if (response.statusCode != 200) throw Exception('Update failed');
  }
}