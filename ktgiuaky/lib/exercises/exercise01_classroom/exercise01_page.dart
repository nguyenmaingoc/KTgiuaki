import 'package:flutter/material.dart';

class Exercise01Page extends StatelessWidget {
  const Exercise01Page({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Bài tập 1 - Classroom"),
        centerTitle: true,
        backgroundColor: Colors.tealAccent,
      ),
      body: SafeArea(child: _myBody()),
    );
  }

  Widget _myBody() {
    final List<Map<String, dynamic>> classes = [
      {"title": "Mobile Programming", "teacher": "Dung Nguyen", "students": 50},
      {"title": "XML và ứng dụng", "teacher": "Lan Tran", "students": 42},
      {"title": "Lập trình phân tán", "teacher": "Huy Le", "students": 60},
      {"title": "Lập trình nâng cao", "teacher": "Minh Pham", "students": 38},
      {"title": "Hệ quản trị CSDL", "teacher": "Tuan Vo", "students": 45},
      {"title": "Lịch sử Đảng", "teacher": "Thao Nguyen", "students": 35},
    ];

    return ListView.builder(
      itemCount: classes.length,
      itemBuilder: (context, index) {
        final item = classes[index];
        return _itemCard(
          index,
          item["title"],
          item["teacher"],
          item["students"].toString(),
        );
      },
    );
  }

  /// 🎨 Danh sách màu KHÔNG TRÙNG
  final List<List<Color>> gradients = const [
    [Color(0xFF36D1DC), Color(0xFF5B86E5)],
    [Color(0xFFFF9A9E), Color(0xFFFAD0C4)],
    [Color(0xFFA18CD1), Color(0xFFFBC2EB)],
    [Color(0xFF84FAB0), Color(0xFF8FD3F4)],
    [Color(0xFFFBC8D4), Color(0xFF9795F0)],
    [Color(0xFFFFD3A5), Color(0xFFFD6585)],
  ];

  Widget _itemCard(
    int index,
    String title,
    String instructor,
    String students,
  ) {
    final colors = gradients[index % gradients.length];

    return Container(
      height: 120,
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        gradient: LinearGradient(
          colors: colors,
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.15),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Stack(
        children: [
          // Nội dung
          Positioned.fill(
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    "Instructor: $instructor",
                    style: const TextStyle(color: Colors.black),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    "$students students",
                    style: const TextStyle(color: Colors.black),
                  ),
                ],
              ),
            ),
          ),

          // Nút more
          Positioned(
            top: 4,
            right: 4,
            child: IconButton(
              icon: const Icon(Icons.more_horiz, color: Colors.white),
              onPressed: () {
                debugPrint("More clicked");
              },
            ),
          ),
        ],
      ),
    );
  }
}
