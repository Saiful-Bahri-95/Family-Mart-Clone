import 'package:flutter/material.dart';

/// ================== ORDERS PAGE ==================
class OrderPage extends StatelessWidget {
  const OrderPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            elevation: 2,
            margin: const EdgeInsets.only(bottom: 16),
            child: ListTile(
              leading: const Icon(Icons.receipt_long, color: Colors.green),
              title: const Text("Order #123456"),
              subtitle: const Text("Selesai • Rp 50.000"),
              trailing: TextButton(
                onPressed: () {},
                child: const Text("Review"),
              ),
            ),
          ),
          Card(
            elevation: 2,
            margin: const EdgeInsets.only(bottom: 16),
            child: ListTile(
              leading: const Icon(Icons.receipt_long, color: Colors.green),
              title: const Text("Order #654321"),
              subtitle: const Text("Diproses • Rp 75.000"),
              trailing: const Text(
                "Menunggu",
                style: TextStyle(color: Colors.orange),
              ),
            ),
          ),
        ],
      ),
    );
  }
}