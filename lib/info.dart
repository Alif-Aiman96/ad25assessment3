import 'package:flutter/material.dart';

class MyInfoPage extends StatelessWidget {
  const MyInfoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        iconTheme: IconThemeData(color: Colors.blueAccent),
        title: Text("My Info", style: TextStyle(color: Colors.brown),),
        backgroundColor: Color(0xFFC7E1B4),
        centerTitle: true,
      ),
    );
  }
}

