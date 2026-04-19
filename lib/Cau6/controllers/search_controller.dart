import 'dart:convert';
import 'package:http/http.dart' as http;

class SearchDataController {
  Future<List<dynamic>> searchProducts(String keyword) async {
    final response = await http.get(Uri.parse('https://dummyjson.com/products/search?q=$keyword'));
    if (response.statusCode == 200) {
      return jsonDecode(response.body)['products'];
    }
    return [];
  }
}