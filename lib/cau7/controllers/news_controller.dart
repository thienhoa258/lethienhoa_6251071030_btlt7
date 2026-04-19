import 'dart:convert';
import 'package:http/http.dart' as http;

class NewsController {
  Future<List<dynamic>> fetchNews() async {
    try {
      final response = await http.get(
        Uri.parse('https://jsonplaceholder.typicode.com/posts'),
        headers: {
          'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/91.0.4472.124 Safari/537.36',
          'Accept': 'application/json',
        },
      );

      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      } else {
        print('API Error. Status Code: ${response.statusCode}');
        return [];
      }
    } catch (e) {
      print('Network Error: $e');
      return [];
    }
  }
}