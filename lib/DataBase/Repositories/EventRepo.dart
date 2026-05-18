import 'package:sqlite3/sqlite3.dart';
import 'package:dart_bd/DataBase/Models/Event.dart';

class EventRepo {
  final Database _sqlite;

  EventRepo(this._sqlite);

  Event? getByID(int id) {
    final res = _sqlite.select("SELECT * FROM [Events] WHERE event_ID = ?;", [id]);
    if (res.isEmpty) return null;
    return Event.fromMap(res.first);
  }

  void insert(Event e) {
    final data = e.toMap();
    _sqlite.execute(
      "INSERT INTO [Events] (event_ID, [name], [description]) VALUES (?, ?, ?);", 
      [
        data['id'], 
        data['name'], 
        data['description']
      ]
    );
  }

  void update(Event e) {
    final data = e.toMap();
    _sqlite.execute(
      "UPDATE [Events] SET [name] = ?, [description] = ? WHERE event_ID = ?;", 
      [
        data['name'], 
        data['description'], 
        data['id']
      ]
    );
  }

  void delete(int id) {
    _sqlite.execute("DELETE FROM [Events] WHERE event_ID = ?;", [id]);
  }
}
