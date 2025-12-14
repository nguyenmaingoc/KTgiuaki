import 'package:flutter/material.dart';
import 'dart:math';

class Exercise01Page extends StatelessWidget {
  const Exercise01Page({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Bài tập 1- Classroom"),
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
          item["title"],
          item["teacher"],
          item["students"].toString(),
        );
      },
    );
  }

  Widget _itemCard(String title, String instructor, String students) {
    final random = Random();
    final List<String> banners = [
      "https://images.unsplash.com/photo-1524995997946-a1c2e315a42f",
      "https://images.unsplash.com/photo-1519389950473-47ba0277781c",
      "https://images.unsplash.com/photo-1507842217343-583bb7270b66",
      "https://images.unsplash.com/photo-1584697964154-3f63c6f8c54d",
      "https://images.unsplash.com/photo-1503676260728-1c00da094a0b",
    ];

    final banner = banners[random.nextInt(banners.length)];

    return Container(
      height: 120,
      padding: const EdgeInsets.all(10),
      margin: const EdgeInsets.only(left: 10, right: 10, bottom: 12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        image: DecorationImage(
          image: NetworkImage(banner),
          fit: BoxFit.cover,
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
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.75),
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(14),
                  bottomRight: Radius.circular(14),
                ),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Text info
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(title,
                            style: const TextStyle(
                                fontWeight: FontWeight.bold, fontSize: 18)),
                        Text("Instructor: $instructor"),
                        const SizedBox(height: 4),
                        Text("$students students"),
                      ],
                    ),
                  ),

                  // More button
                  IconButton(
                    icon: const Icon(Icons.more_horiz),
                    onPressed: () {
                      print("More clicked");
                    },
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
