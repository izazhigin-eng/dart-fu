import 'package:sqlite3/sqlite3.dart';
import 'package:dart_bd/DataBase/Models/User.dart';

class UserRepo {
  final Database _sqlite;

  UserRepo(this._sqlite);

  User? getByID(int id) {
    final res = _sqlite.select("SELECT * FROM [Users] WHERE [user_ID] = ?;", [id]);
    if (res.isEmpty) return null;
    return User.fromMap(res.first);
  }

  void insert(User u) {
    final data = u.toMap();
    _sqlite.execute(
      "INSERT INTO [Users] ([user_ID], [role], [name], [email]) VALUES (?, ?, ?, ?);", 
      [data['id'], data['role_id'], data['name'], data['email']]
    );
  }

  void update(User u) {
    final data = u.toMap();
    _sqlite.execute(
      "UPDATE [Users] SET [role] = ?, [name] = ?, [email] = ? WHERE [user_ID] = ?;", 
      [data['role_id'], data['name'], data['email'], data['id']]
    );
  }

  void delete(int id) {
    _sqlite.execute("DELETE FROM [Users] WHERE [user_ID] = ?;", [id]);
  }
}
