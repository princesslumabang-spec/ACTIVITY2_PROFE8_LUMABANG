import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class OrdersView extends StatelessWidget {
  const OrdersView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Orders")),
      body: Center(
        child: CupertinoButton.filled(
          onPressed: () {
            showCupertinoDialog(
              context: context,
              builder: (context) => CupertinoAlertDialog(
                title: const Text("Order Confirmed"),
                content: const Text("Your water order has been placed."),
                actions: [
                  CupertinoDialogAction(
                    child: const Text("OK"),
                    onPressed: () => Navigator.pop(context),
                  )
                ],
              ),
            );
          },
          child: const Text("Confirm Order (iOS Style)"),
        ),
      ),
    );
  }
}
