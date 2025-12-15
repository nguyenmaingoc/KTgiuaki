import 'package:flutter/material.dart';
import 'app_drawer.dart'; // Vẫn import AppDrawer

// BƯỚC 1: Chuyển đổi thành StatefulWidget
class HomePage extends StatefulWidget {
  const HomePage({super.key});
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  Widget currentPage = const Center(child: Text("Hãy mở menu để chọn bài tập", style: TextStyle(fontSize: 18)));

  // Hàm nhận lệnh từ AppDrawer
  void selectPage(Widget page) {
    setState(() {
      currentPage = page; // Cập nhật trạng thái
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Danh sách bài tập")),
      
      // 2. Truyền hàm selectPage xuống AppDrawer
      drawer: AppDrawer(onSelectPage: selectPage), 
      
      body: currentPage, // 3. Hiển thị nội dung đã cập nhật
    );
  }
}