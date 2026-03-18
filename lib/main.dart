import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const BusinessCardPage(),
    );
  }
}

class BusinessCardPage extends StatelessWidget {
  const BusinessCardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Card(
          elevation: 5,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
          child: Container(
            width: 500,
            height: 250,
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const CircleAvatar(
                  radius: 40,
                  backgroundImage: NetworkImage(
                    "https://image.tmdb.org/t/p/original/zsEvEcdY40alcaPd3cBtr6ouD30.jpg",
                  ),
                ),
                const SizedBox(height: 15),
                const Text(
                  "Shrek Mecânica",
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const Text(
                  "Mecânico",
                  style: TextStyle(
                    color: Colors.grey,
                  ),
                ),
                Row(
                  children: const [
                    Icon(Icons.email, size: 18),
                    SizedBox(width: 10),
                    Text("shrekmecanica@email.com"),
                  ],
                ),
                const SizedBox(height: 8),
                Row(
                  children: const [
                    Icon(Icons.phone, size: 18),
                    SizedBox(width: 10),
                    Text("+55 47 96969-6969"),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
} 