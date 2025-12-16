import 'package:flutter/material.dart';
import 'BMI.dart';
import 'api.dart';
import 'my_product.dart';
import 'feedback_app.dart';
import 'login_form.dart';
import 'register_form.dart';
import 'screens/news_list_screen.dart';
import 'loginprofile/login_page.dart';
import 'home_page.dart';
import 'screens/news_detail_screen.dart';
void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Bài tập Flutter',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const HomePage(), 
    );
  }
}