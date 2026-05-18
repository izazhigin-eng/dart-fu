import 'package:sqlite3/sqlite3.dart';
import 'package:dart_bd/DataBase/Models/Product.dart';

class ProductRepo {
  final Database _sqlite;

  ProductRepo(this._sqlite);

  Product? getByID(int id) {
    final res = _sqlite.select("SELECT * FROM Products WHERE product_ID = ?;", [id]);
    if (res.isEmpty) return null;
    return Product.fromMap(res.first);
  }

  void insert(Product p) {
    final data = p.toMap();
    _sqlite.execute(
      "INSERT INTO Products (product_ID, [name], price, category_ID) VALUES (?, ?, ?, ?);", 
      [data['id'], data['name'], data['price'], data['category_id']]
    );
  }

  void update(Product p) {
    final data = p.toMap();
    _sqlite.execute(
      "UPDATE Products SET [name] = ?, price = ?, category_ID = ? WHERE product_ID = ?;", 
      [data['name'], data['price'], data['category_id'], data['id']]
    );
  }

  void delete(int id) {
    _sqlite.execute("DELETE FROM Products WHERE product_ID = ?;", [id]);
  }
}
