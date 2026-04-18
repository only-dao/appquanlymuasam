import '../models/day_model.dart';
import '../models/item_model.dart';
class DayModel {
  int? id;
  String date;

  DayModel({this.id, required this.date});

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'date': date,
    };
  }

  factory DayModel.fromMap(Map<String, dynamic> map) {
    return DayModel(
      id: map['id'],
      date: map['date'],
    );
  }
}