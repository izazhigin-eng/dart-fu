import 'package:sqlite3/sqlite3.dart';
import 'package:dart_bd/DataBase/Models/TableOrder.dart';

class TableOrderRepo {
  final Database _sqlite;

  TableOrderRepo(this._sqlite);

  TableOrder? getByID(int id) {
    final res = _sqlite.select("SELECT * FROM TableOrders WHERE table_ID = ?;", [id]);
    if (res.isEmpty) return null;
    return TableOrder.fromMap(res.first);
  }

  void insert(TableOrder to) {
    final data = to.toMap();
    _sqlite.execute(
      "INSERT INTO TableOrders (table_ID, [tableName], [user_ID]) VALUES (?, ?, ?);", 
      [data['id'], data['name'], data['user_id'] ?? DateTime.now().toIso8601String()]
    );
  }

  void update(TableOrder to) {
    final data = to.toMap();
    _sqlite.execute(
      "UPDATE TableOrders SET [tableName] = ?, [user_ID] = ? WHERE table_ID = ?;", 
      [data['name'], data['user_id'] ?? DateTime.now().toIso8601String(), data['id']]
    );
  }

  void delete(int id) {
    _sqlite.execute("DELETE FROM TableOrders WHERE table_ID = ?;", [id]);
  }
}
