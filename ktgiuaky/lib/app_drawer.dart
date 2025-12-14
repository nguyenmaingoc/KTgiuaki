import 'package:flutter/material.dart';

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

  const AppDrawer({super.key, required this.onSelectPage});

  Widget _tile(String title, Widget page) {
    return ListTile(
      title: Text(title),
      onTap: () => onSelectPage(page),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.blue.shade50,
      child: ListView(
        children: [
          const DrawerHeader(
            decoration: BoxDecoration(color: Colors.blue),
            child: Text(
              "Danh sách bài tập",
              style: TextStyle(color: Colors.white, fontSize: 20),
            ),
          ),

          _tile("Bài tập 1 - Classroom", const Exercise01Page()),
          _tile("Bài tập 2 - Địa điểm", const Exercise02Page()),
          _tile("Bài tập 3 - Ứng dụng đổi màu", const Exercise03Page()),
          _tile("Bài tập 4 - Bộ đếm thời gian", const Exercise04Page()),
          _tile("Bài tập 5 - Ứng dụng đếm số", const Exercise05Page()),
          _tile("Bài tập 6 - Login + Register + Profile", const Exercise06Page()),
          _tile("Bài tập 7 - BMI", const Exercise07Page()),
          _tile("Bài tập 8 - Feedback", const Exercise08Page()),
          _tile("Bài tập 9 - WebAPI", const Exercise09Page()),
          _tile("Bài tập 10 - Layout", const Exercise10Page()),
          _tile("Bài tập 11 - News API", const Exercise11Page()),
        ],
      ),
    );
  }
}



