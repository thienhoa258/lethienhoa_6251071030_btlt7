import 'package:flutter/material.dart';
import 'views/search_view.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Bài 6',
      theme: ThemeData(primarySwatch: Colors.blue, useMaterial3: true),
      home: SearchView(),
    );
  }
}