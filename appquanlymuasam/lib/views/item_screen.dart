import 'package:flutter/material.dart';
import '../models/day_model.dart';
import '../models/item_model.dart';
import '../database/db_helper.dart';

class ItemScreen extends StatefulWidget {
  final DayModel day;
  const ItemScreen({super.key, required this.day});

  @override
  State<ItemScreen> createState() => _ItemScreenState();
}

class _ItemScreenState extends State<ItemScreen> {
  List<ItemModel> items = [];

  @override
  void initState() {
    super.initState();
    loadItems();
  }

  Future<void> loadItems() async {
    final data = await DBHelper.instance.getItems(widget.day.id!);
    setState(() => items = data);
  }

  void showDialogItem({ItemModel? item}) {
    final name = TextEditingController(text: item?.name ?? "");
    final qty = TextEditingController(text: item?.quantity.toString() ?? "");
    final price = TextEditingController(text: item?.price.toString() ?? "");

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(item == null ? "Thêm sản phẩm" : "Sửa sản phẩm"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(controller: name, decoration: const InputDecoration(labelText: "Tên")),
            TextField(controller: qty, decoration: const InputDecoration(labelText: "Số lượng")),
            TextField(controller: price, decoration: const InputDecoration(labelText: "Giá")),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () async {
              if (item == null) {
                await DBHelper.instance.insertItem(
                  ItemModel(
                    dayId: widget.day.id!,
                    name: name.text,
                    quantity: int.parse(qty.text),
                    price: double.parse(price.text),
                  ),
                );
              } else {
                await DBHelper.instance.updateItem(
                  ItemModel(
                    id: item.id,
                    dayId: widget.day.id!,
                    name: name.text,
                    quantity: int.parse(qty.text),
                    price: double.parse(price.text),
                  ),
                );
              }

              Navigator.pop(context);
              loadItems();
            },
            child: const Text("Lưu"),
          )
        ],
      ),
    );
  }

  double total() {
    double t = 0;
    for (var i in items) {
      t += i.price * i.quantity;
    }
    return t;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.day.date)),

      floatingActionButton: FloatingActionButton(
        onPressed: () => showDialogItem(),
        child: const Icon(Icons.add),
      ),

      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: items.length,
              itemBuilder: (_, i) {
                final item = items[i];

                return Card(
                  child: ListTile(
                    title: Text(item.name),
                    subtitle: Text("SL: ${item.quantity} | ${item.price}"),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.edit),
                          onPressed: () => showDialogItem(item: item),
                        ),
                        IconButton(
                          icon: const Icon(Icons.delete),
                          onPressed: () async {
                            await DBHelper.instance.deleteItem(item.id!);
                            loadItems();
                          },
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),

          Container(
            padding: const EdgeInsets.all(16),
            color: Colors.blue,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text("Tổng tiền", style: TextStyle(color: Colors.white)),
                Text("${total()} đ", style: const TextStyle(color: Colors.white)),
              ],
            ),
          )
        ],
      ),
    );
  }
}