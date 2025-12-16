import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'login_page.dart'; 

class ProfilePage extends StatefulWidget {
  final String token;

  const ProfilePage({super.key, required this.token});

  @override
  _ProfilePageState createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  Map<String, dynamic>? userData;
  bool dataLoaded = false;

  Future<void> getProfile() async {
  final url = Uri.parse(
    "https://corsproxy.io/?https://dummyjson.com/auth/me"
  );

  try {
    final response = await http.get(
      url,
      headers: {
        "Authorization": "Bearer ${widget.token}",
      },
    );

    if (response.statusCode == 200) {
      if (mounted) {
        setState(() {
          userData = jsonDecode(response.body);
          dataLoaded = true;
        });
      }
    } else if (response.statusCode == 401) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Phiên đăng nhập đã hết hạn. Vui lòng đăng nhập lại."),
          ),
        );
        _logout();
      }
    }
  } catch (e) {
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Không thể tải Profile (CORS / Network error)"),
        ),
      );
    }
  }
}

  
  void _logout() {
    // 3. Đăng xuất: Quay về LoginPage và XÓA mọi màn hình trước đó
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => const LoginPage()),
      (route) => false,
    );
  }

  @override
  void initState() {
    super.initState();
    getProfile();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Thông tin cá nhân"),
        actions: [
          IconButton(
            onPressed: _logout,
            icon: const Icon(Icons.logout),
            tooltip: "Logout",
          )
        ],
      ),
      body: dataLoaded == false
          // Hiển thị vòng xoay tải khi đang chờ dữ liệu Profile
          ? const Center(child: CircularProgressIndicator()) 
          : Padding(
              padding: const EdgeInsets.all(20),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    // Avatar
                    CircleAvatar(
                      radius: 50,
                      backgroundImage: NetworkImage(userData!["image"] ?? 'https://i.imgur.com/LhP7O0L.png'),
                    ),
                    const SizedBox(height: 10),
                    // Tên người dùng
                    Text(
                      "${userData!["firstName"]} ${userData!["lastName"]}",
                      style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                    ),
                    // Username
                    Text(
                      "@${userData!["username"]}",
                      style: const TextStyle(fontSize: 16, color: Colors.grey),
                    ),
                    const SizedBox(height: 30),

                    // Thông tin chi tiết
                    const Align(
                      alignment: Alignment.centerLeft,
                      child: Text("Thông tin chi tiết", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                    ),
                    const Divider(),
                    
                    // Hiển thị các mục thông tin
                    _buildProfileItem(context, Icons.badge, "ID", userData!["id"].toString()),
                    _buildProfileItem(context, Icons.email, "Email", userData!["email"]),
                    _buildProfileItem(context, Icons.phone, "Số điện thoại", userData!["phone"]),
                    _buildProfileItem(context, Icons.cake, "Ngày sinh", userData!["birthDate"]),
                    // Tính tuổi (nếu có)
                    // _buildProfileItem(context, Icons.calendar_today, "Tuổi", (DateTime.now().year - DateTime.parse(userData!["birthDate"]).year).toString()), 
                  ],
                ),
              ),
            ),
    );
  }
  
  Widget _buildProfileItem(BuildContext context, IconData icon, String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: Colors.blueGrey, size: 24),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                Text(value, style: const TextStyle(fontSize: 16)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}