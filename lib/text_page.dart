import 'package:flutter/material.dart';

class TextPage extends StatelessWidget {
  const TextPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("My Appbar"),
        backgroundColor:  Colors.pinkAccent,
        foregroundColor: Colors.white,

        // leading: Icon(Icons.home),
        actions: [
          IconButton(icon: const Icon(Icons.edit), onPressed: () {}),

          IconButton(icon: const Icon(Icons.settings), onPressed: () {}),
        ],
        
      ),

      body: Center(
        child: Text("I love My Country"),
      ),
    );
  }
}