import 'package:sqlite3/sqlite3.dart';
import 'package:dart_bd/DataBase/Models/Exclusive.dart';

class ExclusiveRepo {
  final Database _sqlite;

  ExclusiveRepo(this._sqlite);

  Exclusive? getByID(int id) {
    final res = _sqlite.select("SELECT * FROM Exclusives WHERE event_ID = ?;", [id]);
    if (res.isEmpty) return null;
    return Exclusive.fromMap(res.first);
  }

  void insert(Exclusive e) {
    final data = e.toMap();
    _sqlite.execute(
      "INSERT INTO Exclusives (event_ID, [product_ID], totalPrice, [count]) VALUES (?, ?, ?, ?);", 
      [data['id'], data['product_id'], data['price'], data['count']]
    );
  }

  void update(Exclusive e) {
    final data = e.toMap();
    _sqlite.execute(
      "UPDATE Exclusives SET [product_ID] = ?, totalPrice = ?, [count] = ? WHERE event_ID = ?;", 
      [data['product_id'], data['price'], data['count'], data['id']]
    );
  }

  void delete(int id) {
    _sqlite.execute("DELETE FROM Exclusives WHERE event_ID = ?;", [id]);
  }
}
