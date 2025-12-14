import 'package:flutter/material.dart';
import 'app_drawer.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  bool showMenu = true;
  Widget? currentPage;

  @override
  void initState() {
    super.initState();
    currentPage = const Center(
      child: Text("Hãy mở menu để chọn bài tập"),
    );
  }

  void selectPage(Widget page) {
    setState(() {
      currentPage = page;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Danh sách bài tập"),
        leading: IconButton(
          icon: const Icon(Icons.menu),
          onPressed: () {
            setState(() {
              showMenu = !showMenu;
            });
          },
        ),
      ),
      body: Row(
        children: [
          // MENU TRÁI
          AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            width: showMenu ? 260 : 0,
            child: showMenu
                ? AppDrawer(onSelectPage: selectPage)
                : null,
          ),

          // NỘI DUNG PHẢI
          Expanded(
            child: Container(
              color: Colors.grey.shade200,
              child: currentPage,
            ),
          ),
        ],
      ),
    );
  }
}
