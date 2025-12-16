import 'package:flutter/material.dart';

class FeedbackApp extends StatefulWidget {
  const FeedbackApp({super.key});

  @override
  State<FeedbackApp> createState() => _FeedbackAppState();
}

class _FeedbackAppState extends State<FeedbackApp> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Feedback Form',
      theme: ThemeData(
        primarySwatch: Colors.red,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      home: FeedbackScreen(),
    );
  }
}

class FeedbackScreen extends StatefulWidget {
  @override
  _FeedbackScreenState createState() => _FeedbackScreenState();
}

class _FeedbackScreenState extends State<FeedbackScreen> {
  // GlobalKey để quản lý và xác thực Form
  final _formKey = GlobalKey<FormState>();

  // Controllers để lấy dữ liệu từ các trường nhập liệu
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _contentController = TextEditingController();

  // Danh sách các giá trị sao có thể chọn (từ 1 đến 5)
  final List<int> _starRatings = [1, 2, 3, 4, 5];
  
  // Biến lưu trữ giá trị đánh giá sao hiện tại
  int? _rating; // Đặt là nullable để có thể bắt lỗi khi chưa chọn

  // Biến hiển thị thông báo kết quả
  String _submitMessage = '';

  // Hàm xử lý khi nút Gửi được nhấn
  void _submitFeedback() {
    // Kiểm tra xem Form có hợp lệ không
    if (_formKey.currentState!.validate()) {
      // Nếu Form hợp lệ, in hoặc xử lý dữ liệu
      final name = _nameController.text;
      final content = _contentController.text;

      // Cập nhật thông báo kết quả
      setState(() {
        _submitMessage =
            '✅ Phản hồi đã được gửi:\nHọ tên: $name\nĐánh giá: ${_rating.toString()} sao\nNội dung: $content';
      });

      // (Tùy chọn) Xóa nội dung form sau khi gửi
      _nameController.clear();
      _contentController.clear();
      setState(() {
        _rating = null; // Đặt lại về chưa chọn
      });

      // Hiển thị thông báo thành công
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Cảm ơn bạn đã gửi phản hồi!')),
      );
    } else {
      setState(() {
        _submitMessage = '⚠️ Vui lòng điền đầy đủ các trường bắt buộc.';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Bài tập: Gửi Phản hồi (Dropdown)'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Form(
          key: _formKey, // Gắn GlobalKey vào Form
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              // 1. Trường Họ tên
              TextFormField(
                controller: _nameController,
decoration: InputDecoration(
                  labelText: 'Họ tên',
                  icon: Icon(Icons.person),
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Vui lòng nhập họ tên.';
                  }
                  return null;
                },
              ),
              SizedBox(height: 20.0),

              // 2. Trường Đánh giá sao (Rating) sử dụng DropdownButtonFormField
              DropdownButtonFormField<int>(
                value: _rating, // Giá trị hiện tại
                hint: Text('Đánh giá (1-5 sao)'), // Gợi ý khi chưa chọn
                decoration: InputDecoration(
                  icon: Icon(Icons.star),
                  border: OutlineInputBorder(),
                ),
                items: _starRatings.map((int star) {
                  return DropdownMenuItem<int>(
                    value: star,
                    child: Text('$star sao'),
                  );
                }).toList(),
                onChanged: (int? newValue) {
                  setState(() {
                    _rating = newValue;
                  });
                },
                validator: (value) {
                  if (value == null) {
                    return 'Vui lòng chọn số sao đánh giá.';
                  }
                  return null;
                },
              ),
              SizedBox(height: 20.0),

              // 3. Trường Nội dung góp ý
              TextFormField(
                controller: _contentController,
                maxLines: 4, 
                decoration: InputDecoration(
                  labelText: 'Nội dung góp ý',
                  icon: Icon(Icons.comment),
                  border: OutlineInputBorder(),
                  alignLabelWithHint: true,
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Vui lòng nhập nội dung góp ý.';
                  }
                  return null;
                },
              ),
              SizedBox(height: 30.0),

              // 4. Nút Gửi phản hồi
              ElevatedButton.icon(
                onPressed: _submitFeedback,
                icon: Icon(Icons.send),
                label: Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Text(
                    'GỬI PHẢN HỒI',
                    style: TextStyle(fontSize: 18),
                  ),
                ),
              ),
              SizedBox(height: 30.0),

              // 5. Hiển thị kết quả
              Text(
                _submitMessage,
                style: TextStyle(fontSize: 16, color: Colors.blueGrey),
              ),
            ],
          ),
        ),
      ),
    );
  }
}