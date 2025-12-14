import 'package:flutter/material.dart';
import 'package:ktgiuaky/home_page.dart';
//import 'app_drawer.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const HomePage(),
    );
  }
}

/*class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Tổng hợp bài tập")),
      drawer: const AppDrawer(),
      body: const Center(
        child: Text(
          "Hãy mở menu bên trái để chọn bài tập",
          style: TextStyle(fontSize: 18),
        ),
      ),
      
    );
  
  }}*/

