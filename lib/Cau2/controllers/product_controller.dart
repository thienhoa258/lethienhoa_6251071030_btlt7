import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/product_model.dart';

class ProductController {
  Future<ProductModel> fetchProductDetail() async {
    final response = await http.get(Uri.parse('https://dummyjson.com/products/1'));
    if (response.statusCode == 200) {
      return ProductModel.fromJson(json.decode(response.body));
    } else {
      throw Exception('Failed to load product');
    }
  }
}