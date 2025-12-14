import 'package:flutter/material.dart';

class Exercise07Page extends StatefulWidget {
  const Exercise07Page({super.key});

  @override
  State<Exercise07Page> createState() => _BMIScreenState();
}

class _BMIScreenState extends State<Exercise07Page> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _heightController = TextEditingController();
  final TextEditingController _weightController = TextEditingController();

  double? _bmi;

  String getBMIMessage(double bmi) {
    if (bmi < 18.5) return "Bạn đang gầy";
    if (bmi < 24.9) return "Bạn bình thường";
    if (bmi < 29.9) return "Bạn thừa cân";
    return "Béo phì";
  }

  void _calculateBMI() {
    if (_formKey.currentState!.validate()) {
      final double height = double.parse(_heightController.text) / 100;
      final double weight = double.parse(_weightController.text);

      setState(() {
        _bmi = weight / (height * height);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Bài tập 7- Tính chỉ số BMI"),
        centerTitle: true,
        backgroundColor: Colors.tealAccent,
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Form(
            key: _formKey,
            child: Column(
              children: [

                // --- NHẬP CHIỀU CAO ---
                TextFormField(
                  controller: _heightController,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    labelText: "Nhập chiều cao (cm)",
                    prefixIcon: const Icon(Icons.height),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Vui lòng nhập chiều cao";
                    }
                    if (double.tryParse(value) == null) {
                      return "Chiều cao phải là số";
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),

                // --- NHẬP CÂN NẶNG ---
                TextFormField(
                  controller: _weightController,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    labelText: "Nhập cân nặng (kg)",
                    prefixIcon: const Icon(Icons.monitor_weight),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Vui lòng nhập cân nặng";
                    }
                    if (double.tryParse(value) == null) {
                      return "Cân nặng phải là số";
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 25),

                // --- BUTTON TÍNH BMI ---
                SizedBox(
                  width: 180,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      backgroundColor: Colors.blue,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onPressed: _calculateBMI,
                    child: const Text(
                      "Tính BMI",
                      style: TextStyle(color: Colors.white, fontSize: 16),
                    ),
                  ),
                ),

                const SizedBox(height: 30),

                // --- HIỂN THỊ KẾT QUẢ ---
                if (_bmi != null)
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.blue.shade50,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.blue),
                    ),
                    child: Column(
                      children: [
                        Text(
                          "Chỉ số BMI của bạn: ${_bmi!.toStringAsFixed(2)}",
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          getBMIMessage(_bmi!),
                          style: const TextStyle(
                            fontSize: 18,
                            color: Colors.black87,
                          ),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
