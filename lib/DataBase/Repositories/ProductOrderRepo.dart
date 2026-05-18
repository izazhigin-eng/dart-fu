import 'package:sqlite3/sqlite3.dart';
import 'package:dart_bd/DataBase/Models/ProductOrder.dart';

class ProductOrderRepo {
  final Database _sqlite;

  ProductOrderRepo(this._sqlite);

  ProductOrder? getByID(int id) {
    final res = _sqlite.select("SELECT * FROM ProductOrders WHERE order_ID = ?;", [id]);
    if (res.isEmpty) return null;
    return ProductOrder.fromMap(res.first);
  }

  void insert(ProductOrder po) {
    final data = po.toMap();
    _sqlite.execute(
      "INSERT INTO ProductOrders (order_ID, product_ID, [count]) VALUES (?, ?, ?);", 
      [data['id'], data['product_id'], data['count']]
    );
  }

  void update(ProductOrder po) {
    final data = po.toMap();
    _sqlite.execute(
      "UPDATE ProductOrders SET product_ID = ?, [count] = ? WHERE order_ID = ?;", 
      [data['product_id'], data['count'], data['id']]
    );
  }

  void delete(int id) {
    _sqlite.execute("DELETE FROM ProductOrders WHERE order_ID = ?;", [id]);
  }
}
