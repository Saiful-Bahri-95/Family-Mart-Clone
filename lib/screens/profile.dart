import 'package:flutter/material.dart';

/// ================== PROFILE PAGE ==================
class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(24),
            color: Colors.green,
            width: double.infinity,
            child: Column(
              children: const [
                CircleAvatar(
                  radius: 40,
                  backgroundImage: NetworkImage(
                      "https://i.pravatar.cc/150?img=3"), // foto profil dummy
                ),
                SizedBox(height: 12),
                Text("Saiful Bahri",
                    style: TextStyle(fontSize: 18, color: Colors.white)),
                Text("0812-3456-7890",
                    style: TextStyle(color: Colors.white70)),
              ],
            ),
          ),
          ListTile(
            leading: const Icon(Icons.card_giftcard),
            title: const Text("Voucher Saya"),
            onTap: () {},
          ),
          ListTile(
            leading: const Icon(Icons.store),
            title: const Text("Toko Favorit"),
            onTap: () {},
          ),
          ListTile(
            leading: const Icon(Icons.payment),
            title: const Text("Metode Pembayaran"),
            onTap: () {},
          ),
          ListTile(
            leading: const Icon(Icons.logout, color: Colors.red),
            title: const Text("Keluar"),
            onTap: () {},
          ),
        ],
      ),
    );
  }
}
