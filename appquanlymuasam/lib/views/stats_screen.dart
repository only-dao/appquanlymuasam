import 'package:flutter/material.dart';
import '../database/db_helper.dart';

class StatsScreen extends StatefulWidget {
  const StatsScreen({super.key});

  @override
  State<StatsScreen> createState() => _StatsScreenState();
}

class _StatsScreenState extends State<StatsScreen> {
  int totalItems = 0;
  double totalMoney = 0;

  @override
  void initState() {
    super.initState();
    loadStats();
  }

  Future<void> loadStats() async {
    final data = await DBHelper.instance.getAllItems();

    int count = data.length;
    double money = 0;

    for (var item in data) {
      // 🔥 FIX Ở ĐÂY
      double price = (item['price'] ?? 0).toDouble();
      int quantity = item['quantity'] ?? 0;

      money += price * quantity;
    }

    setState(() {
      totalItems = count;
      totalMoney = money;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Thống kê")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("Tổng sản phẩm: $totalItems"),
            Text("Tổng tiền: $totalMoney đ"),
          ],
        ),
      ),
    );
  }
}