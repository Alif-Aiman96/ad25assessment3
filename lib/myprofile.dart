import 'package:flutter/material.dart';

      class MyProfilePage extends StatelessWidget {
      const MyProfilePage({super.key});

      @override
      Widget build(BuildContext context) {
      return Scaffold(
      appBar: AppBar(
      iconTheme: const IconThemeData(color: Colors.blueAccent),
      title: const Text(
      "My Profile",
      style: TextStyle(color: Colors.brown),
      ),
      backgroundColor: const Color(0xFFC7E1B4),
      centerTitle: true,
      ),
      body: Column(
      children: [
        Container(
          margin: const EdgeInsets.all(20),
          child: Center(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: Image.asset(
                'assets/Grand blue Season 2 Wallpaper.jpg',
                fit: BoxFit.cover,
                width: 250,  // decrease width
                height: 250, // keep height as you want
              ),
            ),
          ),
        ),

        const SizedBox(height: 10),
          Card(
            color: const Color(0x7C990DDC),
            child: Padding(
              padding: const EdgeInsets.all(10.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text("Name: MUHAMAD ALIF AIMAN BIN AZMI",
                      style: TextStyle(fontSize: 18)),
                  SizedBox(height: 10),
                  Text("ID Number: DFI2401016",
                      style: TextStyle(fontSize: 18)),
                  SizedBox(height: 10),
                  Text("Email: aiman958794@gmail.com",
                      style: TextStyle(fontSize: 18)),
                  SizedBox(height: 10),
                  Text("Phone: 018-3169310",
                      style: TextStyle(fontSize: 18)),
                ],
              ),
            ),
          ),
        ],
      ),

    );
  }
}

