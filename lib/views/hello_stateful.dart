import 'package:flutter/material.dart';

class HelloStateful extends StatefulWidget {
  const HelloStateful({super.key});

  @override
  State<HelloStateful> createState() => _HelloStatefulState();
}

class _HelloStatefulState extends State<HelloStateful> {
  int _counter = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Hello (Stateful)')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('Hello World'),
            const SizedBox(height: 12),
            Text('Count: \\$_counter', style: const TextStyle(fontSize: 18)),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => setState(() => _counter++),
        child: const Icon(Icons.add),
      ),
    );
  }
}


