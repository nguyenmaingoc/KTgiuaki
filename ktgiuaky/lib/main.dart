import 'package:flutter/material.dart';
import 'package:ktgiuaky/home_page.dart';

void main() {
  // Đảm bảo chỉ chạy MyApp
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      // Bắt buộc gọi HomePage của bạn
      home: HomePage(), 
    );
  }
}