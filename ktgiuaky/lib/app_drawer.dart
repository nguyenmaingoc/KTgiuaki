import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'exercises/exercise01_classroom/exercise01_page.dart';
import 'exercises/exercise02_location/exercise02_page.dart';
import 'exercises/exercise03_color_changer/exercise03_page.dart';
import 'exercises/exercise04_counter/exercise04_page.dart';
import 'exercises/exercise05_timer/exercise05_page.dart';
import 'exercises/exercise06_login/exercise06_page.dart';
import 'exercises/exercise07_bmi/exercise07_page.dart';
import 'exercises/exercise08_feedback/exercise08_page.dart';
import 'exercises/exercise09_ecommerce/exercise09_page.dart';
import 'exercises/exercise10_sahara/exercise10_page.dart';
import 'exercises/exercise11_newsapi/exercise11_page.dart';

class AppDrawer extends StatelessWidget {
  final Function(Widget) onSelectPage;
  
  // Bạn có thể giữ list items, nhưng tôi sẽ đưa nó vào trong build method cho đơn giản hóa logic Mobile
  final List<Map<String, dynamic>> items = const [
    {"title": "Bài tập 1 - Classroom", "page": const Exercise01Page()},
    {"title": "Bài tập 2 - Địa điểm", "page": const Exercise02Page()},
    {"title": "Bài tập 3 - Ứng dụng đổi màu", "page": const Exercise03Page()},
    {"title": "Bài tập 4 - Bộ đếm thời gian", "page": const Exercise04Page()},
    {"title": "Bài tập 5 - Ứng dụng đếm số", "page": const Exercise05Page()},
    {"title": "Bài tập 6 - Login + Register + Profile", "page": const Exercise06Page()},
    {"title": "Bài tập 7 - BMI", "page": const Exercise07Page()},
    {"title": "Bài tập 8 - Feedback", "page": const Exercise08Page()},
    {"title": "Bài tập 9 - WebAPI", "page": const Exercise09Page()},
    {"title": "Bài tập 10 - Layout", "page": const Exercise10Page()},
    {"title": "Bài tập 11 - News API", "page": const Exercise11Page()},
    // ... Thêm các bài tập khác
  ];

  const AppDrawer({
    super.key,
    required this.onSelectPage, // BẮT BUỘC: phải nhận hàm từ cha
  });

  @override
  Widget build(BuildContext context) {
    // BỎ: Bỏ Focus và các logic bàn phím/chuột
    return Drawer(
      backgroundColor: Colors.blue.shade50,
      child: ListView(
        children: [
          const DrawerHeader(
            decoration: BoxDecoration(color: Colors.blue),
            child: Text(
              "Danh sách bài tập",
              style: TextStyle(color: Colors.white, fontSize: 20),
            ),
          ),

          // Lặp qua danh sách và tạo ListTile chuẩn Mobile
          for (int i = 0; i < items.length; i++)
            ListTile(
              title: Text(items[i]["title"]),
              onTap: () {
                // HÀNH ĐỘNG ĐÚNG:
                // 1. Truyền Widget được chọn (items[i]["page"]) về cho HomePage
                onSelectPage(items[i]["page"]);
                
                // 2. Tự động đóng Drawer (bắt buộc trong Mobile UI)
                Navigator.of(context).pop(); 
              },
            ),
        ],
      ),
    );
  }
}
