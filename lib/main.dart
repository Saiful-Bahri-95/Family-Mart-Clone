import 'package:family_mart_apps/screens/home_page.dart';
import 'package:family_mart_apps/screens/order_page.dart';
import 'package:family_mart_apps/screens/profile.dart';
import 'package:flutter/material.dart';
import 'package:convex_bottom_bar/convex_bottom_bar.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.green),
      home: const FamilyMartApp(),
    );
  }
}

class FamilyMartApp extends StatefulWidget {
  const FamilyMartApp({super.key});

  @override
  State<FamilyMartApp> createState() => _FamilyMartAppState();
}

class _FamilyMartAppState extends State<FamilyMartApp> {
  int _selectedIndex = 0;

  final List<Widget> _pages = const [HomePage(), OrderPage(), ProfilePage()];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_selectedIndex],
      bottomNavigationBar: ConvexAppBar(
        style: TabStyle.reactCircle, // efek melengkung menonjol ke atas
        backgroundColor: const Color.fromARGB(232, 9, 153, 224),
        activeColor: const Color.fromARGB(255, 246, 245, 246),
        color: Colors.grey,
        items: const [
          TabItem(icon: Icons.home, title: 'Home'),
          TabItem(icon: Icons.list_alt, title: 'My Order'),
          TabItem(icon: Icons.person, title: 'Me'),
        ],
        initialActiveIndex: _selectedIndex,
        onTap: (int index) {
          setState(() {
            _selectedIndex = index;
          });
        },
      ),
    );
  }
}
