import 'package:flutter/material.dart';

class ChangeColorApp extends StatefulWidget {
  const ChangeColorApp({super.key});

  @override
  State<ChangeColorApp> createState() => _ChangeColorAppState();
}

class _ChangeColorAppState extends State<ChangeColorApp> {
  late Color currentColor = Colors.purple;
  
  @override
  void initState() {
    super.initState();                           
    currentColor = Colors.purple;
  }

  void changeColor(){
    setState(() {
      currentColor = Colors.orange;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: myAppBar(), body: myBody());
  }

  myBody() {
    return Column(
      children: [
        Text("Màu sắc hiện tại"),
        Text("Tím", style: TextStyle(color: currentColor, fontSize:30 )), 
        Row(
          children: [
            ElevatedButton.icon(onPressed: changeColor, label: Text("Đổi màu")),
            ElevatedButton.icon(onPressed: null, label: Text("Rest")),
          ],
        ),
      ],
    );
  }

  myAppBar() {
    return AppBar(
      title: Text("Ứng dụng đổi màu"),
      backgroundColor: Colors.green,
      foregroundColor: Colors.white,
      centerTitle: true,
    );
  }
}