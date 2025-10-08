import 'package:flutter/material.dart';

class HelloStateless extends StatelessWidget {
  const HelloStateless({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Hello (Stateless)')),
      body: const Center(child: Text('Hello World')),
    );
  }
}


