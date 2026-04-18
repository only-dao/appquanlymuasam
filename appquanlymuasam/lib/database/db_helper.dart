import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/day_model.dart';
import '../models/item_model.dart';

class DBHelper {
  static final DBHelper instance = DBHelper._init();
  static Database? _database;

  DBHelper._init();

  // Lấy database
  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('shopping.db');
    return _database!;
  }

  // Khởi tạo DB
  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);

    return await openDatabase(
      path,
      version: 1,
      onCreate: _createDB,
    );
  }

  // Tạo bảng
  Future _createDB(Database db, int version) async {
    // Bảng ngày
    await db.execute('''
      CREATE TABLE days (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        date TEXT
      )
    ''');

    // Bảng sản phẩm
    await db.execute('''
      CREATE TABLE items (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        dayId INTEGER,
        name TEXT,
        price REAL,
        quantity INTEGER,
        isDone INTEGER DEFAULT 0
      )
    ''');
  }

  // ================= DAY =================

  Future<int> insertDay(DayModel day) async {
    final db = await database;
    return await db.insert('days', day.toMap());
  }

  Future<List<DayModel>> getDays() async {
    final db = await database;
    final result = await db.query('days');
    return result.map((e) => DayModel.fromMap(e)).toList();
  }

  Future deleteDay(int id) async {
    final db = await database;
    await db.delete('days', where: 'id = ?', whereArgs: [id]);
  }

  // ================= ITEM =================

  Future<int> insertItem(ItemModel item) async {
    final db = await database;
    return await db.insert('items', item.toMap());
  }

  Future<List<ItemModel>> getItems(int dayId) async {
    final db = await database;
    final result =
    await db.query('items', where: 'dayId = ?', whereArgs: [dayId]);

    return result.map((e) => ItemModel.fromMap(e)).toList();
  }

  Future updateItem(ItemModel item) async {
    final db = await database;
    await db.update(
      'items',
      item.toMap(),
      where: 'id = ?',
      whereArgs: [item.id],
    );
  }

  Future deleteItem(int id) async {
    final db = await database;
    await db.delete('items', where: 'id = ?', whereArgs: [id]);
  }

  // ================= STATS =================

  // 🔥 Lấy tất cả sản phẩm (cho thống kê)
  Future<List<Map<String, dynamic>>> getAllItems() async {
    final db = await database;
    return await db.query('items');
  }

  // 🔥 Tổng tiền toàn bộ
  Future<double> getTotalMoney() async {
    final db = await database;
    final result = await db.rawQuery('''
      SELECT SUM(price * quantity) as total FROM items
    ''');

    return result.first['total'] == null
        ? 0
        : (result.first['total'] as num).toDouble();
  }

  // 🔥 Tổng số lượng sản phẩm
  Future<int> getTotalQuantity() async {
    final db = await database;
    final result = await db.rawQuery('''
      SELECT SUM(quantity) as totalQty FROM items
    ''');

    return result.first['totalQty'] == null
        ? 0
        : (result.first['totalQty'] as num).toInt();
  }
}