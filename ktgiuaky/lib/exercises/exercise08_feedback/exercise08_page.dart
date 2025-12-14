import 'package:flutter/material.dart';

class Exercise08Page extends StatefulWidget {
  const Exercise08Page({super.key});

  @override
  State<Exercise08Page> createState() => _FeedbackScreenState();
}

class _FeedbackScreenState extends State<Exercise08Page> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _contentController = TextEditingController();

  int _rating = 4; // mặc định giống hình mẫu

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        title: const Text("Bài tập 8- Gửi phản hồi"),
        centerTitle: true,
        backgroundColor: Colors.tealAccent,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [

              // ====================== HỌ TÊN ======================
              TextFormField(
                controller: _nameController,
                decoration: InputDecoration(
                  labelText: "Họ tên",
                  prefixIcon: const Icon(Icons.person),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Vui lòng nhập họ tên";
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),

              // ====================== ĐÁNH GIÁ SAO ======================
              DropdownButtonFormField<int>(
                value: _rating,
                decoration: InputDecoration(
                  labelText: "Đánh giá (1 - 5 sao)",
                  prefixIcon: const Icon(Icons.star),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                items: List.generate(
                  5,
                  (i) => DropdownMenuItem(
                    value: i + 1,
                    child: Row(
                      children: List.generate(
                        i + 1,
                            (_) => const Icon(Icons.star, color: Colors.amber, size: 20),
                      ),
                    ),
                  ),
                ),
                onChanged: (value) {
                  setState(() => _rating = value!);
                },
              ),
              const SizedBox(height: 16),

              // ====================== NỘI DUNG GÓP Ý ======================
              TextFormField(
                controller: _contentController,
                maxLines: 5,
                decoration: InputDecoration(
                  labelText: "Nội dung góp ý",
                  alignLabelWithHint: true,
                  prefixIcon: const Icon(Icons.feedback),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Vui lòng nhập nội dung góp ý";
                  }
                  if (value.length < 10) {
                    return "Nội dung quá ngắn, vui lòng nhập ít nhất 10 ký tự.";
                  }
                  return null;
                },
              ),

              const SizedBox(height: 25),

              // ====================== BUTTON GỬI ======================
              SizedBox(
                width: 170,
                child: ElevatedButton.icon(
                  icon: const Icon(Icons.send, color: Colors.white),
                  label: const Text(
                    "Gửi phản hồi",
                    style: TextStyle(color: Colors.white),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.tealAccent.shade700,
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          backgroundColor: Colors.tealAccent.shade700,
                          content: Text(
                            "Cảm ơn bạn đã gửi phản hồi (${_rating} sao)!",
                            style: TextStyle(color: Colors.black),
                          ),
                        ),
                      );
                    }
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
