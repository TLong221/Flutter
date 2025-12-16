import 'package:flutter/material.dart';

void main() {
  runApp(const BmiCalculatorApp());
}

class BmiCalculatorApp extends StatelessWidget {
  const BmiCalculatorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Tính Chỉ số BMI',
      theme: ThemeData(
        primarySwatch: Colors.teal,
      ),
      home: const BmiCalculatorScreen(),
    );
  }
}

class BmiCalculatorScreen extends StatefulWidget {
  const BmiCalculatorScreen({super.key});

  @override
  State<BmiCalculatorScreen> createState() => _BmiCalculatorScreenState();
}

class _BmiCalculatorScreenState extends State<BmiCalculatorScreen> {
  // --- Khai báo biến và Controller ---
  final TextEditingController _heightController = TextEditingController();
  final TextEditingController _weightController = TextEditingController();
  double _bmiResult = 0.0;
  String _bmiClassification = 'Chờ tính toán...';
  String _bmiFormula = '_bmi = weight / (height * height)'; 
  // --- Hàm Tính toán BMI ---
  void _calculateBmi() {
    double? height = double.tryParse(_heightController.text);
    double? weight = double.tryParse(_weightController.text);

    if (height != null && weight != null && height > 0 && weight > 0) {
      // Công thức tính BMI: weight (kg) / height^2 (m^2)
      _bmiResult = weight / (height * height);

      // Phân loại BMI theo bảng trong hình ảnh
      if (_bmiResult < 18.5) {
        _bmiClassification = 'Thiếu cân';
      } else if (_bmiResult >= 18.5 && _bmiResult <= 24.9) {
        _bmiClassification = 'Bình thường';
      } else if (_bmiResult >= 25.0 && _bmiResult <= 29.9) {
        _bmiClassification = 'Thừa cân';
      } else {
        // _bmiResult >= 30.0
        _bmiClassification = 'Béo phì';
      }
      
      // Cập nhật giao diện
      setState(() {});
    } else {
      // Xử lý trường hợp nhập liệu không hợp lệ
      setState(() {
        _bmiResult = 0.0;
        _bmiClassification = 'Vui lòng nhập Chiều cao và Cân nặng hợp lệ!';
      });
    }
  }

  // --- Cleanup Controllers ---
  @override
  void dispose() {
    _heightController.dispose();
    _weightController.dispose();
    super.dispose();
  }

  // --- Xây dựng Giao diện (Build Method) ---
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tính Chỉ số BMI', style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.teal,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            // --- Phần Tiêu đề/Công thức ---
            Text(
              'Bài tập: Form Tính BMI',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.teal.shade800),
            ),
            const SizedBox(height: 10),
            Text(
              _bmiFormula,
              style: const TextStyle(fontSize: 18, fontStyle: FontStyle.italic),
            ),
            const SizedBox(height: 20),

            // --- Ô nhập Chiều cao (m) ---
            TextField(
              controller: _heightController,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              decoration: const InputDecoration(
                labelText: 'Chiều cao (m)',
                hintText: 'VD: 1.7',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),

            // --- Ô nhập Cân nặng (kg) ---
            TextField(
              controller: _weightController,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              decoration: const InputDecoration(
                labelText: 'Cân nặng (kg)',
                hintText: 'VD: 100',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 30),

            // --- Nút Tính BMI ---
            ElevatedButton(
              onPressed: _calculateBmi,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.teal, // Màu nền
                padding: const EdgeInsets.symmetric(vertical: 15),
              ),
              child: const Text(
                'Tính BMI',
                style: TextStyle(fontSize: 18, color: Colors.white),
              ),
            ),
            const SizedBox(height: 30),
            
            // --- Kết quả BMI ---
            Card(
              elevation: 4,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Chỉ số BMI:',
                      style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.teal),
                    ),
                    Text(
                      _bmiResult > 0 ? '${_bmiResult.toStringAsFixed(2)}' : '---',
                      style: const TextStyle(fontSize: 36, fontWeight: FontWeight.bold, color: Colors.redAccent),
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      'Phân loại:',
                      style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.teal),
                    ),
                    Text(
                      _bmiClassification,
                      style: const TextStyle(fontSize: 24, fontStyle: FontStyle.italic, color: Colors.black87),
                    ),
                  ],
                ),
              ),
            ),
            
            const SizedBox(height: 30),
            
            // --- Bảng Phân loại (theo hình ảnh) ---
            const Text(
              'Bảng Phân loại BMI',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            _buildClassificationTable(),
          ],
        ),
      ),
    );
  }

  // --- Widget Bảng Phân loại ---
  Widget _buildClassificationTable() {
    return Table(
      border: TableBorder.all(color: Colors.grey.shade400),
      columnWidths: const {
        0: FlexColumnWidth(1.5),
        1: FlexColumnWidth(1.0),
      },
      children: [
        // Hàng Tiêu đề
        TableRow(
          decoration: BoxDecoration(color: Colors.teal.shade100),
          children: [
            _buildTableCell('Phân loại', isHeader: true),
            _buildTableCell('Khoảng BMI', isHeader: true),
          ],
        ),
        // Các hàng dữ liệu
        _buildDataRow('Thiếu cân', '< 18.5'),
        _buildDataRow('Bình thường', '18.5 – 24.9'),
        _buildDataRow('Thừa cân', '25 – 29.9'),
        _buildDataRow('Béo phì', '≥ 30'),
      ],
    );
  }

  // --- Hàm hỗ trợ tạo Hàng dữ liệu ---
  TableRow _buildDataRow(String classification, String range) {
    return TableRow(
      children: [
        _buildTableCell(classification),
        _buildTableCell(range),
      ],
    );
  }

  // --- Hàm hỗ trợ tạo Ô trong Bảng ---
  static Widget _buildTableCell(String text, {bool isHeader = false}) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Text(
        text,
        style: TextStyle(
          fontWeight: isHeader ? FontWeight.bold : FontWeight.normal,
          fontSize: 16,
        ),
        textAlign: isHeader ? TextAlign.center : TextAlign.left,
      ),
    );
  }
}
