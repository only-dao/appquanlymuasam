import '../database/db_helper.dart';
import '../models/item_model.dart';

class ShoppingController {
  final DBHelper _dbHelper = DBHelper.instance;

  // Lấy danh sách item theo ngày
  Future<List<ItemModel>> getItems(int dayId) async {
    return await _dbHelper.getItems(dayId); // ✅ sửa ở đây
  }

  // Thêm item
  Future<int> addItem(ItemModel item) async {
    return await _dbHelper.insertItem(item);
  }

  // Xóa item
  Future<int> deleteItem(int id) async {
    return await _dbHelper.deleteItem(id);
  }

  // Cập nhật item
  Future<int> updateItem(ItemModel item) async {
    return await _dbHelper.updateItem(item);
  }
}