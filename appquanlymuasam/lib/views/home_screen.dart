import 'package:flutter/material.dart';
import '../models/day_model.dart';
import '../database/db_helper.dart';
import 'item_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<DayModel> days = [];

  @override
  void initState() {
    super.initState();
    loadDays();
  }

  // Load dữ liệu từ SQLite
  Future<void> loadDays() async {
    final data = await DBHelper.instance.getDays();
    setState(() {
      days = data;
    });
  }

  // Thêm ngày mới
  void addDay() async {
    DateTime now = DateTime.now();
    String date = "${now.day}/${now.month}/${now.year}";

    await DBHelper.instance.insertDay(
      DayModel(date: date), // ✅ đúng field
    );

    loadDays();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Quản lý mua sắm"),
        centerTitle: true,
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: addDay,
        backgroundColor: Colors.blue,
        child: const Icon(Icons.add),
      ),

      body: days.isEmpty
          ? const Center(
        child: Text(
          "Chưa có ngày nào\nBấm + để thêm",
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 16),
        ),
      )
          : GridView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: days.length,
        gridDelegate:
        const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3, // 3 cột = 9 ô đẹp
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
          childAspectRatio: 1,
        ),
        itemBuilder: (context, index) {
          final day = days[index];

          return GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => ItemScreen(day: day),
                ),
              ).then((_) => loadDays()); // refresh khi quay lại
            },
            child: Container(
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Colors.blue, Colors.indigo],
                ),
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black26,
                    blurRadius: 4,
                    offset: Offset(2, 2),
                  )
                ],
              ),
              child: Center(
                child: Text(
                  day.date, // ✅ dùng đúng field
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}