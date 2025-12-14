import 'package:flutter/material.dart';
import 'dart:math';

class Exercise02Page extends StatelessWidget {
  const Exercise02Page({super.key});

  @override
  Widget build(BuildContext context) {
    final List<String> images = [
      'assets/images/img1.png',
      'assets/images/img2.png',
      'assets/images/img3.png',
      'assets/images/img4.png',
    ];

    final random = Random();
    final List<String> generatedImages = List.generate(
      8,
      (index) => images[random.nextInt(images.length)],
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text('Bài tập 2- Địa điểm'),
        centerTitle: true,
        backgroundColor: Colors.tealAccent,
      ),
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Thanh icon phía trên
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: const [
                  Icon(Icons.notifications_none, size: 28),
                  SizedBox(width: 15),
                  Icon(Icons.settings_outlined, size: 28),
                ],
              ),
              const SizedBox(height: 25),

              // Welcome text
              RichText(
                text: const TextSpan(
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 32,
                    fontFamily: 'Arial',
                  ),
                  children: [
                    TextSpan(
                      text: 'Welcome,\n',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    TextSpan(text: 'Charlie'),
                  ],
                ),
              ),
              const SizedBox(height: 25),

              // Ô tìm kiếm
              TextField(
                decoration: InputDecoration(
                  prefixIcon: const Icon(Icons.search),
                  hintText: 'Search',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              ),
              const SizedBox(height: 25),

              // Tiêu đề danh sách hình
              const Text(
                'Saved Places',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 10),

              // Grid hiển thị ảnh
              Expanded(
                child: GridView.builder(
                  itemCount: generatedImages.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 10,
                    mainAxisSpacing: 10,
                    childAspectRatio: 1.3,
                  ),
                  itemBuilder: (context, index) {
                    return ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: Image.asset(
                        generatedImages[index],
                        fit: BoxFit.cover,
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

