import 'package:sqlite3/sqlite3.dart';
import 'package:dart_bd/DataBase/Models/Category.dart';

class CategoryRepo {
  final Database _sqlite;

  CategoryRepo(this._sqlite);

  Category? getByID(int id) {
    final res = _sqlite.select("SELECT * FROM [Categories] WHERE category_ID = ?;", [id]);
    if (res.isEmpty) return null;
    return Category.fromMap(res.first);
  }

  void insert(Category c) {
    final data = c.toMap();
    _sqlite.execute(
      "INSERT INTO [Categories] (category_ID, [name], [description]) VALUES (?, ?, ?);", 
      [data['id'], data['name'], data['description']]
    );
  }

  void update(Category c) {
    final data = c.toMap();
    _sqlite.execute(
      "UPDATE [Categories] SET [name] = ?, [description] = ? WHERE category_ID = ?;", 
      [data['name'], data['description'], data['id']]
    );
  }

  void delete(int id) {
    _sqlite.execute("DELETE FROM [Categories] WHERE category_ID = ?;", [id]);
  }
}
