import 'package:sqlite3/sqlite3.dart';
import 'package:dart_bd/DataBase/Models/Order.dart';

class OrderRepo {
  final Database _sqlite;

  OrderRepo(this._sqlite);

  Order? getByID(int id) {
    final res = _sqlite.select("SELECT * FROM Orders WHERE order_ID = ?;", [id]);
    if (res.isEmpty) return null;
    return Order.fromMap(res.first);
  }

  void insert(Order o) {
    final data = o.toMap();
    _sqlite.execute(
      "INSERT INTO Orders (order_ID, [user_ID], totalPrice) VALUES (?, ?, ?);", 
      [data['id'], data['user_id'], data['total_price'] ]
    );
  }

  void update(Order o) {
    final data = o.toMap();
    _sqlite.execute(
      "UPDATE Orders SET [user_ID] = ?, totalPrice = ? WHERE order_ID = ?;", 
      [data['user_id'], data['total_price'], data['id']]
    );
  }

  void delete(int id) {
    _sqlite.execute("DELETE FROM Orders WHERE order_ID = ?;", [id]);
  }
}
