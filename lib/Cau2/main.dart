import 'package:flutter/material.dart';
import 'views/product_detail_view.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Bài 2',
      theme: ThemeData(primarySwatch: Colors.blue, useMaterial3: true),
      home: ProductDetailView(),
    );
  }
}