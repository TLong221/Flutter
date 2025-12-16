import 'package:flutter/material.dart';
import 'my_product.dart';
import 'BMI.dart';
import 'login_form.dart';
import 'bt.dart';
import 'feedback_app.dart';
import 'register_form.dart';
import 'screens/news_list_screen.dart';
import 'loginprofile/login_page.dart';
import 'Guildtolayout.dart';
import 'color.dart';
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Danh sách bài")),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(color: Colors.blue),
              child: Text(
                "BÀI TẬP FLUTTER",
                style: TextStyle(color: Colors.white, fontSize: 20),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.login),
              title: const Text("Bài 1: BT"),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const MyApp()),
                );
              },
            ),

            ListTile(
              leading: const Icon(Icons.login),
              title: const Text("Bài 2: BMI"),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const BmiCalculatorApp()),
                );
              },
            ),

            ListTile(
              leading: const Icon(Icons.login),
              title: const Text("Bài 3: Login"),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const LoginForm()),
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.login),
              title: const Text("Bài 4: Feedback"),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const FeedbackApp()),
                );
              },
            ),
             ListTile(
              leading: const Icon(Icons.login),
              title: const Text("Bài 5: MyProduct"),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const MyProduct()),
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.login),
              title: const Text("Bài 6: Register"),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const HomePage1()),
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.login),
              title: const Text("Bài 7: Newslist"),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const NewsListScreen()),
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.login),
              title: const Text("Bài 8: loginpage"),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const LoginPage()),
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.login),
              title: const Text("Bài 9: Guildtolayout"),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const HomePage2()),
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.login),
              title: const Text("Bài 10: color"),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const ChangeColorApp()),
                );
              },
            ),
            
          ],
        ),
      ),
      body: const Center(
        child: Text(
          "Chọn bài trong Drawer",
          style: TextStyle(fontSize: 18),
        ),
      ),
    );
  }
}
