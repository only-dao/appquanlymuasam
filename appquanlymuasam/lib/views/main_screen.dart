import 'package:flutter/material.dart';
import 'home_screen.dart';
import 'market_screen.dart';
import 'stats_screen.dart';
import 'about_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int index = 0;

  final screens = const [
    HomeScreen(),
    MarketScreen(),
    StatsScreen(),
    AboutScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: screens[index],

      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.green, // 🎨 đổi màu nền ở đây
        selectedItemColor: Colors.blue, // icon được chọn
        unselectedItemColor: Colors.grey, // icon chưa chọn
        currentIndex: index,
        onTap: (i) => setState(() => index = i),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Trang chủ"),
          BottomNavigationBarItem(icon: Icon(Icons.price_change), label: "Giá"),
          BottomNavigationBarItem(icon: Icon(Icons.bar_chart), label: "Thống kê"),
          BottomNavigationBarItem(icon: Icon(Icons.info), label: "About"),
        ],
      ),
    );
  }
}