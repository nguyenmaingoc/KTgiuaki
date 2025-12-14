import 'package:flutter/material.dart';

class Exercise10Page extends StatelessWidget {
  const Exercise10Page({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Bài tập 10 - Layout"),
        centerTitle: true,
        backgroundColor: Colors.tealAccent,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            _buildImage(),
            _buildTitle(),
            _buildActions(),
            _buildContent(),
          ],
        ),
      ),
    );
  }

  // ------------------ IMAGE ------------------
Widget _buildImage() {
  return Image.network(
    "data:image/jpeg;base64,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",
    width: double.infinity,
    height: 440,
    fit: BoxFit.cover,
  );
}


  // ------------------ TITLE ------------------
  Widget _buildTitle() {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              Text(
                "Sa mạc Sahara",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 6),
              Text(
                "Châu Phi",
                style: TextStyle(color: Colors.grey),
              ),
            ],
          ),
          Row(
            children: const [
              Icon(Icons.star, color: Colors.red),
              SizedBox(width: 4),
              Text("41"),
            ],
          )
        ],
      ),
    );
  }

  // ------------------ ACTION BUTTONS ------------------
  Widget _buildActions() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _actionButton(Icons.call, "CALL"),
          _actionButton(Icons.near_me, "ROUTE"),
          _actionButton(Icons.share, "SHARE"),
        ],
      ),
    );
  }

  Widget _actionButton(IconData icon, String label) {
    return Column(
      children: [
        Icon(icon, color: Colors.blue),
        const SizedBox(height: 8),
        Text(
          label,
          style: const TextStyle(
            color: Colors.blue,
            fontSize: 12,
          ),
        ),
      ],
    );
  }

  // ------------------ CONTENT ------------------
  Widget _buildContent() {
    return const Padding(
      padding: EdgeInsets.all(20),
      child: Text(
        "Sa mạc Sahara là sa mạc nóng lớn nhất thế giới, "
        "nằm ở Bắc Phi. Sahara nổi tiếng với khí hậu khắc nghiệt, "
        "cát vàng mênh mông và cảnh quan hùng vĩ.",
        style: TextStyle(fontSize: 14),
        textAlign: TextAlign.justify,
      ),
    );
  }
}
