import 'package:flutter/material.dart';
import 'views/user_list_view.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Bài 1',
      theme: ThemeData(primarySwatch: Colors.blue, useMaterial3: true),
      home: UserListView(),
    );
  }
}