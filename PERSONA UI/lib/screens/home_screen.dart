import 'package:flutter/material.dart';
import '../data/experts.dart';
import 'chat_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xff14001f),
      appBar: AppBar(
        title: const Text("💗 AI Expert System"),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(20),
        itemCount: experts.length,
        itemBuilder: (context, index) {
          final exp = experts[index];

          return Container(
            margin: const EdgeInsets.only(bottom: 18),
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(24),
              gradient: const LinearGradient(
                colors: [
                  Color(0xffFF4FA3),
                  Color(0xffFF89C7),
                  Color(0xffFFC1E3),
                ],
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.pink.withOpacity(0.4),
                  blurRadius: 20,
                  offset: const Offset(0, 10),
                )
              ],
            ),
            child: ListTile(
              title: Text(
                exp["title"]!,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                ),
              ),
              trailing: const Icon(Icons.chat_bubble, color: Colors.white),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => ChatScreen(
                      role: exp["role"]!,
                      title: exp["title"]!,
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
