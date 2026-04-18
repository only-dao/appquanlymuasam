import '../models/day_model.dart';
import '../models/item_model.dart';

class ItemModel {
  int? id;
  int dayId;
  String name;
  double price;
  int quantity;
  int isDone;

  ItemModel({
    this.id,
    required this.dayId,
    required this.name,
    required this.price,
    required this.quantity,
    this.isDone = 0,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'dayId': dayId,
      'name': name,
      'price': price,
      'quantity': quantity,
      'isDone': isDone,
    };
  }

  factory ItemModel.fromMap(Map<String, dynamic> map) {
    return ItemModel(
      id: map['id'],
      dayId: map['dayId'],
      name: map['name'],
      price: map['price'],
      quantity: map['quantity'],
      isDone: map['isDone'],
    );
  }
}