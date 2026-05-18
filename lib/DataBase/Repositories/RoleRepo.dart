import 'package:sqlite3/sqlite3.dart';
import 'package:dart_bd/DataBase/Models/Role.dart';

class RoleRepo {
  final Database _sqlite;

  RoleRepo(this._sqlite);

  Role? getByID(int id) {
    final res = _sqlite.select("SELECT * FROM [Role] WHERE role_ID = ?;", [id]);
    if (res.isEmpty) return null;
    return Role.fromMap(res.first);
  }

  void insert(Role r) {
    final data = r.toMap();
    _sqlite.execute(
      "INSERT INTO [Role] (role_ID, [name], requires) VALUES (?, ?, ?);", 
      [data['id'], data['name'], data['requirements']]
    );
  }

  void update(Role r) {
    final data = r.toMap();
    _sqlite.execute(
      "UPDATE [Role] SET [name] = ?, requires = ? WHERE role_ID = ?;", 
      [data['name'], data['requirements'], data['id']]
    );
  }

  void delete(int id) {
    _sqlite.execute("DELETE FROM [Role] WHERE role_ID = ?;", [id]);
  }
}
