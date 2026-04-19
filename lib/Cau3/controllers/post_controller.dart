import 'dart:convert';
import 'package:http/http.dart' as http;

class PostController {
  Future<String> createPost(String title, String body) async {
    // Dùng http.post() gửi JSON body [cite: 43]
    final response = await http.post(
      Uri.parse('https://jsonplaceholder.typicode.com/posts'),
      headers: {'Content-Type': 'application/json'},
      // Encode JSON bằng jsonEncode() [cite: 44]
      body: jsonEncode({'title': title, 'body': body, 'userId': 1}),
    );

    if (response.statusCode == 201) {
      // In response từ server [cite: 47]
      print("Server Response: ${response.body}");
      return response.body;
    } else {
      throw Exception('Failed to create post');
    }
  }
}