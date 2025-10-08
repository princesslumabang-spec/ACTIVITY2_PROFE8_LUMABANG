import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class OrdersHybridView extends StatelessWidget {
  const OrdersHybridView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Orders (Material + Cupertino)')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () {
                showDialog(
                  context: context,
                  builder: (_) => AlertDialog(
                    title: const Text('Material Dialog'),
                    content: const Text('This is a Material dialog.'),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: const Text('OK'),
                      )
                    ],
                  ),
                );
              },
              child: const Text('Show Material Dialog'),
            ),
            const SizedBox(height: 16),
            CupertinoButton.filled(
              onPressed: () {
                showCupertinoDialog(
                  context: context,
                  builder: (_) => CupertinoAlertDialog(
                    title: const Text('Cupertino Dialog'),
                    content: const Text('This is a Cupertino dialog.'),
                    actions: [
                      CupertinoDialogAction(
                        onPressed: () => Navigator.pop(context),
                        child: const Text('OK'),
                      )
                    ],
                  ),
                );
              },
              child: const Text('Show Cupertino Dialog'),
            ),
          ],
        ),
      ),
    );
  }
}


