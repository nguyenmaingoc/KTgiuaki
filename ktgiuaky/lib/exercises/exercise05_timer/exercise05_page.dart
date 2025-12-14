import 'package:flutter/material.dart';

class Exercise05Page extends StatefulWidget {
  const Exercise05Page({Key? key}) : super(key: key);

  @override
  State<Exercise05Page> createState() => _MyBaiTap5AppState();
}

class _MyBaiTap5AppState extends State<Exercise05Page> {
  int _counter = 0;

  void _increase() {
    setState(() {
      _counter++;
    });
  }

  void _decrease() {
    setState(() {
      _counter--;
    });
  }

  void _reset() {
    setState(() {
      _counter = 0;
    });
  }

  Widget myBody() {
    return Container(
      color: Colors.white,
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              "Giá trị hiện tại:",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              '$_counter',
              style: const TextStyle(
                fontSize: 50,
                fontWeight: FontWeight.bold,
                color: Color.fromARGB(255, 187, 15, 3),
              ),
            ),
            const SizedBox(height: 40),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton.icon(
                  onPressed: _decrease,
                  icon: const Icon(Icons.remove, color: Colors.white),
                  label: const Text("Giảm", style: TextStyle(color: Colors.white)),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                  ),
                ),
                const SizedBox(width: 20),
                ElevatedButton.icon(
                  onPressed: _reset,
                  icon: const Icon(Icons.circle_outlined, color: Colors.white),
                  label: const Text("Đặt lại", style: TextStyle(color: Colors.white)),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color.fromARGB(255, 75, 73, 73),
                  ),
                ),
                const SizedBox(width: 20),
                ElevatedButton.icon(
                  onPressed: _increase,
                  icon: const Icon(Icons.add, color: Colors.white),
                  label: const Text("Tăng", style: TextStyle(color: Colors.white)),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                  ),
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
        centerTitle: true,
        title: const Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.calculate, color: Colors.white),
            SizedBox(width: 8),
            Text(
              'Bài tập 5- Ứng dụng đếm số',
              style: TextStyle(color: Colors.black),
            ),
          ],
        ),
        backgroundColor: Colors.tealAccent,
      ),
      body: myBody(),
    );
  }
}
