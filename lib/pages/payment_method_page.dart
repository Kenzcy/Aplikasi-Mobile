import 'package:flutter/material.dart';

class PaymentMethodPage extends StatelessWidget {
  const PaymentMethodPage({super.key});

  @override
  Widget build(BuildContext context) {
    final methods = ['Credit Card', 'Bank Transfer', 'GoPay', 'OVO', 'Cash'];

    return Scaffold(
      appBar: AppBar(title: const Text('Select Payment Method')),
      body: ListView.builder(
        itemCount: methods.length,
        itemBuilder: (context, index) {
          return ListTile(
            title: Text(methods[index]),
            onTap: () {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('${methods[index]} selected')),
              );
              Navigator.pop(context);
            },
          );
        },
      ),
    );
  }
}