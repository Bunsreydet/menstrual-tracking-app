import 'package:flutter/material.dart';

class Homepage extends StatelessWidget {
  const Homepage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text('Tracker', style: TextStyle(color: Colors.white)),
        backgroundColor: const Color(0xFFF875AA)
      ),
      backgroundColor: Colors.pinkAccent,
    );
  }
}