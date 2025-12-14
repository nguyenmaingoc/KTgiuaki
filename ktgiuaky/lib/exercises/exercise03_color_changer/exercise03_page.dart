import 'package:flutter/material.dart';
import 'dart:math';

class Exercise03Page extends StatefulWidget {
  const Exercise03Page({Key? key}) : super(key: key);

  @override
  State<Exercise03Page> createState() => _Exercise03PageState();
}

class _Exercise03PageState extends State<Exercise03Page> {
  Color bgColor = Colors.purple;

  final List<Map<String, dynamic>> _colors = [
    {'name': 'Đỏ', 'color': Colors.red},
    {'name': 'Xanh dương', 'color': Colors.blue},
    {'name': 'Xanh lá', 'color': Colors.green},
    {'name': 'Vàng', 'color': Colors.yellow},
    {'name': 'Cam', 'color': Colors.orange},
    {'name': 'Tím', 'color': Colors.purple},
    {'name': 'Hồng', 'color': Colors.pink},
    {'name': 'Nâu', 'color': Colors.brown},
    {'name': 'Xám', 'color': Colors.grey},
    {'name': 'Đen', 'color': Colors.black},
    {'name': 'Trắng', 'color': Colors.white},
    {'name': 'Xanh ngọc', 'color': Colors.teal},
    {'name': 'Lam nhạt', 'color': Colors.lightBlue},
  ];

  final Random _random = Random();
  late Map<String, dynamic> _current;

  @override
  void initState() {
    super.initState();
    _current = {'name': 'Tím', 'color': Colors.purple};
  }

  void _changeColor() {
  Map<String, dynamic> newColor;
  do {
    var numberRandom = _random.nextInt(_colors.length); 
    newColor = _colors[numberRandom];
  } while (newColor['color'] == _current['color']);

  setState(() {
    _current = newColor;
    bgColor = _current['color'];
  });
}


  void _resetColor() {
    setState(() {
      _current = {'name': 'Tím', 'color': Colors.purple};
      bgColor = Colors.purple;
    });
  }

  Widget myBody() {
    return Container(
      decoration: BoxDecoration(color: bgColor),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              "Màu hiện tại:",
              style: TextStyle(
                fontSize: 20,
                color: bgColor == Colors.black ? Colors.white : Colors.black,
              ),
            ),
            Text(
              _current['name'],
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: bgColor == Colors.black ? Colors.white : Colors.black,
              ),
            ),
            const SizedBox(height: 40),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: _changeColor,
                  child: const Text("Đổi màu"),
                ),
                const SizedBox(width: 20),
                ElevatedButton(
                  onPressed: _resetColor,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.grey,
                  ),
                  child: const Text("Đặt lại"),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Bài tập 3- Ứng dụng đổi màu'),
        centerTitle: true,
        backgroundColor: Colors.tealAccent,
      ),
      body: AnimatedContainer(
        duration: const Duration(milliseconds: 400),
        child: myBody(),
      ),
    );
  }
}
